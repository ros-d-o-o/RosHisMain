object frmIzbiraCenika: TfrmIzbiraCenika
  Left = 520
  Top = 381
  BorderIcons = [biSystemMenu, biHelp]
  BorderStyle = bsDialog
  Caption = 'Izbira cenika'
  ClientHeight = 321
  ClientWidth = 349
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lbCeniki: TListBox
    Left = 48
    Top = 72
    Width = 150
    Height = 216
    ExtendedSelect = False
    ItemHeight = 13
    TabOrder = 9
    OnClick = lbCenikiClick
    OnDblClick = lbCenikiDblClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 349
    Height = 65
    Align = alTop
    TabOrder = 8
    object Label1: TLabel
      Left = 16
      Top = 12
      Width = 24
      Height = 13
      Caption = 'Vrsta'
    end
    object lblPogodba: TLabel
      Left = 208
      Top = 12
      Width = 43
      Height = 13
      Caption = 'Pogodba'
    end
    object Label3: TLabel
      Left = 16
      Top = 36
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object cbObrat: TComboBox
      Left = 48
      Top = 32
      Width = 150
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = cbObratChange
    end
    object edPogodba: TMaskEdit
      Left = 264
      Top = 8
      Width = 65
      Height = 21
      EditMask = '!99999;1;'
      MaxLength = 5
      TabOrder = 2
      Text = '     '
      OnExit = edPogodbaExit
    end
    object cbVrstaC: TwwDBLookupCombo
      Left = 48
      Top = 8
      Width = 150
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlCeniki
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = True
      ShowButton = True
      SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
      AllowClearKey = False
      OnChange = cbVrstaCChange
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 302
    Width = 349
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object btnNoviPrazni: TBitBtn
    Left = 220
    Top = 211
    Width = 110
    Height = 25
    Caption = 'Novi Prazni'
    TabOrder = 5
    Visible = False
    OnClick = btnNoviPrazniClick
  end
  object btnNoviIzStoritev: TBitBtn
    Left = 220
    Top = 237
    Width = 110
    Height = 25
    Caption = 'Novi iz storitev'
    TabOrder = 6
    Visible = False
    OnClick = btnNoviIzStoritevClick
  end
  object btnKopiranje: TBitBtn
    Left = 220
    Top = 99
    Width = 110
    Height = 25
    Caption = 'Kopiranje'
    TabOrder = 1
    Visible = False
    OnClick = btnKopiranjeClick
  end
  object btnBrisanje: TBitBtn
    Left = 220
    Top = 263
    Width = 110
    Height = 25
    Caption = 'Brisanje'
    TabOrder = 7
    Visible = False
    OnClick = btnBrisanjeClick
  end
  object btnPrikaz: TBitBtn
    Left = 220
    Top = 72
    Width = 110
    Height = 25
    Caption = 'Prikaz cenika'
    TabOrder = 0
    Visible = False
    OnClick = btnPrikazClick
  end
  object btnTiskaj_C: TBitBtn
    Left = 220
    Top = 129
    Width = 110
    Height = 25
    Caption = 'Tiskanje cenika'
    TabOrder = 2
    Visible = False
    OnClick = btnTiskaj_CClick
  end
  object btnTiskaj_B: TBitBtn
    Left = 220
    Top = 155
    Width = 110
    Height = 25
    Caption = 'Tiskanje bivanj'
    TabOrder = 3
    Visible = False
    OnClick = btnTiskaj_BClick
  end
  object btnTiskaj_SS: TBitBtn
    Left = 220
    Top = 181
    Width = 110
    Height = 25
    Caption = 'Tiskanje sest.stor.'
    TabOrder = 4
    Visible = False
    OnClick = btnTiskaj_SSClick
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID '
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      'order by NAZIV')
    ValidateWithMask = True
    Left = 12
    Top = 147
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'

      Visible = False
    end
  end
end
