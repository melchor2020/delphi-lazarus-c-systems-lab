unit uN8nWebhookClient;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fphttpclient, opensslsockets, fpjson, jsonparser;

type
  TN8nWebhookClient = class
  private
    FWebhookUrl: string;
    FApiKey: string;
    FSessionId: string;
    FTimeoutMs: Integer;
    function ExtractReplyText(const ARawJson: string): string;
  public
    constructor Create(const AWebhookUrl, AApiKey, ASessionId: string; ATimeoutMs: Integer = 15000);
    function SendMessage(const AMessage: string; out AError: string): string;
    property WebhookUrl: string read FWebhookUrl write FWebhookUrl;
    property ApiKey: string read FApiKey write FApiKey;
    property SessionId: string read FSessionId write FSessionId;
  end;

implementation

constructor TN8nWebhookClient.Create(const AWebhookUrl, AApiKey, ASessionId: string; ATimeoutMs: Integer);
begin
  inherited Create;
  FWebhookUrl := AWebhookUrl;
  FApiKey := AApiKey;
  FSessionId := ASessionId;
  FTimeoutMs := ATimeoutMs;
end;

function TN8nWebhookClient.ExtractReplyText(const ARawJson: string): string;
var
  Data: TJSONData;
  Obj: TJSONObject;
begin
  Result := '';
  if Trim(ARawJson) = '' then Exit;

  try
    Data := GetJSON(ARawJson);
    try
      if Data.JSONType = jtObject then
      begin
        Obj := TJSONObject(Data);
        if Obj.Find('reply') <> nil then
          Result := Obj.Get('reply', '')
        else if Obj.Find('output') <> nil then
          Result := Obj.Get('output', '')
        else if Obj.Find('text') <> nil then
          Result := Obj.Get('text', '')
        else if Obj.Find('response') <> nil then
          Result := Obj.Get('response', '')
        else
          Result := ARawJson;
      end
      else
        Result := ARawJson;
    finally
      Data.Free;
    end;
  except
    Result := ARawJson;
  end;
end;

function TN8nWebhookClient.SendMessage(const AMessage: string; out AError: string): string;
var
  Client: TFPHTTPClient;
  Payload: TJSONObject;
  ReqStream: TStringStream;
  RawResp: string;
begin
  Result := '';
  AError := '';

  if Trim(FWebhookUrl) = '' then
  begin
    AError := 'Webhook URL is empty.';
    Exit;
  end;

  Payload := TJSONObject.Create;
  try
    Payload.Add('sessionId', FSessionId);
    Payload.Add('message', AMessage);
    Payload.Add('source', 'desktop-lazarus-client');

    ReqStream := TStringStream.Create(Payload.AsJSON, TEncoding.UTF8);
    Client := TFPHTTPClient.Create(nil);
    try
      Client.AddHeader('Content-Type', 'application/json');
      if Trim(FApiKey) <> '' then
        Client.AddHeader('X-API-Key', FApiKey);
      Client.ConnectTimeout := FTimeoutMs;
      Client.IOTimeout := FTimeoutMs;
      Client.RequestBody := ReqStream;

      try
        RawResp := Client.Post(FWebhookUrl);
        Result := ExtractReplyText(RawResp);
      except
        on E: Exception do
          AError := 'HTTP/Network Error: ' + E.Message;
      end;
    finally
      Client.Free;
      ReqStream.Free;
    end;
  finally
    Payload.Free;
  end;
end;

end.
