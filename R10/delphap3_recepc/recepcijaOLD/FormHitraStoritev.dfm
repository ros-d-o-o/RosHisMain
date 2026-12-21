object frmHitraStoritev: TfrmHitraStoritev
  Left = 406
  Top = 142
  Caption = 'Storitev rezervacije'
  ClientHeight = 255
  ClientWidth = 539
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 12
    Top = 82
    Width = 36
    Height = 13
    Caption = 'Storitev'
  end
  object Label2: TLabel
    Left = 12
    Top = 12
    Width = 59
    Height = 13
    Caption = 'Vrsta cenika'
  end
  object Label3: TLabel
    Left = 195
    Top = 106
    Width = 33
    Height = 13
    Caption = 'Popust'
  end
  object Label4: TLabel
    Left = 303
    Top = 106
    Width = 8
    Height = 13
    Caption = '%'
  end
  object Label5: TLabel
    Left = 12
    Top = 106
    Width = 70
    Height = 13
    Caption = 'Osnovna cena'
  end
  object Label6: TLabel
    Left = 319
    Top = 106
    Width = 65
    Height = 13
    Caption = 'Zni'#382'ana cena'
  end
  object Label7: TLabel
    Left = 475
    Top = 82
    Width = 53
    Height = 13
    Caption = '<F2> cenik'
    Visible = False
  end
  object Label9: TLabel
    Left = 12
    Top = 59
    Width = 30
    Height = 13
    Caption = 'Valuta'
  end
  object Label10: TLabel
    Left = 195
    Top = 130
    Width = 67
    Height = 13
    Caption = 'Oblika storitve'
  end
  object Label11: TLabel
    Left = 12
    Top = 35
    Width = 61
    Height = 13
    Caption = 'Vrsta storitve'
  end
  object Label12: TLabel
    Left = 12
    Top = 130
    Width = 75
    Height = 13
    Caption = 'Koli'#269'ina ( oseb )'
    Visible = False
  end
  object Label13: TLabel
    Left = 12
    Top = 178
    Width = 36
    Height = 13
    Caption = 'Storitev'
  end
  object Label14: TLabel
    Left = 12
    Top = 154
    Width = 47
    Height = 13
    Caption = 'Obra'#269'un :'
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 236
    Width = 539
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 195
    Width = 539
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOk: TBitBtn
      Left = 136
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Dalje'
      ModalResult = 1
      TabOrder = 0
      Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000010000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A600000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 228
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Preklic'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object edStoritev: TEdit
    Left = 94
    Top = 78
    Width = 95
    Height = 21
    TabOrder = 5
    OnExit = edStoritevExit
  end
  object edOpis: TEdit
    Left = 192
    Top = 78
    Width = 280
    Height = 21
    TabOrder = 6
    Text = 'edOpis'
  end
  object edPopust: TEdit
    Left = 243
    Top = 102
    Width = 55
    Height = 21
    TabOrder = 8
    OnChange = edPopustChange
    OnExit = edPopustExit
  end
  object edCena: TEdit
    Left = 94
    Top = 102
    Width = 95
    Height = 21
    ReadOnly = True
    TabOrder = 7
    OnChange = edCenaChange
  end
  object edCena2: TEdit
    Left = 387
    Top = 102
    Width = 85
    Height = 21
    TabOrder = 9
    OnChange = edCena2Change
  end
  object cbValute: TDBLookupComboBox
    Left = 94
    Top = 54
    Width = 95
    Height = 21
    KeyField = 'VALUTA_ID'
    ListField = 'OZNAKA'
    ListSource = dmValutaIzbira.dsValuta
    TabOrder = 4
  end
  object OblikaStor: TComboBox
    Left = 271
    Top = 126
    Width = 201
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 11
    OnChange = OblikaStorChange
    Items.Strings = (
      'Koli'#269'inska'
      'Trajajo'#269'a')
  end
  object edKolicina: TEdit
    Left = 94
    Top = 126
    Width = 95
    Height = 21
    TabOrder = 10
    OnExit = edKolicinaExit
  end
  object edPlacnikID: TEdit
    Left = 94
    Top = 174
    Width = 95
    Height = 21
    TabOrder = 13
    Text = 'edPlacnikID'
    OnExit = edPlacnikIDExit
  end
  object edPlacnik: TEdit
    Left = 192
    Top = 174
    Width = 280
    Height = 21
    TabOrder = 14
    Text = 'edPlacnik'
  end
  object cbVrstaC: TwwDBLookupCombo
    Left = 94
    Top = 8
    Width = 160
    Height = 21
    DropDownAlignment = taLeftJustify
    Selected.Strings = (
      'NAZIV'#9'20'#9'NAZIV'#9'F')
    LookupTable = sqlCeniki
    LookupField = 'NAZIV'
    Style = csDropDownList
    TabOrder = 2
    AutoDropDown = True
    ShowButton = True
    SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
    PreciseEditRegion = False
    AllowClearKey = False
    OnChange = cbVrstaCChange
  end
  object cbVrstaStor: TwwDBComboBox
    Left = 94
    Top = 31
    Width = 160
    Height = 21
    ShowButton = True
    Style = csDropDown
    MapList = True
    AllowClearKey = False
    DropDownCount = 8
    ItemHeight = 0
    Items.Strings = (
      'BIVANJE'#9'3'
      'DAJATVE'#9'4'
      'DODAT. STOR.'#9'5'
      'ZDRAV. STOR.'#9'6')
    Sorted = False
    TabOrder = 3
    UnboundDataType = wwDefault
    OnChange = cbVrstaStorChange
    OnExit = cbVrstaStorExit
  end
  object edObracun: TComboBox
    Left = 94
    Top = 150
    Width = 95
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 12
    Items.Strings = (
      'Hotelski ra'#269'un'
      'Prosti ra'#269'un')
  end
  object cbCenikiTG: TCheckBox
    Left = 271
    Top = 10
    Width = 236
    Height = 17
    Caption = 'Ceniki tipa gosta:'
    Checked = True
    State = cbChecked
    TabOrder = 15
    OnClick = cbCenikiTGClick
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID '
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      'order by CENIK_ID DESC')
    ValidateWithMask = True
    Left = 452
    Top = 7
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
