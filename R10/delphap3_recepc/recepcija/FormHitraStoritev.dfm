object frmHitraStoritev: TfrmHitraStoritev
  Left = 406
  Top = 142
  Caption = 'Storitev rezervacije'
  ClientHeight = 508
  ClientWidth = 668
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 489
    Width = 668
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 448
    Width = 668
    Height = 41
    Align = alBottom
    TabOrder = 6
    DesignSize = (
      668
      41)
    object btnOk: TBitBtn
      Left = 499
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnCancel: TBitBtn
      Left = 580
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 668
    Height = 42
    Align = alTop
    TabOrder = 0
    object Label8: TLabel
      Left = 14
      Top = 11
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Datum - od:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 243
      Top = 11
      Width = 19
      Height = 16
      Caption = 'do:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 120
      Top = 8
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 0
      DisplayFormat = 'DD.MM.YYYY'
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 270
      Top = 8
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 1
      DisplayFormat = 'DD.MM.YYYY'
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 42
    Width = 668
    Height = 129
    Align = alTop
    TabOrder = 1
    object Label2: TLabel
      Left = 14
      Top = 11
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta cenika:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 14
      Top = 38
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Vrsta storitve:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 14
      Top = 69
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valuta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 14
      Top = 98
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object cbVrstaC: TwwDBLookupCombo
      Left = 120
      Top = 8
      Width = 250
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlCeniki
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 0
      AutoDropDown = True
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cbVrstaCChange
    end
    object cbCenikiTG: TCheckBox
      Left = 381
      Top = 12
      Width = 236
      Height = 17
      Caption = 'Ceniki tipa gosta:'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = cbCenikiTGClick
    end
    object cbVrstaStor: TwwDBComboBox
      Left = 120
      Top = 35
      Width = 250
      Height = 24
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
      TabOrder = 2
      UnboundDataType = wwDefault
      OnChange = cbVrstaStorChange
      OnExit = cbVrstaStorExit
    end
    object cbValute: TDBLookupComboBox
      Left = 120
      Top = 66
      Width = 100
      Height = 24
      KeyField = 'VALUTA_ID'
      ListField = 'OZNAKA'
      ListSource = dmValutaIzbira.dsValuta
      TabOrder = 3
    end
    object edStoritev: TEdit
      Left = 120
      Top = 96
      Width = 100
      Height = 24
      TabOrder = 4
      OnExit = edStoritevExit
    end
    object edOpis: TEdit
      Left = 225
      Top = 96
      Width = 363
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Text = 'edOpis'
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 171
    Width = 668
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label5: TLabel
      Left = 14
      Top = 9
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Osnovna cena:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 237
      Top = 10
      Width = 43
      Height = 16
      Caption = 'Popust:'
    end
    object Label6: TLabel
      Left = 402
      Top = 11
      Width = 80
      Height = 16
      Alignment = taRightJustify
      Caption = 'Zni'#382'ana cena:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 345
      Top = 11
      Width = 12
      Height = 16
      Caption = '%'
    end
    object edCena: TEdit
      Left = 120
      Top = 7
      Width = 100
      Height = 24
      ReadOnly = True
      TabOrder = 0
      OnChange = edCenaChange
      OnKeyPress = StevilskiKeyPress
    end
    object edPopust: TEdit
      Left = 284
      Top = 7
      Width = 55
      Height = 24
      TabOrder = 1
      OnChange = edPopustChange
      OnExit = edPopustExit
      OnKeyPress = StevilskiKeyPress
    end
    object edCena2: TEdit
      Left = 488
      Top = 8
      Width = 100
      Height = 24
      TabOrder = 2
      OnChange = edCena2Change
      OnKeyPress = StevilskiKeyPress
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 212
    Width = 668
    Height = 73
    Align = alTop
    TabOrder = 3
    OnExit = Panel5Exit
    object Label12: TLabel
      Left = 14
      Top = 11
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Koli'#269'ina (oseb):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label10: TLabel
      Left = 240
      Top = 8
      Width = 40
      Height = 16
      Caption = 'Oblika:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 14
      Top = 40
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obra'#269'un:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 437
      Top = 10
      Width = 45
      Height = 16
      Alignment = taRightJustify
      Caption = 'Na dan:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 462
      Top = 40
      Width = 20
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edKolicina: TEdit
      Left = 120
      Top = 7
      Width = 100
      Height = 24
      TabOrder = 0
      OnExit = edKolicinaExit
    end
    object OblikaStor: TComboBox
      Left = 284
      Top = 6
      Width = 125
      Height = 24
      TabOrder = 1
      OnChange = OblikaStorChange
      Items.Strings = (
        'Koli'#269'inska'
        'Trajajo'#269'a')
    end
    object edObracun: TComboBox
      Left = 120
      Top = 37
      Width = 100
      Height = 24
      TabOrder = 4
      Items.Strings = (
        'Hotelski ra'#269'un'
        'Prosti ra'#269'un')
    end
    object edDatum: TwwDBDateTimePicker
      Left = 488
      Top = 7
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 2
      DisplayFormat = 'DD.MM.YYYY'
    end
    object edDatum2: TwwDBDateTimePicker
      Left = 488
      Top = 37
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowButton = True
      TabOrder = 3
      DisplayFormat = 'DD.MM.YYYY'
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 285
    Width = 668
    Height = 44
    Align = alTop
    TabOrder = 4
    object Label13: TLabel
      Left = 14
      Top = 10
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edPlacnikID: TEdit
      Left = 120
      Top = 7
      Width = 100
      Height = 24
      TabOrder = 0
      Text = 'edPlacnikID'
      OnExit = edPlacnikIDExit
    end
    object edPlacnik: TEdit
      Left = 225
      Top = 7
      Width = 363
      Height = 24
      TabOrder = 1
      Text = 'edPlacnik'
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 329
    Width = 668
    Height = 119
    Align = alClient
    TabOrder = 5
    object Label7: TLabel
      Left = 14
      Top = 37
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Zajtrk:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 14
      Top = 63
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Kosilo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 15
      Top = 89
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Ve'#269'erja:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 14
      Top = 9
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Postre'#382'ba:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object ed_Z: TEdit
      Left = 152
      Top = 34
      Width = 68
      Height = 24
      TabOrder = 2
      Text = 'edPlacnikID'
      OnExit = ed_ZExit
    end
    object edNazivZ: TEdit
      Left = 225
      Top = 34
      Width = 363
      Height = 24
      Enabled = False
      TabOrder = 3
      Text = 'edPlacnik'
    end
    object ed_K: TEdit
      Left = 152
      Top = 60
      Width = 68
      Height = 24
      TabOrder = 5
      Text = 'edPlacnikID'
      OnExit = ed_KExit
    end
    object edNazivK: TEdit
      Left = 225
      Top = 60
      Width = 363
      Height = 24
      Enabled = False
      TabOrder = 6
      Text = 'edPlacnik'
    end
    object ed_V: TEdit
      Left = 152
      Top = 86
      Width = 68
      Height = 24
      TabOrder = 8
      Text = 'edPlacnikID'
      OnExit = ed_VExit
    end
    object edNazivV: TEdit
      Left = 225
      Top = 86
      Width = 363
      Height = 24
      Enabled = False
      TabOrder = 9
      Text = 'edPlacnik'
    end
    object cbObroki: TComboBox
      Left = 120
      Top = 7
      Width = 100
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'cbObroki'
      OnEnter = cbObrokiEnter
      OnExit = cbObrokiExit
      Items.Strings = (
        '-- --'
        'BB'
        'HB - K'
        'HB - V'
        'FB')
    end
    object edStZ: TEdit
      Left = 120
      Top = 34
      Width = 26
      Height = 24
      TabOrder = 1
      OnExit = edStZExit
    end
    object edStK: TEdit
      Left = 120
      Top = 60
      Width = 26
      Height = 24
      TabOrder = 4
      OnExit = edStKExit
    end
    object edStV: TEdit
      Left = 120
      Top = 86
      Width = 26
      Height = 24
      TabOrder = 7
      OnExit = edStVExit
    end
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID '
      'from VRSTA_CENIKA'
      'where VRSTA=0'
      'order by CENIK_ID DESC')
    Left = 508
    Top = 23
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
