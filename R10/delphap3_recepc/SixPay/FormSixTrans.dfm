object frmSixTrans: TfrmSixTrans
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Six POS terminal'
  ClientHeight = 314
  ClientWidth = 290
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 21
  object lblZnesek: TLabel
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 284
    Height = 25
    Align = alTop
    Alignment = taCenter
    Caption = 'ZNESEK'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ExplicitWidth = 66
  end
  object btnClose: TButton
    AlignWithMargins = True
    Left = 3
    Top = 266
    Width = 284
    Height = 45
    Align = alBottom
    Caption = 'Zapri'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = btnCloseClick
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 31
    Width = 290
    Height = 41
    Align = alTop
    TabOrder = 1
    object btnPricetek: TButton
      Left = 1
      Top = 1
      Width = 100
      Height = 39
      Align = alLeft
      Caption = 'Pri'#269'etek'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object btnSaldo: TButton
      Left = 101
      Top = 1
      Width = 92
      Height = 39
      Align = alClient
      Caption = 'Saldo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnSaldoClick
      ExplicitWidth = 88
    end
    object btnZakljuci: TButton
      Left = 193
      Top = 1
      Width = 100
      Height = 39
      Align = alRight
      Caption = 'Zaklju'#269'ek'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = btnZakljuciClick
      ExplicitLeft = 189
    end
  end
  object Memo1: TMemo
    AlignWithMargins = True
    Left = 3
    Top = 75
    Width = 284
    Height = 185
    Align = alClient
    TabOrder = 2
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 224
    Top = 104
  end
end
