object frmSint_placila: TfrmSint_placila
  Left = 112
  Top = 37
  Width = 596
  Height = 514
  Caption = 'frmSint_placila'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 16
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 588
    Height = 101
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 32
      Width = 33
      Height = 16
      Caption = 'Obrat'
    end
    object Label1: TLabel
      Left = 264
      Top = 8
      Width = 125
      Height = 13
      Caption = 'IZTR}EK RECEPCIJE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 64
      Width = 47
      Height = 16
      Caption = 'Datuma'
    end
    object EditObrat: TEdit
      Left = 96
      Top = 28
      Width = 121
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatum: TMaskEdit
      Left = 96
      Top = 60
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 468
    Width = 588
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object grdSint_placila: TDBGrid
    Left = 0
    Top = 101
    Width = 588
    Height = 238
    Align = alClient
    DataSource = dmRec_utils.dsSint_placila
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = grdSint_placilaKeyDown
    Columns = <
      item
        FieldName = 'NazivPlacila'
        Title.Caption = 'Tip plaila'
        Width = 250
      end
      item
        FieldName = 'ZNESEK'
        Title.Caption = 'Bruto znesek'
        Width = 150
      end
      item
        FieldName = 'NETO_ZNESEK'
        Title.Caption = 'Neto znesek'
        Width = 150
      end>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 427
    Width = 588
    Height = 41
    Align = alBottom
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 476
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object pnlZneski: TPanel
    Left = 0
    Top = 339
    Width = 588
    Height = 88
    Align = alBottom
    TabOrder = 4
    object Label4: TLabel
      Left = 172
      Top = 9
      Width = 78
      Height = 16
      Caption = 'Skupni saldo'
    end
    object Label5: TLabel
      Left = 172
      Top = 33
      Width = 85
      Height = 16
      Caption = 'Trenutni saldo'
    end
    object Label6: TLabel
      Left = 172
      Top = 57
      Width = 45
      Height = 16
      Caption = 'Razlika'
    end
    object EdtSaldo_B: TMaskEdit
      Left = 294
      Top = 7
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0,00'
    end
    object EdtT_Saldo_B: TMaskEdit
      Left = 294
      Top = 31
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0,00'
    end
    object EdtRazlika_B: TMaskEdit
      Left = 294
      Top = 55
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 2
      Text = '0,00'
    end
    object EdtSaldo_N: TMaskEdit
      Left = 444
      Top = 7
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 3
      Text = '0,00'
    end
    object EdtT_Saldo_N: TMaskEdit
      Left = 444
      Top = 31
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 4
      Text = '0,00'
    end
    object EdtRazlika_N: TMaskEdit
      Left = 444
      Top = 55
      Width = 122
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 5
      Text = '0,00'
    end
  end
end
