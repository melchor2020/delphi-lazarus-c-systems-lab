object frmMainChat: TfrmMainChat
  Left = 0
  Top = 0
  Caption = 'n8n AI Agent Chat - Desktop Client (Delphi)'
  ClientHeight = 560
  ClientWidth = 760
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 17
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 760
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object lblWebhook: TLabel
      Left = 12
      Top = 15
      Width = 82
      Height = 17
      Caption = 'Webhook URL:'
    end
    object edtWebhookUrl: TEdit
      Left = 104
      Top = 11
      Width = 644
      Height = 25
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
    end
  end
  object memChat: TMemo
    Left = 0
    Top = 48
    Width = 760
    Height = 432
    Align = alClient
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 480
    Width = 760
    Height = 80
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object lblStatus: TLabel
      Left = 12
      Top = 52
      Width = 80
      Height = 17
      Caption = 'Ready / Listo'
    end
    object edtMessage: TEdit
      Left = 12
      Top = 12
      Width = 540
      Height = 25
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      OnKeyDown = edtMessageKeyDown
    end
    object btnSend: TButton
      Left = 564
      Top = 10
      Width = 90
      Height = 29
      Anchors = [akTop, akRight]
      Caption = 'Enviar'
      Default = True
      TabOrder = 1
      OnClick = btnSendClick
    end
    object btnClear: TButton
      Left = 662
      Top = 10
      Width = 86
      Height = 29
      Anchors = [akTop, akRight]
      Caption = 'Limpiar'
      TabOrder = 2
      OnClick = btnClearClick
    end
  end
end
