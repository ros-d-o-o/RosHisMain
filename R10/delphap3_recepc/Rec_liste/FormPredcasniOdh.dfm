object frmPredcasniOdh: TfrmPredcasniOdh
  Left = 75
  Top = 99
  Caption = 'Pred'#269'asni Odhodi'
  ClientHeight = 453
  ClientWidth = 776
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 434
    Width = 776
    Height = 19
    Panels = <>
    ExplicitTop = 433
    ExplicitWidth = 772
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 776
    Height = 105
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 772
    object Label2: TLabel
      Left = 41
      Top = 42
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 10
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 240
      Top = 72
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 84
      Top = 39
      Width = 349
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
    object EditDatumOd: TMaskEdit
      Left = 84
      Top = 69
      Width = 117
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 313
      Top = 69
      Width = 120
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
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 774
      Height = 32
      Align = alTop
      Caption = 'Lista pred'#269'asnih odhodov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 770
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 397
    Width = 776
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 391
    DesignSize = (
      776
      37)
    object btnCancel: TBitBtn
      Left = 688
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 10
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
  end
  object grdPredcasni: TwwDBGrid
    Left = 0
    Top = 105
    Width = 776
    Height = 251
    Selected.Strings = (
      'IME_GOSTA'#9'40'#9'Ime gosta'
      'PROSTOR_ID'#9'10'#9'Soba'
      'DAT_PRI'#9'12'#9'Prihod'
      'DAT_ODH'#9'12'#9'Odhod'
      'DATUM_KON'#9'12'#9'Rezerv. do'
      'Nocitve'#9'10'#9'Izpadle no'#269'itve'
      'REZERVACIJA_ID'#9'10'#9'Rezerv.'
      'SKUPINA'#9'35'#9'Skupina'
      'TIP_GOSTA'#9'30'#9'Tip gosta'
      'TIP_PROGRAMA'#9'30'#9'Tip programa'
      'Opomba_racuna'#9'150'#9'Opomba')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPredcasni
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = PostaviPregled
    ExplicitWidth = 772
    ExplicitHeight = 244
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 356
    Width = 776
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 349
    ExplicitWidth = 772
    object Label11: TLabel
      Left = 39
      Top = 14
      Width = 84
      Height = 16
      Caption = #352'tevilo gostov:'
    end
    object Label12: TLabel
      Left = 213
      Top = 14
      Width = 90
      Height = 16
      Caption = 'Izpadle no'#269'itve:'
    end
    object SkupajGostov: TEdit
      Left = 133
      Top = 11
      Width = 60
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
      Text = 'SkupajGostov'
    end
    object SkupajNoci: TEdit
      Left = 313
      Top = 11
      Width = 60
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
      Text = 'SkupajNoci'
    end
  end
  object dsPredcasni: TwwDataSource
    DataSet = sqlPredcasni
    Left = 506
    Top = 32
  end
  object sqlPredcasni: TFDQuery
    OnCalcFields = sqlPredcasniCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.NAZIV as Ime_gosta, PREMESTITEV.PROSTOR_ID,'
      '       Trunc(PRIJAVA.DAT_PRI) as DAT_PRI, PRIJAVA.DAT_ODH,'
      '       PRIJAVA.REZERVACIJA_ID, PARTNER.NAZIV as Skupina,'
      '       REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      
        '       TIP_GOST.NAZIV as Tip_gosta, TIP_PROGRAM.NAZIV as Tip_pro' +
        'grama,'
      
        '       PRIJAVA.OPOMBA, PRIJAVA.PRIJAVA_ID, RACUN.DATUM_RAC, RACU' +
        'N.OPOMBA as OPOMBA_R'
      
        'from PRIJAVA,GOST,PREMESTITEV,PARTNER,TIP_GOST,TIP_PROGRAM,REZER' +
        'V_DOLOCILA,'
      
        '     (select RACUNI.PRIJAVA_ID, least(RACUNI.DATUM_DO,trunc(RACU' +
        'NI.DATUM_RACUNA)) as DATUM_RAC, RACUNI.OPOMBA'
      '      from RACUNI'
      '      where RACUNI.HOTEL_PROST = 0'
      '        and RACUNI.RACUN_ZAP = 0'
      '        and RACUNI.STATUS in (1,2)'
      '      union'
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID, least(RACUNI.DATUM_DO,tru' +
        'nc(RACUNI.DATUM_RACUNA)) as DATUM_RAC, RACUNI.OPOMBA'
      '      from RACUNI,RACUN_PRIJAVE'
      '      where RACUNI.HOTEL_PROST = 0'
      '        and RACUNI.RACUN_ZAP = 0'
      '        and RACUNI.STATUS in (1,2)'
      '        and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID ) RACUN'
      'where PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PREMESTITEV.PRIJAVLJEN = '#39'N'#39
      '  and PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+)'
      '  and PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)'
      '  and PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      '  and PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and ( (PRIJAVA.DAT_ODH < REZERV_DOLOCILA.DATUM_KON) OR'
      
        '        (PRIJAVA.DAT_ODH = REZERV_DOLOCILA.DATUM_KON AND PRIJAVA' +
        '.DAT_ODH > RACUN.DATUM_RAC) )'
      '  and RACUN.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '
      '  and PRIJAVA.DAT_ODH >= :DatumOd'
      '  and PRIJAVA.DAT_ODH <= :DatumDo'
      '  and PRIJAVA.OBRAT_ID = :Obrat'
      'order by PRIJAVA.DAT_ODH,PREMESTITEV.PROSTOR_ID'
      '')
    Left = 462
    Top = 40
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 37602d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end>
    object sqlPredcasniIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlPredcasniPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object sqlPredcasniDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 12
      FieldName = 'DAT_PRI'
    end
    object sqlPredcasniDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 12
      FieldName = 'DAT_ODH'
    end
    object sqlPredcasniDATUM_KON: TDateTimeField
      DisplayLabel = 'Rezerv. do'
      DisplayWidth = 12
      FieldName = 'DATUM_KON'
    end
    object sqlPredcasniNocitve: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Izpadle no'#269'itve'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Nocitve'
      Calculated = True
    end
    object sqlPredcasniREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezerv.'
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlPredcasniSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 35
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlPredcasniTIP_GOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'TIP_GOSTA'
      Size = 30
    end
    object sqlPredcasniTIP_PROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'TIP_PROGRAMA'
      Size = 30
    end
    object sqlPredcasniOpomba_racuna: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 150
      FieldKind = fkCalculated
      FieldName = 'Opomba_racuna'
      Size = 150
      Calculated = True
    end
    object sqlPredcasniOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 150
      FieldName = 'OPOMBA'
      Visible = False
      Size = 255
    end
    object sqlPredcasniDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 12
      FieldName = 'DATUM_ZAC'
      Visible = False
    end
    object sqlPredcasniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object sqlPredcasniDATUM_RAC: TDateTimeField
      FieldName = 'DATUM_RAC'
      Visible = False
    end
    object sqlPredcasniOPOMBA_R: TStringField
      FieldName = 'OPOMBA_R'
      Visible = False
      Size = 150
    end
  end
  object sqlPredcasniMSSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.NAZIV as Ime_gosta, PREMESTITEV.PROSTOR_ID,'
      
        '       CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIM' +
        'E) as DAT_PRI, PRIJAVA.DAT_ODH,'
      '       PRIJAVA.REZERVACIJA_ID, PARTNER.NAZIV as Skupina,'
      '       REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      
        '       TIP_GOST.NAZIV as Tip_gosta, TIP_PROGRAM.NAZIV as Tip_pro' +
        'grama,'
      '       PRIJAVA.OPOMBA, PRIJAVA.PRIJAVA_ID,'
      
        '       CAST(ROUND(CAST(RACUN.DATUM_RAC AS FLOAT),0,1) AS DATETIM' +
        'E) as DATUM_RAC,'
      '       RACUN.OPOMBA as OPOMBA_R'
      
        'from PRIJAVA  LEFT OUTER JOIN PARTNER ON PRIJAVA.SKUPINA_ID=PART' +
        'NER.PARTNER_ID LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=T' +
        'IP_GOST.TIP_GOST_ID LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_P' +
        'ROGRAM_ID=TIP_PROGRAM.TIP_PROGRAM_ID,'
      '     GOST,PREMESTITEV,REZERV_DOLOCILA,'
      
        '     (select RACUNI.PRIJAVA_ID, CAST(ROUND(CAST(RACUNI.DATUM_RAC' +
        'UNA AS FLOAT),0,1) AS DATETIME) as DATUM_RAC, RACUNI.OPOMBA'
      '      from RACUNI'
      '      where RACUNI.HOTEL_PROST = 0'
      '        and RACUNI.RACUN_ZAP = 0'
      '        and RACUNI.STATUS in (1,2)'
      '      union'
      
        '      select RACUN_PRIJAVE.PRIJAVA_ID, CAST(ROUND(CAST(RACUNI.DA' +
        'TUM_RACUNA AS FLOAT),0,1) AS DATETIME) as DATUM_RAC, RACUNI.OPOM' +
        'BA'
      '      from RACUNI,RACUN_PRIJAVE'
      '      where RACUNI.HOTEL_PROST = 0'
      '        and RACUNI.RACUN_ZAP = 0'
      '        and RACUNI.STATUS in (1,2)'
      '        and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID ) RACUN'
      'where PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PREMESTITEV.PRIJAVLJEN = '#39'N'#39
      '  and PRIJAVA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID'
      '  and PRIJAVA.POSTAVKA_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and ( (PRIJAVA.DAT_ODH < REZERV_DOLOCILA.DATUM_KON) OR'
      
        '        (PRIJAVA.DAT_ODH = REZERV_DOLOCILA.DATUM_KON AND PRIJAVA' +
        '.DAT_ODH > RACUN.DATUM_RAC) )'
      '  and RACUN.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.DAT_ODH >= :DatumOd'
      '  and PRIJAVA.DAT_ODH <= :DatumDo'
      '  and PRIJAVA.OBRAT_ID = :Obrat'
      'order by PRIJAVA.DAT_ODH,PREMESTITEV.PROSTOR_ID'
      '')
    Left = 566
    Top = 30
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 37602d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end>
  end
end
