object frmEcrPaymentVcl: TfrmEcrPaymentVcl
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'ECR 262'
  ClientHeight = 280
  ClientWidth = 400
  Color = 2505990
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlBackground: TPanel
    Left = 0
    Top = 0
    Width = 400
    Height = 280
    Align = alClient
    BevelOuter = bvNone
    Color = 2505990
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 396
    ExplicitHeight = 279
    object lblTitle: TLabel
      Left = 24
      Top = 20
      Width = 352
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Caption = 'TRANSAKCIJA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblOpType: TLabel
      Left = 24
      Top = 42
      Width = 352
      Height = 25
      Alignment = taCenter
      AutoSize = False
      Caption = 'Nakup'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblAmount: TLabel
      Left = 24
      Top = 75
      Width = 352
      Height = 45
      Alignment = taCenter
      AutoSize = False
      Caption = '0,00 EUR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8501520
      Font.Height = -29
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblStatus: TLabel
      Left = 24
      Top = 135
      Width = 352
      Height = 25
      Alignment = taCenter
      AutoSize = False
      Caption = 'Povezovanje na terminal...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblInstructions: TLabel
      Left = 24
      Top = 165
      Width = 352
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Caption = 'Zasledujte navodila na POS terminalu'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object btnCancel: TButton
      Left = 140
      Top = 215
      Width = 120
      Height = 40
      Caption = 'Prekinitev'
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object pnlProgressTrack: TPanel
      Left = 100
      Top = 190
      Width = 200
      Height = 6
      BevelOuter = bvNone
      Color = 3353865
      ParentBackground = False
      TabOrder = 1
      object pnlProgressIndicator: TPanel
        Left = 0
        Top = 0
        Width = 45
        Height = 6
        BevelOuter = bvNone
        Color = 15820387
        ParentBackground = False
        TabOrder = 0
      end
    end
  end
  object tmrProgress: TTimer
    Enabled = False
    Interval = 100
    OnTimer = tmrProgressTimer
    Left = 328
    Top = 208
  end
end
