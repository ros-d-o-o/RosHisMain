object frmZasedTipi: TfrmZasedTipi
  Left = 303
  Top = 64
  Caption = 'Pregled zasedenosti hotela - Tipi prostorov - Sobe'
  ClientHeight = 580
  ClientWidth = 1091
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 561
    Width = 1091
    Height = 19
    Panels = <>
    ExplicitTop = 560
    ExplicitWidth = 1087
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1091
    Height = 209
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1087
    object Label10: TLabel
      Left = 28
      Top = 148
      Width = 94
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika pregleda:'
    end
    object Label6: TLabel
      Left = 324
      Top = 95
      Width = 46
      Height = 16
      Caption = 'Od tipa:'
      Visible = False
    end
    object Label5: TLabel
      Left = 8
      Top = 120
      Width = 114
      Height = 16
      Alignment = taRightJustify
      Caption = 'Izbira tipa prostora:'
    end
    object Label2: TLabel
      Left = 85
      Top = 36
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 54
      Top = 64
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 256
      Top = 64
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label7: TLabel
      Left = 199
      Top = 179
      Width = 67
      Height = 16
      Caption = #352'tevilo sob:'
      Visible = False
    end
    object Label8: TLabel
      Left = 23
      Top = 179
      Width = 99
      Height = 16
      Alignment = taRightJustify
      Caption = 'Iskane kapacitete'
    end
    object lblKapacitete: TLabel
      Left = 254
      Top = 162
      Width = 177
      Height = 16
      AutoSize = False
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object Label12: TLabel
      Left = 34
      Top = 90
      Width = 88
      Height = 16
      Alignment = taRightJustify
      Caption = 'Zasedenost po:'
    end
    object Label13: TLabel
      Left = 528
      Top = 95
      Width = 45
      Height = 16
      Caption = 'Do tipa:'
      Visible = False
    end
    object btnMinProsto: TSpeedButton
      Left = 324
      Top = 178
      Width = 114
      Height = 25
      Hint = 
        'Prikaz minimalnega '#353'tevila prostih kapacitet po tipih prostorov ' +
        'v izbranem obdobju'
      AllowAllUp = True
      GroupIndex = 1
      Caption = 'Min. prosto'
      ImageIndex = 108
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnMinProstoClick
    end
    object rgOblika: TRadioGroup
      Left = 128
      Top = 144
      Width = 190
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Po datumih'
        'Po tipih')
      TabOrder = 9
      OnClick = rgOblikaClick
    end
    object cmbTip_prostor_od: TwwDBLookupCombo
      Left = 324
      Top = 117
      Width = 200
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa prostora'#9'F'
        'TIP_PROSTOR_ID'#9'4'#9'Sifra'#9'F')
      LookupTable = sqlTip_prostor
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 7
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_prostor_odChange
    end
    object rgTip_Prostor: TRadioGroup
      Left = 128
      Top = 116
      Width = 190
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi tipi'
        'Izbrani tip')
      TabOrder = 6
      OnClick = rgTip_ProstorClick
    end
    object cbKapacitete: TCheckBox
      Left = 128
      Top = 180
      Width = 22
      Height = 17
      Alignment = taLeftJustify
      TabOrder = 10
      OnClick = cbKapaciteteClick
    end
    object edStSob: TEdit
      Left = 272
      Top = 176
      Width = 46
      Height = 24
      TabOrder = 11
      Text = '0'
      Visible = False
      OnChange = edStSobChange
      OnExit = edStSobChange
    end
    object rgPrikaz: TRadioGroup
      Left = 128
      Top = 88
      Width = 190
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Sobah'
        'Le'#382'i'#353#269'ih')
      ParentFont = False
      TabOrder = 5
      OnClick = rgPrikazClick
    end
    object cmbTip_prostor_do: TwwDBLookupCombo
      Left = 528
      Top = 117
      Width = 200
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa prostora'#9'F'
        'TIP_PROSTOR_ID'#9'4'#9'Sifra'#9'F')
      LookupTable = sqlTip_prostor
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 8
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_prostor_doChange
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 128
      Top = 61
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 324
      Top = 61
      Width = 100
      Height = 24
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      OnExit = edDatumDoExit
    end
    object cbZakup: TCheckBox
      Left = 678
      Top = 65
      Width = 110
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz zakupov'
      TabOrder = 4
      OnClick = cbZakupClick
    end
    object cbObrat: TComboBox
      Left = 128
      Top = 34
      Width = 296
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratChange
    end
    object pnlNaslov: TPanel
      Left = 1
      Top = 1
      Width = 1089
      Height = 30
      Align = alTop
      Caption = 'Zasedenost po tipih prostorov - Sobe'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 1085
    end
    object cbPonudbe: TCheckBox
      Left = 561
      Top = 65
      Width = 105
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz ponudb'
      TabOrder = 3
      OnClick = cbPonudbeClick
    end
    object cbBlokirane: TCheckBox
      Left = 435
      Top = 65
      Width = 118
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz blokiranih'
      TabOrder = 13
      OnClick = cbBlokiraneClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 524
    Width = 1091
    Height = 37
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 523
    ExplicitWidth = 1087
    DesignSize = (
      1091
      37)
    object btnCancel: TBitBtn
      Left = 1005
      Top = 6
      Width = 78
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1001
    end
    object btnTiskaj: TBitBtn
      Left = 405
      Top = 6
      Width = 78
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 191
      Height = 35
      Align = alLeft
      TabOrder = 2
      object btnNovaRez: TSpeedButton
        Left = 22
        Top = 5
        Width = 25
        Height = 25
        Hint = 'Nova rezervacija'
        ImageIndex = 2
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNovaRezClick
      end
      object Label9: TLabel
        Left = 53
        Top = 10
        Width = 95
        Height = 16
        Caption = 'Nova rezervacija'
      end
    end
    object Panel3: TPanel
      Left = 192
      Top = 1
      Width = 207
      Height = 35
      Align = alLeft
      TabOrder = 3
      object Label15: TLabel
        Left = 59
        Top = 10
        Width = 114
        Height = 16
        Caption = 'Gibanje zasedenosti'
      end
      object btnGibanje: TSpeedButton
        Left = 28
        Top = 5
        Width = 25
        Height = 25
        Hint = 'Gibanje zasedenosti kapacitet'
        ImageIndex = 98
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnGibanjeClick
      end
    end
  end
  object grdZasedenost: TwwDBGrid
    Left = 0
    Top = 209
    Width = 1091
    Height = 264
    Selected.Strings = (
      'TIP_PROSTOR_ID'#9'6'#9#352'ifra'#9'F'
      'NAZIVTIPA'#9'30'#9'Tip prostora'#9'F'
      'DATUM'#9'14'#9'Datum'#9'F'
      'KAPACITETA'#9'10'#9'Kapaciteta'#9'F'
      'StZasedeno'#9'10'#9'Zasedeno'#9'F'
      'StPotrjeno'#9'10'#9'Potrjeno'#9'F'
      'StZas_rez'#9'10'#9'Zased. + potrj.'#9'F'
      'StRezervirano'#9'10'#9'Rezervirano'#9'F'
      'StProsto'#9'10'#9'Prosto'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    OnRowChanged = grdZasedenostRowChanged
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsSqlInverti
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdZasedenostCalcCellColors
    OnEnter = grdZasedenostEnter
    ExplicitWidth = 1087
    ExplicitHeight = 263
  end
  object Panel2: TPanel
    Left = 0
    Top = 473
    Width = 1091
    Height = 51
    Align = alBottom
    TabOrder = 4
    ExplicitTop = 472
    ExplicitWidth = 1087
    object Label11: TLabel
      Left = 50
      Top = 29
      Width = 53
      Height = 16
      Caption = 'SKUPAJ:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 50
      Top = 5
      Width = 53
      Height = 16
      Caption = 'SKUPAJ:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtKap: TEdit
      Left = 258
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = 'edtKap'
    end
    object edtZas: TEdit
      Left = 344
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'edtZas'
    end
    object edtPot: TEdit
      Left = 430
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'edtPot'
    end
    object edtZ_P: TEdit
      Left = 515
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = 'edtZ_P'
    end
    object edtRez: TEdit
      Left = 601
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'edtRez'
    end
    object edtPro: TEdit
      Left = 856
      Top = 26
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Text = 'edtPro'
    end
    object edtKapT: TEdit
      Left = 258
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      Text = 'edtKap'
    end
    object edtZasT: TEdit
      Left = 344
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
      Text = 'edtZas'
    end
    object edtPotT: TEdit
      Left = 430
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
      Text = 'edtPot'
    end
    object edtZ_PT: TEdit
      Left = 515
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      Text = 'edtZ_P'
    end
    object edtRezT: TEdit
      Left = 601
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
      Text = 'edtRez'
    end
    object edtProT: TEdit
      Left = 856
      Top = 2
      Width = 80
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
      Text = 'edtPro'
    end
    object edtZakT: TEdit
      Left = 800
      Top = 2
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
      Text = 'edtZak'
    end
    object edtZak: TEdit
      Left = 800
      Top = 26
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 13
      Text = 'edtZak'
    end
    object edtPonudbe: TEdit
      Left = 744
      Top = 26
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 14
      Text = 'edtPonudbe'
    end
    object edtBlokirane: TEdit
      Left = 687
      Top = 26
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 15
      Text = 'edtBlokirane'
    end
  end
  object sqlTip_prostor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'from INVERTI,TIP_PROSTOR'
      'where INVERTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and TIP_PROSTOR.VRSTA_PROSTORA=0'
      '  and INVERTI.PROSTOR_ID=0'
      '  and INVERTI.DATUM=:datum'
      '  and INVERTI.OBRAT_ID=:obrat'
      'order by TIP_PROSTOR.TIP_PROSTOR_ID')
    Left = 1016
    Top = 100
    ParamData = <
      item
        Name = 'datum'
        DataType = ftDateTime
      end
      item
        Name = 'obrat'
        DataType = ftInteger
      end>
    object sqlTip_prostorNAZIV: TStringField
      DisplayLabel = 'Naziv tipa prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlTip_prostorTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sifra'
      DisplayWidth = 4
      FieldName = 'TIP_PROSTOR_ID'
    end
  end
  object sqlInverti_sob: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID, coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as S' +
        'ORT_ID,'
      
        '        TIP_PROSTOR.NAZIV as NAZIVTIPA, INVERTI.KAPACITETA, INVE' +
        'RTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASED' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        INVERTI.KAPACITETA -'
      
        '         ( (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        '+'
      
        '           (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        ') as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI'
      '     inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                           and TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      
        '     left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_' +
        'ID = INVERTI.OBRAT_ID'
      
        '                                     and TIP_PROSTOR_SORT.TIP_PR' +
        'OSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO')
    Left = 624
    Top = 36
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DAT_DO'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_OD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_DO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInverti_sum: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  sum(INVERTI.KAPACITETA) as Kapaciteta,'
      
        '        sum(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / INVERTI.KAPACITETA_L)) AS STZASEDENO,'
      
        '        sum(INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) AS STREZERVIRANO,'
      
        '        sum(INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / INVERTI.KAPACITETA_L)) AS STPOTRJENO,'
      
        '        sum((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / INVERTI.KAPACITETA_L))) AS STZAS_REZ,'
      '        sum(INVERTI.KAPACITETA -'
      
        '         ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '          (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVER' +
        'TI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '          (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POT' +
        'RJENO_Z) / INVERTI.KAPACITETA_L)))) AS STPROSTO'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Left = 1012
    Top = 36
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end>
    object sqlInverti_sumKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlInverti_sumSTZASEDENO: TFloatField
      FieldName = 'STZASEDENO'
    end
    object sqlInverti_sumSTREZERVIRANO: TFloatField
      FieldName = 'STREZERVIRANO'
    end
    object sqlInverti_sumSTPOTRJENO: TFloatField
      FieldName = 'STPOTRJENO'
    end
    object sqlInverti_sumSTZAS_REZ: TFloatField
      FieldName = 'STZAS_REZ'
    end
    object sqlInverti_sumSTPROSTO: TFloatField
      FieldName = 'STPROSTO'
    end
  end
  object sqlInverti_lez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID, coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as S' +
        'ORT_ID,'
      
        '        TIP_PROSTOR.NAZIV AS NAZIVTIPA, INVERTI.KAPACITETA*INVER' +
        'TI.KAPACITETA_L as KAPACITETA, INVERTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZASEDE' +
        'NO_M + INVERTI.ZASEDENO_Z as Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.POTRJE' +
        'NO_M + INVERTI.POTRJENO_Z as P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI.REZ' +
        'ERVIRANO_M + INVERTI.REZERVIRANO_Z as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        (INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) -'
      
        '        ( ((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZAS' +
        'EDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '          ((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI.' +
        'REZERVIRANO_M + INVERTI.REZERVIRANO_Z) +'
      
        '          ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.POT' +
        'RJENO_M + INVERTI.POTRJENO_Z) ) as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI'
      '     inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                           and TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      
        '     left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_' +
        'ID = INVERTI.OBRAT_ID'
      
        '                                     and TIP_PROSTOR_SORT.TIP_PR' +
        'OSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO')
    Left = 632
    Top = 104
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DAT_DO'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_OD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_DO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInv_sum_sob: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  sum(INVERTI.KAPACITETA) as Kapaciteta,'
      
        '        sum(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        'AS STZASEDENO,'
      
        '        sum(INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) AS STREZERVIRANO,'
      
        '        sum(INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        'AS STPOTRJENO,'
      
        '        sum((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ' +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) A' +
        'S STZAS_REZ,'
      '        sum(INVERTI.KAPACITETA -'
      
        '         ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '          (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVER' +
        'TI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LE' +
        'ZISC))) +'
      
        '          (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POT' +
        'RJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))))' +
        ' AS STPROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Left = 708
    Top = 52
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end>
  end
  object sqlInv_sum_lez: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  sum(INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) as Kapacite' +
        'ta,'
      
        '        sum((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.ZA' +
        'SEDENO_M + INVERTI.ZASEDENO_Z) AS STZASEDENO,'
      
        '        sum((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) AS STREZERVIRANO,'
      
        '        sum((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.PO' +
        'TRJENO_M + INVERTI.POTRJENO_Z) AS STPOTRJENO,'
      
        '        sum(((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI.Z' +
        'ASEDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '            ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI.P' +
        'OTRJENO_M + INVERTI.POTRJENO_Z) ) AS STZAS_REZ,'
      '        sum((INVERTI.KAPACITETA*INVERTI.KAPACITETA_L) -'
      
        '            ( ((INVERTI.ZASEDENO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.ZASEDENO_M + INVERTI.ZASEDENO_Z) +'
      
        '              ((INVERTI.REZERVIRANO*INVERTI.KAPACITETA_L) + INVE' +
        'RTI.REZERVIRANO_M + INVERTI.REZERVIRANO_Z) +'
      
        '              ((INVERTI.POTRJENO*INVERTI.KAPACITETA_L) + INVERTI' +
        '.POTRJENO_M + INVERTI.POTRJENO_Z) )) AS STPROSTO'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      '')
    Left = 772
    Top = 104
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
      end>
  end
  object sqlInverti_MZ: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID, TI' +
        'P_PROSTOR.SORT_ID, TIP_PROSTOR.NAZIV AS NAZIVTIPA,'
      
        '       sum(INVR.KAPACITETA) as KAPACITETA, sum(INVR.KAPACITETA_L' +
        ') as KAPACITETA_L,'
      
        '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASED' +
        'ENO_Z) as Z_Z,'
      
        '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJ' +
        'ENO_Z) as P_Z,'
      
        '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum' +
        '(REZERVIRANO_Z) as R_Z,'
      
        '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum' +
        '(REZERVIRANO_S) -'
      '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) -'
      
        '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M' +
        ')) / sum(KAPACITETA_L)) -'
      
        '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z' +
        ')) / sum(KAPACITETA_L)) as F_S,'
      
        '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)' +
        ') as F_M,'
      
        '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)' +
        ') as F_Z'
      'from ('
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,' +
        ' 0 as KAPACITETA, 0 as KAPACITETA_L,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASE' +
        'DENO_M,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASE' +
        'DENO_Z,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASE' +
        'DENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASE' +
        'DENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ,'
      '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z,'
      
        '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVI' +
        'RANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      'group by INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID'
      'union all'
      
        'SELECT INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, ' +
        'INVERTI.KAPACITETA, INVERTI.KAPACITETA_L,'
      
        '       0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.0' +
        ' as ZASEDENO_SM,0.0 as ZASEDENO_SZ,'
      '       (INVERTI.POTRJENO +'
      '        Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) +'
      
        '        Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS PO' +
        'TRJENO_S,'
      
        '       Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJEN' +
        'O_M,'
      
        '       Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJEN' +
        'O_Z,'
      '       (INVERTI.REZERVIRANO +'
      '        Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) +'
      
        '        Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) AS' +
        ' REZERVIRANO_S,'
      
        '       Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZE' +
        'RVIRANO_M,'
      
        '       Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZE' +
        'RVIRANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      ') INVR,TIP_PROSTOR'
      'where TIP_PROSTOR.TIP_PROSTOR_ID=INVR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0'
      
        'group by INVR.Obrat_id, INVR.datum, TIP_PROSTOR.TIP_PROSTOR_ID,T' +
        'IP_PROSTOR.SORT_ID,TIP_PROSTOR.NAZIV'
      '')
    Left = 592
    Top = 190
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DAT_DO'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_OD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_DO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInv_sum_MZ: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sum(KAPACITETA) as KAPACITETA,'
      '       sum(Z_S) as Z_S, sum(Z_M) as Z_M, sum(Z_Z) as Z_Z,'
      '       sum(P_S) as P_S, sum(P_M) as P_M, sum(P_Z) as P_Z,'
      '       sum(R_S) as R_S, sum(R_M) as R_M, sum(R_Z) as R_Z,'
      '       sum(F_S) as F_S, sum(F_M) as F_M, sum(F_Z) as F_Z'
      'from ('
      'select TIP_PROSTOR_ID,'
      
        '       sum(KAPACITETA) as KAPACITETA, sum(KAPACITETA_L) as KAPAC' +
        'ITETA_L,'
      
        '       sum(ZASEDENO_S) as Z_S, sum(ZASEDENO_M) as Z_M, sum(ZASED' +
        'ENO_Z) as Z_Z,'
      
        '       sum(POTRJENO_S) as P_S, sum(POTRJENO_M) as P_M, sum(POTRJ' +
        'ENO_Z) as P_Z,'
      
        '       sum(REZERVIRANO_S) as R_S, sum(REZERVIRANO_M) as R_M, sum' +
        '(REZERVIRANO_Z) as R_Z,'
      
        '       sum(KAPACITETA) - sum(ZASEDENO_S) - sum(POTRJENO_S) - sum' +
        '(REZERVIRANO_S) -'
      '                         sum(ZASEDENO_SM) - sum(ZASEDENO_SZ) -'
      
        '                         Ceil((sum(POTRJENO_M)+sum(REZERVIRANO_M' +
        ')) / sum(KAPACITETA_L)) -'
      
        '                         Ceil((sum(POTRJENO_Z)+sum(REZERVIRANO_Z' +
        ')) / sum(KAPACITETA_L)) as F_S,'
      
        '       ((sum(ZASEDENO_SM)*sum(KAPACITETA_L)) - sum(ZASEDENO_M)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_M)+sum(REZERVIRANO_M), sum(KAPACITETA_L)' +
        ') as F_M,'
      
        '       ((sum(ZASEDENO_SZ)*sum(KAPACITETA_L)) - sum(ZASEDENO_Z)) ' +
        '+'
      
        '       Mod(sum(POTRJENO_Z)+sum(REZERVIRANO_Z), sum(KAPACITETA_L)' +
        ') as F_Z'
      'from ('
      
        'SELECT  INVERTI.TIP_PROSTOR_ID, 0 as KAPACITETA,0 as KAPACITETA_' +
        'L,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,1, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,0,1))) as ZASEDENO_S,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_M,0))) as ZASE' +
        'DENO_M,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(Sign(INVERTI' +
        '.ZASEDENO-INVERTI.KAPACITETA),-1,INVERTI.ZASEDENO_Z,0))) as ZASE' +
        'DENO_Z,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_M,999,0, Decode(INVERTI.ZASE' +
        'DENO_M,0,0, Decode(INVERTI.ZASEDENO_Z,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SM,'
      
        '        Sum(Decode(INVERTI.ZASEDENO_Z,999,0, Decode(INVERTI.ZASE' +
        'DENO_Z,0,0, Decode(INVERTI.ZASEDENO_M,0,Decode(Sign(INVERTI.ZASE' +
        'DENO-INVERTI.KAPACITETA),-1,1,0),0)))) as ZASEDENO_SZ,'
      '        0.0 as POTRJENO_S,0.0 as POTRJENO_M,0.0 as POTRJENO_Z,'
      
        '        0.0 as REZERVIRANO_S,0.0 as REZERVIRANO_M,0.0 as REZERVI' +
        'RANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID<>0 AND'
      '      INVERTI.DATUM=:Dat_od'
      'group by INVERTI.TIP_PROSTOR_ID'
      'union all'
      
        'SELECT  INVERTI.TIP_PROSTOR_ID, INVERTI.KAPACITETA, INVERTI.KAPA' +
        'CITETA_L,'
      
        '        0.0 as ZASEDENO_S,0.0 as ZASEDENO_M,0.0 as ZASEDENO_Z,0.' +
        '0 as ZASEDENO_SM,0.0 as ZASEDENO_SZ,'
      '        (INVERTI.POTRJENO +'
      '         Trunc(INVERTI.POTRJENO_M / INVERTI.KAPACITETA_L) +'
      
        #9' Trunc(INVERTI.POTRJENO_Z / INVERTI.KAPACITETA_L) ) AS POTRJENO' +
        '_S,'
      
        '        Mod(INVERTI.POTRJENO_M , INVERTI.KAPACITETA_L) AS POTRJE' +
        'NO_M,'
      
        '        Mod(INVERTI.POTRJENO_Z , INVERTI.KAPACITETA_L) AS POTRJE' +
        'NO_Z,'
      '        (INVERTI.REZERVIRANO +'
      '         Trunc(INVERTI.REZERVIRANO_M / INVERTI.KAPACITETA_L) +'
      
        '         Trunc(INVERTI.REZERVIRANO_Z / INVERTI.KAPACITETA_L) ) A' +
        'S REZERVIRANO_S,'
      
        '        Mod(INVERTI.REZERVIRANO_M , INVERTI.KAPACITETA_L) AS REZ' +
        'ERVIRANO_M,'
      
        '        Mod(INVERTI.REZERVIRANO_Z , INVERTI.KAPACITETA_L) AS REZ' +
        'ERVIRANO_Z'
      'FROM INVERTI'
      'WHERE INVERTI.OBRAT_ID=:Obrat AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM=:Dat_od'
      ') INVR'
      'group by TIP_PROSTOR_ID'
      ')'
      '')
    Left = 678
    Top = 174
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlInv_sum_MZKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlInv_sum_MZZ_S: TFloatField
      FieldName = 'Z_S'
    end
    object sqlInv_sum_MZZ_M: TFloatField
      FieldName = 'Z_M'
    end
    object sqlInv_sum_MZZ_Z: TFloatField
      FieldName = 'Z_Z'
    end
    object sqlInv_sum_MZP_S: TFloatField
      FieldName = 'P_S'
    end
    object sqlInv_sum_MZP_M: TFloatField
      FieldName = 'P_M'
    end
    object sqlInv_sum_MZP_Z: TFloatField
      FieldName = 'P_Z'
    end
    object sqlInv_sum_MZR_S: TFloatField
      FieldName = 'R_S'
    end
    object sqlInv_sum_MZR_M: TFloatField
      FieldName = 'R_M'
    end
    object sqlInv_sum_MZR_Z: TFloatField
      FieldName = 'R_Z'
    end
    object sqlInv_sum_MZF_S: TFloatField
      FieldName = 'F_S'
    end
    object sqlInv_sum_MZF_M: TFloatField
      FieldName = 'F_M'
    end
    object sqlInv_sum_MZF_Z: TFloatField
      FieldName = 'F_Z'
    end
  end
  object cdsMinProsto: TClientDataSet
    Aggregates = <>
    Params = <>
    OnCalcFields = cdsMinProstoCalcFields
    Left = 1000
    Top = 164
    object cdsMinProstoTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PROSTOR_ID'
    end
    object cdsMinProstoNAZIVTIPA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPA'
      Size = 30
    end
    object cdsMinProstoDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 14
      FieldName = 'DATUM'
    end
    object cdsMinProstoKAPACITETA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kapaciteta'
      DisplayWidth = 10
      FieldName = 'KAPACITETA'
    end
    object cdsMinProstoStZasedeno: TStringField
      DisplayLabel = 'Zasedeno'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StZasedeno'
      Calculated = True
    end
    object cdsMinProstoStPotrjeno: TStringField
      DisplayLabel = 'Potrjeno'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StPotrjeno'
      Calculated = True
    end
    object cdsMinProstoStZas_rez: TStringField
      DisplayLabel = 'Zased. + potrj.'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StZas_rez'
      Calculated = True
    end
    object cdsMinProstoStRezervirano: TStringField
      DisplayLabel = 'Rezervirano'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StRezervirano'
      Calculated = True
    end
    object cdsMinProstoBLOKIRANE: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Blokirane'
      FieldKind = fkCalculated
      FieldName = 'BLOKIRANE'
      Calculated = True
    end
    object cdsMinProstoZAKUP: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      FieldKind = fkCalculated
      FieldName = 'ZAKUP'
      Calculated = True
    end
    object cdsMinProstoPONUDBE: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Ponudbe'
      FieldKind = fkCalculated
      FieldName = 'PONUDBE'
      Calculated = True
    end
    object cdsMinProstoStProsto: TStringField
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StProsto'
      Calculated = True
    end
    object cdsMinProstoOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object cdsMinProstoZ_S: TFloatField
      FieldName = 'Z_S'
      Visible = False
    end
    object cdsMinProstoZ_M: TFloatField
      FieldName = 'Z_M'
      Visible = False
    end
    object cdsMinProstoZ_Z: TFloatField
      FieldName = 'Z_Z'
      Visible = False
    end
    object cdsMinProstoP_S: TFloatField
      FieldName = 'P_S'
      Visible = False
    end
    object cdsMinProstoP_M: TFloatField
      FieldName = 'P_M'
      Visible = False
    end
    object cdsMinProstoP_Z: TFloatField
      FieldName = 'P_Z'
      Visible = False
    end
    object cdsMinProstoR_S: TFloatField
      FieldName = 'R_S'
      Visible = False
    end
    object cdsMinProstoR_M: TFloatField
      FieldName = 'R_M'
      Visible = False
    end
    object cdsMinProstoR_Z: TFloatField
      FieldName = 'R_Z'
      Visible = False
    end
    object cdsMinProstoF_S: TFloatField
      FieldName = 'F_S'
      Visible = False
    end
    object cdsMinProstoF_M: TFloatField
      FieldName = 'F_M'
      Visible = False
    end
    object cdsMinProstoF_Z: TFloatField
      FieldName = 'F_Z'
      Visible = False
    end
    object cdsMinProstoKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Visible = False
    end
    object cdsMinProstoZ: TFloatField
      FieldName = 'Z'
      Visible = False
    end
    object cdsMinProstoSORT_ID: TFloatField
      FieldName = 'SORT_ID'
      Visible = False
    end
    object cdsMinProstoPON: TFloatField
      FieldName = 'PON'
      Origin = 'PON'
      Visible = False
    end
    object cdsMinProstoB: TFloatField
      FieldName = 'B'
      Origin = 'B'
      Visible = False
    end
  end
  object sqlZakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ('
      
        'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLI' +
        'KO,'
      
        '              Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_L' +
        'EZISC),0) KOLIKO_L from ('
      'select * from ('
      
        'select DATUM, PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJA_ID, sum(KOL' +
        'IKO_S) KOLIKO_S from ('
      'select * from ('
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCI' +
        'JA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,TIP_PROSTOR,DATUM'
      'where DATUM.DATUM >= :Datum AND'
      '      DATUM.DATUM <= :DatumDo AND'
      
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AN' +
        'D'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      ZAKUP.DATUM_DO > :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      ZAKUP.OBRAT_ID = :Obrat'
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S'
      'FROM ('
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID,'
      '       DATUM_ZAC,DATUM_KON,'
      '       -sum(KOLIKO_S) as KOLIKO_S'
      'from ('
      
        'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV' +
        '_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) *'
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.' +
        'KOLIKO_OSEB'
      '                  ) as KOLIKO_S'
      'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERVACIJA.POGODBA_ID<>0 and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      'where KOLIKO_S>0'
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, REZ' +
        'ERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PREMESTITEV.PROSTOR_ID) as KOLIKO_S'
      'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA,REZERV_DOLOCILA'
      'where REZERVACIJA.POGODBA_ID<>0 and'
      '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      
        '      PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID an' +
        'd'
      '      PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID and'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, REZERV_DOLOC' +
        'ILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      ') R, ('
      'SELECT DATUM '
      'FROM DATUM '
      'where DATUM >= :Datum AND '
      '      DATUM <= :DatumDo '
      ') I'
      'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1'
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID'
      ')'
      
        'group by DATUM, POGODBA_ID,PARTNER_ID, TIP_PROSTOR_ID, KATEGORIJ' +
        'A_ID'
      ')'
      'where KOLIKO_S>0'
      ') ZAK,'
      
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TI' +
        'P_PROSTOR) TIP'
      'where  ZAK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID'
      'group by ZAK.DATUM,ZAK.TIP_PROSTOR_ID) RZ'
      'group by DATUM'
      'order by DATUM')
    Left = 826
    Top = 138
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZakupDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZakupKOLIKO: TFloatField
      FieldName = 'KOLIKO'
    end
    object sqlZakupKOLIKO_L: TFloatField
      FieldName = 'KOLIKO_L'
    end
  end
  object sqlOpomnik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from prazniki'
      'where datum >= :Datum '
      '  and datum <= :DatumDo'
      '  and (OBRAT_ID is null OR OBRAT_ID=:Obrat)')
    Left = 776
    Top = 26
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
      end>
    object sqlOpomnikDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlOpomnikOPIS: TStringField
      FieldName = 'OPIS'
      Size = 40
    end
  end
  object sqlZakup_allTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ('
      
        'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLI' +
        'KO,'
      
        '              Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*2),0) KO' +
        'LIKO_L from ('
      'select * from ('
      'select DATUM, PARTNER_ID,  '
      '       sum(KOLIKO_S) KOLIKO_S from ('
      'select * from ('
      
        'select DATUM.DATUM, ZAKUP.POGODBA_ID, ZAKUP.PARTNER_ID, ZAKUP.TI' +
        'P_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) - ZAKUP.OPCI' +
        'JA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,TIP_PROSTOR,DATUM'
      'where DATUM.DATUM >= :Datum AND'
      '      DATUM.DATUM <= :DatumDo AND'
      
        '      DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 AN' +
        'D'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      ZAKUP.DATUM_DO > :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      ZAKUP.OBRAT_ID = :Obrat'
      
        'group by ZAKUP.POGODBA_ID,ZAKUP.PARTNER_ID,ZAKUP.TIP_PROSTOR_ID,' +
        'TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      
        'SELECT I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATEGO' +
        'RIJA_ID,SUM(R.KOLIKO_S) KOLIKO_S'
      'FROM ('
      'select POGODBA_ID,PARTNER_ID, TIP_PROSTORA, KATEGORIJA_ID,'
      '       DATUM_ZAC,DATUM_KON,'
      '       -sum(KOLIKO_S) as KOLIKO_S'
      'from ('
      
        'select REZERVACIJA.POGODBA_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV' +
        '_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      
        '       trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KOR' +
        'ISTI_OSEB) *'
      
        '                   REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DOLOCILA.' +
        'KOLIKO_OSEB'
      '                  ) as KOLIKO_S'
      'from TIP_PROSTOR,REZERVACIJA,REZERV_DOLOCILA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERVACIJA.POGODBA_ID<>0 and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      'where KOLIKO_S>0'
      
        'group by POGODBA_ID,PARTNER_ID,TIP_PROSTORA,KATEGORIJA_ID,DATUM_' +
        'ZAC,DATUM_KON'
      'union all'
      
        'select REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID PARTNER_ID, PRE' +
        'MESTITEV.TIP_PROSTOR_ID TIP_PROSTORA, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       trunc(PREMESTITEV.DAT_ZAC) DATUM_ZAC,PREMESTITEV.DAT_KON ' +
        'DATUM_KON,'
      '       -count(distinct PROSTOR_ID) as KOLIKO_S'
      'from TIP_PROSTOR,PRIJAVA,PREMESTITEV,REZERVACIJA'
      'where REZERVACIJA.POGODBA_ID<>0 and'
      '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      '      (TIP_PROSTOR.KATEGORIJA_ID = :Kat OR 0 = :Kat) AND'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AN' +
        'D'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AN' +
        'D'
      '      PREMESTITEV.DAT_KON > :Datum AND'
      '      trunc(PREMESTITEV.DAT_ZAC) <= :DatumDo AND'
      '      PREMESTITEV.VRSTA_STORITVE=3 AND'
      '      PREMESTITEV.STATUS='#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39
      
        'group by REZERVACIJA.POGODBA_ID,PRIJAVA.SKUPINA_ID, PREMESTITEV.' +
        'TIP_PROSTOR_ID, TIP_PROSTOR.KATEGORIJA_ID,'
      '       trunc(PREMESTITEV.DAT_ZAC),PREMESTITEV.DAT_KON'
      ') R, ('
      'SELECT DATUM '
      'FROM DATUM '
      'where DATUM >= :Datum AND '
      '      DATUM <= :DatumDo '
      ') I'
      'WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1'
      
        'GROUP BY I.DATUM,R.POGODBA_ID,R.PARTNER_ID,R.TIP_PROSTORA,R.KATE' +
        'GORIJA_ID'
      ')'
      'group by DATUM, POGODBA_ID,PARTNER_ID'
      ')'
      'where KOLIKO_S>0'
      ') ZAK'
      'group by ZAK.DATUM'
      ') RZ'
      'group by DATUM'
      'order by DATUM'
      '')
    Left = 902
    Top = 144
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInverti_sob_blok: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID,'
      '       I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L,'
      '       I.Z_S,'
      '       I.Z_M, I.Z_Z,'
      '       I.P_S,'
      '       I.P_M, I.P_Z,'
      '       I.R_S + COUNT(BS.PROSTOR_ID) AS R_S,'
      '       I.R_M, I.R_Z,'
      '       I.F_S - COUNT(BS.PROSTOR_ID) AS F_S,'
      '       I.F_M, I.F_Z'
      'from ('
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID,coalesce(TIP_PROSTOR_SORT.SORT_ID,TIP_PROSTOR.SORT_ID) as SO' +
        'RT_ID,'
      
        '        TIP_PROSTOR.NAZIV as NAZIVTIPA, INVERTI.KAPACITETA, INVE' +
        'RTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASED' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        INVERTI.KAPACITETA -'
      
        '         ( (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        '+'
      
        '           (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        ') as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI'
      '     inner join TIP_PROSTOR on TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                           and TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      
        '     left outer join TIP_PROSTOR_SORT on TIP_PROSTOR_SORT.OBRAT_' +
        'ID = INVERTI.OBRAT_ID'
      
        '                                     and TIP_PROSTOR_SORT.TIP_PR' +
        'OSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      'WHERE INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      ') I  LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON-1'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      'GROUP BY I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID,'
      '        I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L,'
      '        I.Z_S,'
      '        I.Z_M, I.Z_Z,'
      '        I.P_S,'
      '        I.P_M, I.P_Z,'
      '        I.R_S,'
      '        I.R_M, I.R_Z,'
      '        I.F_S,'
      '        I.F_M, I.F_Z')
    Left = 912
    Top = 26
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DAT_DO'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_OD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_DO'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInv_sum_sob_blok: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  sum(KAPACITETA) as Kapaciteta,'
      '        sum(Z_S) AS STZASEDENO,'
      '        sum(R_S) AS STREZERVIRANO,'
      '        sum(P_S) AS STPOTRJENO,'
      '        sum(Z_S + P_S) AS STZAS_REZ,'
      '        sum(KAPACITETA - (Z_S + R_S + P_S)) AS STPROSTO'
      'from ('
      'select I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID,'
      '       I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L,'
      '       I.Z_S,'
      '       I.Z_M, I.Z_Z,'
      '       I.P_S,'
      '       I.P_M, I.P_Z,'
      '       I.R_S + COUNT(BS.PROSTOR_ID) AS R_S,'
      '       I.R_M, I.R_Z,'
      '       I.F_S - COUNT(BS.PROSTOR_ID) AS F_S,'
      '       I.F_M, I.F_Z'
      'from ('
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, TIP_PROSTOR.TIP_PROSTOR' +
        '_ID,TIP_PROSTOR.SORT_ID,'
      
        '        TIP_PROSTOR.NAZIV as NAZIVTIPA, INVERTI.KAPACITETA, INVE' +
        'RTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASED' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) as ' +
        'P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        INVERTI.KAPACITETA -'
      
        '         ( (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        '+'
      
        '           (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) ' +
        ') as F_S,'
      '        0.0 as F_M, 0.0 as F_Z'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM = :Dat_od'
      ') I  LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON-1'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      'GROUP BY I.OBRAT_ID, I.DATUM, I.TIP_PROSTOR_ID,I.SORT_ID,'
      '        I.NAZIVTIPA, I.KAPACITETA, I.KAPACITETA_L,'
      '        I.Z_S,'
      '        I.Z_M, I.Z_Z,'
      '        I.P_S,'
      '        I.P_M, I.P_Z,'
      '        I.R_S,'
      '        I.R_M, I.R_Z,'
      '        I.F_S,'
      '        I.F_M, I.F_Z)')
    Left = 904
    Top = 86
    ParamData = <
      item
        Name = 'OBRAT'
      end
      item
        Name = 'Dat_od'
      end>
  end
  object sqlPonudbe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select DATUM, sum(KOLIKO) KOLIKO, sum(KOLIKO_L) KOLIKO_L from ('
      
        'select DATUM, Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLI' +
        'KO,'
      
        '              Decode(Sign(sum(KOLIKO_S)),1,sum(KOLIKO_S*TIP.ST_L' +
        'EZISC),0) KOLIKO_L from ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           RD.TIP_PROSTORA as TIP_PROSTOR_ID,'
      '                           sum(RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               ) KOLIKO_S'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID = :Obrat'
      '                      and RD.DATUM_KON >= :Datum'
      '                      and RD.DATUM_ZAC <= :DatumDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      
        '                      and DATUM.DATUM between :Datum and :DatumD' +
        'o'
      
        '                    group by RD.OBRAT_ID, DATUM.DATUM, RD.TIP_PR' +
        'OSTORA'
      ') PON,'
      
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TI' +
        'P_PROSTOR) TIP'
      'where  PON.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID'
      'group by PON.DATUM,PON.TIP_PROSTOR_ID) RZ'
      'group by DATUM'
      'order by DATUM')
    Left = 850
    Top = 202
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlPonudbeDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlPonudbeKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Origin = 'KOLIKO'
    end
    object sqlPonudbeKOLIKO_L: TFloatField
      FieldName = 'KOLIKO_L'
      Origin = 'KOLIKO_L'
    end
  end
  object sqlBlokirane: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, sum(BLOK.KOLIKO) KOLIKO,'
      '              sum(BLOK.KOLIKO*TIP.ST_LEZISC) KOLIKO_L'
      'from ('
      '        select BS.OBRAT_ID,'
      '               DATUM, BS.TIP_PROSTOR_ID,'
      '               COUNT(BS.PROSTOR_ID) KOLIKO'
      '        from DATUM, BLOKIRANE_SOBE BS'
      '        where BS.OBRAT_ID = :OBRAT'
      '          and BS.VRSTA_PROSTORA = 0'
      
        '          and ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(SYSDATE) ' +
        ' )'
      '             OR (BS.OBLIKA=1) )'
      
        '          and DATUM.DATUM between BS.DATUM_ZAC AND BS.DATUM_KON-' +
        '1'
      '          and DATUM.DATUM between :Datum and :DatumDo'
      '        group by BS.OBRAT_ID, DATUM, BS.TIP_PROSTOR_ID'
      ') BLOK,'
      
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TI' +
        'P_PROSTOR) TIP'
      'where  BLOK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID'
      'group by DATUM'
      'order by DATUM')
    Left = 858
    Top = 266
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
    object sqlBlokiraneDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlBlokiraneKOLIKO: TFloatField
      FieldName = 'KOLIKO'
      Origin = 'KOLIKO'
    end
    object sqlBlokiraneKOLIKO_L: TFloatField
      FieldName = 'KOLIKO_L'
      Origin = 'KOLIKO_L'
    end
  end
  object sqlBlok_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, sum(BLOK.KOLIKO) KOLIKO,'
      '              sum(BLOK.KOLIKO*TIP.ST_LEZISC) KOLIKO_L'
      'from ('
      '        select BS.OBRAT_ID,'
      '               DATUM, BS.TIP_PROSTOR_ID,'
      '               cast(COUNT(BS.PROSTOR_ID) as float) KOLIKO'
      '        from DATUM, BLOKIRANE_SOBE BS'
      '        where BS.OBRAT_ID = :OBRAT'
      '          and BS.VRSTA_PROSTORA = 0'
      
        '          and ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CONVERT(date, G' +
        'etDate())  )'
      '             OR (BS.OBLIKA=1) )'
      
        '          and DATUM.DATUM between BS.DATUM_ZAC AND BS.DATUM_KON-' +
        '1'
      '          and DATUM.DATUM between :Datum and :DatumDo'
      '        group by BS.OBRAT_ID, DATUM, BS.TIP_PROSTOR_ID'
      ') BLOK,'
      
        '(select TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.ST_LEZISC from TI' +
        'P_PROSTOR) TIP'
      'where  BLOK.TIP_PROSTOR_ID=TIP.TIP_PROSTOR_ID'
      'group by DATUM'
      'order by DATUM')
    Left = 938
    Top = 274
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
end
