unit uMainChat;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  IniFiles, uN8nWebhookClient;

type
  TfrmMainChat = class(TForm)
    pnlTop: TPanel;
    lblWebhook: TLabel;
    edtWebhookUrl: TEdit;
    memChat: TMemo;
    pnlBottom: TPanel;
    edtMessage: TEdit;
    btnSend: TButton;
    btnClear: TButton;
    lblStatus: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnSendClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure edtMessageKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FClient: TN8nWebhookClient;
    procedure AppendChat(const ASender, AText: string);
    procedure LoadConfig;
  public
  end;

var
  frmMainChat: TfrmMainChat;

implementation

uses
  LCLType;

{$R *.lfm}

procedure TfrmMainChat.LoadConfig;
var
  Ini: TIniFile;
  Url, Key, SessionId: string;
  TimeoutMs: Integer;
begin
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'config.ini');
  try
    Url := Ini.ReadString('n8n', 'WebhookUrl', '');
    Key := Ini.ReadString('n8n', 'ApiKey', '');
    SessionId := Ini.ReadString('n8n', 'SessionId', 'pc-client-001');
    TimeoutMs := Ini.ReadInteger('n8n', 'TimeoutMs', 15000);
  finally
    Ini.Free;
  end;

  edtWebhookUrl.Text := Url;
  FClient := TN8nWebhookClient.Create(Url, Key, SessionId, TimeoutMs);
end;

procedure TfrmMainChat.FormCreate(Sender: TObject);
begin
  Caption := 'n8n AI Agent Chat - Desktop Client (Lazarus / Delphi)';
  LoadConfig;
  lblStatus.Caption := 'Ready / Listo';
end;

procedure TfrmMainChat.FormDestroy(Sender: TObject);
begin
  FClient.Free;
end;

procedure TfrmMainChat.AppendChat(const ASender, AText: string);
begin
  memChat.Lines.Add(Format('[%s] %s:', [FormatDateTime('hh:nn:ss', Now), ASender]));
  memChat.Lines.Add(AText);
  memChat.Lines.Add('');
end;

procedure TfrmMainChat.btnSendClick(Sender: TObject);
var
  Msg, Reply, Err: string;
begin
  Msg := Trim(edtMessage.Text);
  if Msg = '' then Exit;

  FClient.WebhookUrl := Trim(edtWebhookUrl.Text);
  AppendChat('You', Msg);
  edtMessage.Clear;
  btnSend.Enabled := False;
  lblStatus.Caption := 'Waiting for n8n agent...';
  Application.ProcessMessages;

  try
    Reply := FClient.SendMessage(Msg, Err);
    if Err <> '' then
    begin
      AppendChat('System Error', Err);
      lblStatus.Caption := 'Error';
    end
    else
    begin
      AppendChat('AI Agent', Reply);
      lblStatus.Caption := 'Connected / OK';
    end;
  finally
    btnSend.Enabled := True;
    edtMessage.SetFocus;
  end;
end;

procedure TfrmMainChat.btnClearClick(Sender: TObject);
begin
  memChat.Clear;
  lblStatus.Caption := 'Chat cleared';
end;

procedure TfrmMainChat.edtMessageKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    btnSendClick(nil);
  end;
end;

end.
