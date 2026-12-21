object frmZasedenost_S: TfrmZasedenost_S
  Left = 299
  Top = 57
  Caption = 'Pregled zasedenosti hotela - sobe'
  ClientHeight = 443
  ClientWidth = 673
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 424
    Width = 673
    Height = 19
    Panels = <>
    ExplicitTop = 423
    ExplicitWidth = 669
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 673
    Height = 129
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 669
    object Label2: TLabel
      Left = 37
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 7
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 186
      Top = 71
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 39
      Width = 257
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumDo: TMaskEdit
      Left = 257
      Top = 69
      Width = 80
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 69
      Width = 80
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object cbVsiObrati: TCheckBox
      Left = 350
      Top = 43
      Width = 71
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 3
      OnClick = cbVsiObratiClick
    end
    object cbTipi: TCheckBox
      Left = 11
      Top = 99
      Width = 170
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po:  tipih prostorov'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
    object cbDnevi: TCheckBox
      Left = 192
      Top = 99
      Width = 121
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po dnevih'
      TabOrder = 5
      OnClick = cbDneviClick
    end
    object cbDneviTeden: TCheckBox
      Left = 477
      Top = 99
      Width = 164
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po dnevih v tednu'
      TabOrder = 7
      OnClick = cbDneviTedenClick
    end
    object cbMeseci: TCheckBox
      Left = 329
      Top = 99
      Width = 128
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po mesecih'
      TabOrder = 6
      OnClick = cbMeseciClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 671
      Height = 32
      Align = alTop
      Caption = 'Pregled zasedenosti hotela - sobe'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 667
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 386
    Width = 673
    Height = 38
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 385
    ExplicitWidth = 669
    DesignSize = (
      673
      38)
    object btnCancel: TBitBtn
      Left = 592
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 588
    end
    object btnTiskaj: TBitBtn
      Left = 88
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object grdZasedenost: TwwDBGrid
    Left = 0
    Top = 129
    Width = 673
    Height = 216
    Selected.Strings = (
      'NAZIV_OBR'#9'30'#9'Obrat'
      'NAZIV_KAT'#9'30'#9'Kategorija'
      'DATUM'#9'10'#9'Datum'
      'DANV_TEDNU'#9'12'#9'Dan v tednu'
      'NAZIV_TP'#9'30'#9'Tip prostora'
      'Kapaciteta'#9'10'#9#352't. sob'
      'STEVZASEDENIH'#9'10'#9'Prodane'
      'Proste'#9'10'#9'Proste'
      'Procent'#9'10'#9'% zasedenosti')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsZasedenost_S
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    RowHeightPercent = 120
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdZasedenostEnter
    ExplicitWidth = 669
    ExplicitHeight = 215
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 345
    Width = 673
    Height = 41
    Align = alBottom
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 344
    ExplicitWidth = 669
    object Label7: TLabel
      Left = 146
      Top = 14
      Width = 90
      Height = 16
      Caption = 'SKUPAJ HOTEL:'
    end
    object Skup_sobe: TEdit
      Left = 242
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 0
      Text = 'Skup_sobe'
    end
    object Skup_P: TEdit
      Left = 309
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 1
      Text = 'Skup_P'
    end
    object Skup_N: TEdit
      Left = 376
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 2
      Text = 'Skup_N'
    end
    object Skup_Proc: TEdit
      Left = 443
      Top = 10
      Width = 60
      Height = 24
      TabOrder = 3
      Text = 'Skup_Proc'
    end
  end
  object sqlZasedenost_S: TFDQuery
    OnCalcFields = sqlZasedenost_SCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV as NAZIV_OBR,'
      '       SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV as NAZIV_KAT,'
      '       SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as NAZIV_TP,'
      '       SINT_SOBE.DATUM,'
      '       RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'D'#39'),1,1),1) Dan,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'Day'#39'),1,12),12) DanV' +
        '_Tednu,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(S' +
        'INT_SOBE.DATUM,'#39'MON'#39'),1,6),6) as Mesec,'
      '       SUM(SINT_SOBE.ZASEDENE_SOBE) as StevZasedenih'
      'FROM SINT_SOBE, KATEGORIJA, TIP_PROSTOR, STR_MESTO'
      'WHERE SINT_SOBE.OBRAT_ID>=:ObratOd AND'
      '      SINT_SOBE.OBRAT_ID<=:ObratDo AND'
      '      SINT_SOBE.DATUM>=:OdDatum AND'
      '      SINT_SOBE.DATUM<=:DoDatum AND'
      '      SINT_SOBE.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) AND'
      '      SINT_SOBE.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0'
      'GROUP BY SINT_SOBE.OBRAT_ID, STR_MESTO.NAZIV,'
      '         SINT_SOBE.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         SINT_SOBE.DATUM,'
      '         SINT_SOBE.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,'
      '         RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'D'#39'),1,1),1),'
      '         RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'Day'#39'),1,12),12),'
      
        '         RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR' +
        '(SINT_SOBE.DATUM,'#39'MON'#39'),1,6),6)'
      
        'ORDER BY SINT_SOBE.OBRAT_ID,SINT_SOBE.KATEGORIJA_ID,SINT_SOBE.DA' +
        'TUM,SINT_SOBE.TIP_PROSTOR_ID,'
      '         RPAD(SUBSTR(TO_CHAR(SINT_SOBE.DATUM,'#39'D'#39'),1,1),1)')
    Left = 488
    Top = 32
    ParamData = <
      item
        Name = 'ObratOd'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'ObratDo'
        DataType = ftInteger
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36220d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36229d
      end>
    object sqlZasedenost_SNAZIV_OBR: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 30
      FieldName = 'NAZIV_OBR'
      Size = 30
    end
    object sqlZasedenost_SNAZIV_KAT: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 30
      FieldName = 'NAZIV_KAT'
      Size = 30
    end
    object sqlZasedenost_SDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 10
      FieldName = 'DATUM'
    end
    object sqlZasedenost_SDANV_TEDNU: TStringField
      DisplayLabel = 'Dan v tednu'
      DisplayWidth = 12
      FieldName = 'DANV_TEDNU'
      Size = 12
    end
    object sqlZasedenost_SMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 10
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlZasedenost_SNAZIV_TP: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlZasedenost_SKapaciteta: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. sob'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Kapaciteta'
      Calculated = True
    end
    object sqlZasedenost_SSTEVZASEDENIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prodane'
      DisplayWidth = 10
      FieldName = 'STEVZASEDENIH'
    end
    object sqlZasedenost_SProste: TIntegerField
      Alignment = taLeftJustify
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Proste'
      Calculated = True
    end
    object sqlZasedenost_SProcent: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zasedenosti'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlZasedenost_SKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlZasedenost_STIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlZasedenost_SOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlZasedenost_SDAN: TStringField
      DisplayWidth = 1
      FieldName = 'DAN'
      Visible = False
      Size = 1
    end
  end
  object dsZasedenost_S: TwwDataSource
    DataSet = sqlZasedenost_S
    Left = 576
    Top = 32
  end
end
