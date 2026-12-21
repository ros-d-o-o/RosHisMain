object frmPromet_vrsta_plac: TfrmPromet_vrsta_plac
  Left = 209
  Top = 25
  Caption = 'Promet'
  ClientHeight = 483
  ClientWidth = 996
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
    Top = 464
    Width = 996
    Height = 19
    Panels = <>
    ExplicitTop = 463
    ExplicitWidth = 992
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 427
    Width = 996
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitLeft = 1
    DesignSize = (
      996
      37)
    object btnCancel: TBitBtn
      Left = 916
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
      Left = 90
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
      Left = 9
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
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 996
    Height = 133
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 992
    object Label4: TLabel
      Left = 35
      Top = 72
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 239
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 66
      Top = 42
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label9: TLabel
      Left = 9
      Top = 107
      Width = 94
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika pregleda:'
    end
    object EditDatumOd: TMaskEdit
      Left = 109
      Top = 69
      Width = 105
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
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 312
      Top = 69
      Width = 107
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
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 109
      Top = 39
      Width = 310
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'EditObrat'
    end
    object rgOblika: TRadioGroup
      Left = 109
      Top = 99
      Width = 310
      Height = 28
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'PO PAKETIH'
        'SAMO NO'#268'ITVE')
      TabOrder = 3
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 994
      Height = 32
      Align = alTop
      Caption = 'Promet po vrstah pla'#269'il'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 990
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 330
    Width = 996
    Height = 97
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 323
    ExplicitWidth = 992
    object Label2: TLabel
      Left = 163
      Top = 42
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupNoci: TEdit
      Left = 277
      Top = 38
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupPromH: TEdit
      Left = 344
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupCena_S: TEdit
      Left = 590
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object SkupSob: TEdit
      Left = 217
      Top = 38
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupCena_N: TEdit
      Left = 664
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupPopust: TEdit
      Left = 428
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupPromet: TEdit
      Left = 511
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
  end
  object grdPromet_tg: TwwDBGrid
    Left = 0
    Top = 133
    Width = 996
    Height = 197
    Selected.Strings = (
      'Vrsta_pl'#9'30'#9'Vrsta pla'#269'ila'#9'F'
      'ST_SOB'#9'10'#9#352't. sob'#9'F'
      'ST_NOCI'#9'10'#9#352't. no'#269'itev'#9'F'
      'ZNESEK'#9'14'#9'Storitve'#9'F'
      'POPUST'#9'14'#9'Popust'#9'F'
      'Promet'#9'14'#9'Promet'#9'F'
      'Cena_S'#9'10'#9'Cena / sobo'#9'F'
      'Cena_N'#9'10'#9'Cena / no'#269'itev'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPromet_tg
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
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
    OnCalcCellColors = grdPromet_tgCalcCellColors
    OnEnter = grdPromet_tgEnter
    ExplicitWidth = 992
    ExplicitHeight = 190
  end
  object dsPromet_tg: TwwDataSource
    DataSet = sqlPromet
    Left = 766
    Top = 54
  end
  object sqlPromet: TFDQuery
    OnCalcFields = sqlPrometCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PLACILO.VRSTA_PLACILA,'
      
        '       sum(ST_SOB) as ST_SOB, sum(KOLICINA) as ST_NOCI, sum(ZNES' +
        'EK) as ZNESEK, sum(POPUST) as POPUST'
      'from ('
      
        'select   OBRAT_ID, PROSTOR_ID, KATEGORIJA, DRZAVA_ID, TIP_GOST_I' +
        'D,'
      
        '         TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID, PARTNER_ID, DNZ_' +
        'DZ,'
      
        '         NVL (TIP_PLACILO_ID, DECODE (DNZ_DZ, 0, 1, 3)) as TIP_P' +
        'LACILO_ID,'
      
        '         RACUN_ID, RACUN_ZAP, NOSILEC_ID, DATUM, STR_MESTO_ID, V' +
        'RSTA_STORITVE,'
      '         STORITEV_ID, CENIK_AI, TARIFA_ID, DAVEK_PROC,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, KOLICINA,'
      '                 KOLICINA * (PLACILO / PLACILO_ALL)'
      '                ) as KOLICINA,'
      '         CENA_SIT, CENA_VLT, VALUTA_ID, BON_ID,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, ZNESEK,'
      '                 ZNESEK * (PLACILO / PLACILO_ALL)'
      '                ) as ZNESEK,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, POPUST,'
      '                 POPUST * (PLACILO / PLACILO_ALL)'
      '                ) as POPUST,'
      
        '         NVL (VALUTA_PLAC, 978) as VALUTA_PLAC, NVL (TECAJ, 1) a' +
        's TECAJ,'
      #9#9' DECODE(VRSTA_STORITVE,'
      #9#9'        3, ST_SOB * DECODE (NVL(ST_NOCI, 0), 0, 1,'
      #9#9#9#9'                    DECODE (NVL (PLACILO_ALL, 0),'
      '                                            0, KOLICINA,'
      
        '                                            KOLICINA * (PLACILO ' +
        '/ PLACILO_ALL)'
      '                                           ) / ST_NOCI)'
      #9#9#9#9', 0 ) as ST_SOB'
      '    from ('
      #9'      select RACUNI.OBRAT_ID, RACUNI.PROSTOR_ID,'
      '                 DECODE (TIP_PROSTOR.KATEGORIJA_ID,'
      '                         null, 0,'
      '                         TIP_PROSTOR.KATEGORIJA_ID'
      '                        ) as KATEGORIJA,'
      
        '                 NVL (GOST.DRZAVA_ID, 1) as DRZAVA_ID, PRIJAVA.T' +
        'IP_GOST_ID,'
      '                 PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_PK_ID,'
      '                 NVL (RACUNI.SKUPINA_ID, 0) as SKUPINA_ID,'
      '                 NVL (RACUNI_PLACILA.PARTNER_ID,'
      '                      NVL (RACUNI.PARTNER_ID, 0)'
      '                     ) as PARTNER_ID,'
      '                 DECODE (RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '                         0, DECODE (NVL (RACUNI.DAVCNAST, '#39#39'), '#39 +
        #39', 0.0, 1.0),'
      '                         1.0'
      '                        ) as DNZ_DZ,'
      
        '                 RACUNI_PLACILA.TIP_PLACILO_ID, RACUN_STORITVE.R' +
        'ACUN_ID,'
      '                 RACUN_STORITVE.RACUN_ZAP, RACUNI.NOSILEC_ID,'
      
        '                 RACUNI.DATUM_RACUNA as DATUM, RACUN_STORITVE.ST' +
        'R_MESTO_ID,'
      
        '                 RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.S' +
        'TORITEV_ID,'
      
        '                 RACUN_STORITVE.CENIK_AI, RACUN_STORITVE.TARIFA_' +
        'ID,'
      
        '                 RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLIC' +
        'INA,'
      
        '                 RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VL' +
        'T,'
      
        '                 RACUN_STORITVE.VALUTA_ID, RACUN_STORITVE.BON_ID' +
        ','
      
        '                 (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_' +
        'SIT'
      '                 ) as ZNESEK,'
      '                 (RACUN_STORITVE.VREDNOST_POPUSTA) as POPUST,'
      '                 RACUNI_PLACILA.ZNESEK as PLACILO,'
      '                 RACUNI_PLACILA.VALUTA_ID as VALUTA_PLAC,'
      '                 DECODE (NVL (RACUNI_PLACILA.TECAJ, 0),'
      '                         0, RACUNI_PLACILA.DEVIZNI_ZNESEK'
      '                          / RACUNI_PLACILA.ZNESEK,'
      '                         RACUNI_PLACILA.TECAJ'
      '                        ) as TECAJ,'
      '                 PL.PLACILO_ALL as PLACILO_ALL,'
      #9#9#9#9' RSOB.ST_NOCI, RSOB.ST_SOB'
      '            from RACUNI,'
      '                 RACUN_STORITVE,'
      '                 GOST,'
      '                 PRIJAVA,'
      '                 PROSTOR,'
      '                 TIP_PROSTOR,'
      '                 RACUNI_PLACILA,'
      
        '                 (select   RACUNI_PLACILA.RACUN_ID, RACUNI_PLACI' +
        'LA.RACUN_ZAP,'
      '                           sum (NVL (RACUNI_PLACILA.ZNESEK, 0))'
      
        '                                                               a' +
        's PLACILO_ALL'
      '                      from RACUNI_PLACILA'
      
        '                  group by RACUNI_PLACILA.RACUN_ID, RACUNI_PLACI' +
        'LA.RACUN_ZAP) PL,'
      #9#9'   ('
      '                   select RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      
        '                   '#9'      (RACUNI.DATUM_DO-RACUNI.DATUM_OD) * A.' +
        'GOSTOV as ST_NOCI,'
      
        '                   '#9'      (RACUNI.DATUM_DO-RACUNI.DATUM_OD) * A.' +
        'SOB as ST_SOB'
      '                   from RACUNI,'
      '                   ('
      
        '                   select RACUN_ID, count(PRIJAVA_ID) GOSTOV, co' +
        'unt(distinct PROSTOR_ID) SOB from ('
      
        '                   select P.RACUN_ID, P.PRIJAVA_ID, nvl(PREMESTI' +
        'TEV.PROSTOR_ID,0) PROSTOR_ID'
      '                   from'
      '                   (select distinct RACUN_ID,PRIJAVA_ID'
      '                    from RACUNI'
      '                    union'
      
        '                    select RACUN_PRIJAVE.RACUN_ID,RACUN_PRIJAVE.' +
        'PRIJAVA_ID'
      '                    from RACUN_PRIJAVE'
      '                   ) P, PREMESTITEV'
      '                   where P.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+)'
      '                     and PREMESTITEV.VRSTA_STORITVE(+)=3'
      '                     and PREMESTITEV.STATUS(+)='#39'A'#39
      '                   ) group by RACUN_ID'
      '                   ) A'
      '                   where RACUNI.RACUN_ID = A.RACUN_ID'
      '                     and RACUNI.OBRAT_ID >= :Obrat'
      '                     and RACUNI.OBRAT_ID <= :Obrat'
      '                     and RACUNI.DATUM_RACUNA >= :OdDatum'
      '                     and RACUNI.DATUM_RACUNA <=:DoDatum'
      '                     and RACUNI.STATUS between 1 and 2'
      '                  ) RSOB'
      '           where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '             and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '             and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP(+)'
      '             and RACUNI.RACUN_ID = PL.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = PL.RACUN_ZAP(+)'
      '             and RACUNI.RACUN_ID = RSOB.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = RSOB.RACUN_ZAP(+)'
      '             and RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '             and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      
        '             and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROS' +
        'TORA(+)'
      
        '             and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTO' +
        'R_ID(+)'
      '             and RACUNI.OBRAT_ID = PROSTOR.OBRAT_ID(+)'
      '             and RACUNI.PROSTOR_ID = PROSTOR.PROSTOR_ID(+)'
      '             and RACUNI.OBRAT_ID >= :Obrat'
      '             and RACUNI.OBRAT_ID <= :Obrat'
      '             and RACUNI.DATUM_RACUNA >= :OdDatum'
      '             and RACUNI.DATUM_RACUNA <=:DoDatum'
      '             and RACUNI.STATUS between 1 and 2'
      '             and RACUN_STORITVE.VRSTA_STORITVE=3'
      '    ) RR'
      ') PP, PLACILO'
      'where PP.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      'group by PLACILO.VRSTA_PLACILA'
      'order by PLACILO.VRSTA_PLACILA'
      '')
    Left = 692
    Top = 44
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39680d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39692d
      end>
    object sqlPrometVrsta_pl: TStringField
      DisplayLabel = 'Vrsta pla'#269'ila'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Vrsta_pl'
      Calculated = True
    end
    object sqlPrometST_SOB: TFloatField
      DisplayLabel = #352't. sob'
      DisplayWidth = 10
      FieldName = 'ST_SOB'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlPrometST_NOCI: TFloatField
      DisplayLabel = #352't. no'#269'itev'
      DisplayWidth = 10
      FieldName = 'ST_NOCI'
      DisplayFormat = '##,###,##0'
    end
    object sqlPrometZNESEK: TFloatField
      DisplayLabel = 'Storitve'
      DisplayWidth = 14
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 14
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometPromet: TFloatField
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'Promet'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometCena_S: TFloatField
      DisplayLabel = 'Cena / sobo'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena_S'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometCena_N: TFloatField
      DisplayLabel = 'Cena / no'#269'itev'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena_N'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometVRSTA_PLACILA: TFloatField
      FieldName = 'VRSTA_PLACILA'
      Visible = False
    end
  end
  object sql_osn_biv: TFDQuery
    OnCalcFields = sqlPrometCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PLACILO.VRSTA_PLACILA,'
      
        '       sum(ST_SOB) as ST_SOB, sum(KOLICINA) as ST_NOCI, sum(ZNES' +
        'EK) as ZNESEK, sum(POPUST) as POPUST'
      'from ('
      
        'select   OBRAT_ID, PROSTOR_ID, KATEGORIJA, DRZAVA_ID, TIP_GOST_I' +
        'D,'
      
        '         TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID, PARTNER_ID, DNZ_' +
        'DZ,'
      
        '         NVL (TIP_PLACILO_ID, DECODE (DNZ_DZ, 0, 1, 3)) as TIP_P' +
        'LACILO_ID,'
      
        '         RACUN_ID, RACUN_ZAP, NOSILEC_ID, DATUM, STR_MESTO_ID, V' +
        'RSTA_STORITVE,'
      '         STORITEV_ID, CENIK_AI, TARIFA_ID, DAVEK_PROC,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, KOLICINA,'
      '                 KOLICINA * (PLACILO / PLACILO_ALL)'
      '                ) as KOLICINA,'
      '         CENA_SIT, CENA_VLT, VALUTA_ID, BON_ID,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, ZNESEK,'
      '                 ZNESEK * (PLACILO / PLACILO_ALL)'
      '                ) as ZNESEK,'
      '         DECODE (NVL (PLACILO_ALL, 0),'
      '                 0, POPUST,'
      '                 POPUST * (PLACILO / PLACILO_ALL)'
      '                ) as POPUST,'
      
        '         NVL (VALUTA_PLAC, 978) as VALUTA_PLAC, NVL (TECAJ, 1) a' +
        's TECAJ,'
      #9#9' DECODE(VRSTA_STORITVE,'
      #9#9'        3, ST_SOB * DECODE (NVL(ST_NOCI, 0), 0, 1,'
      #9#9#9#9'                    DECODE (NVL (PLACILO_ALL, 0),'
      '                                            0, KOLICINA,'
      
        '                                            KOLICINA * (PLACILO ' +
        '/ PLACILO_ALL)'
      '                                           ) / ST_NOCI)'
      #9#9#9#9', 0 ) as ST_SOB'
      '    from ('
      #9'      select RACUNI.OBRAT_ID, RACUNI.PROSTOR_ID,'
      '                 DECODE (TIP_PROSTOR.KATEGORIJA_ID,'
      '                         null, 0,'
      '                         TIP_PROSTOR.KATEGORIJA_ID'
      '                        ) as KATEGORIJA,'
      
        '                 NVL (GOST.DRZAVA_ID, 1) as DRZAVA_ID, PRIJAVA.T' +
        'IP_GOST_ID,'
      '                 PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_PK_ID,'
      '                 NVL (RACUNI.SKUPINA_ID, 0) as SKUPINA_ID,'
      '                 NVL (RACUNI_PLACILA.PARTNER_ID,'
      '                      NVL (RACUNI.PARTNER_ID, 0)'
      '                     ) as PARTNER_ID,'
      '                 DECODE (RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '                         0, DECODE (NVL (RACUNI.DAVCNAST, '#39#39'), '#39 +
        #39', 0.0, 1.0),'
      '                         1.0'
      '                        ) as DNZ_DZ,'
      
        '                 RACUNI_PLACILA.TIP_PLACILO_ID, RACUN_STORITVE.R' +
        'ACUN_ID,'
      '                 RACUN_STORITVE.RACUN_ZAP, RACUNI.NOSILEC_ID,'
      
        '                 RACUNI.DATUM_RACUNA as DATUM, RACUN_STORITVE.ST' +
        'R_MESTO_ID,'
      
        '                 RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.S' +
        'TORITEV_ID,'
      
        '                 RACUN_STORITVE.CENIK_AI, RACUN_STORITVE.TARIFA_' +
        'ID,'
      
        '                 RACUN_STORITVE.DAVEK_PROC, RACUN_STORITVE.KOLIC' +
        'INA,'
      
        '                 RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VL' +
        'T,'
      
        '                 RACUN_STORITVE.VALUTA_ID, RACUN_STORITVE.BON_ID' +
        ','
      
        '                 (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_' +
        'SIT'
      '                 ) as ZNESEK,'
      '                 (RACUN_STORITVE.VREDNOST_POPUSTA) as POPUST,'
      '                 RACUNI_PLACILA.ZNESEK as PLACILO,'
      '                 RACUNI_PLACILA.VALUTA_ID as VALUTA_PLAC,'
      '                 DECODE (NVL (RACUNI_PLACILA.TECAJ, 0),'
      '                         0, RACUNI_PLACILA.DEVIZNI_ZNESEK'
      '                          / RACUNI_PLACILA.ZNESEK,'
      '                         RACUNI_PLACILA.TECAJ'
      '                        ) as TECAJ,'
      '                 PL.PLACILO_ALL as PLACILO_ALL,'
      #9#9#9#9' RSOB.ST_NOCI, RSOB.ST_SOB'
      '            from RACUNI,'
      '                 RACUN_STORITVE,'
      '                 GOST,'
      '                 PRIJAVA,'
      '                 PROSTOR,'
      '                 TIP_PROSTOR,'
      '                 RACUNI_PLACILA,'
      
        '                 (select   RACUNI_PLACILA.RACUN_ID, RACUNI_PLACI' +
        'LA.RACUN_ZAP,'
      '                           sum (NVL (RACUNI_PLACILA.ZNESEK, 0))'
      
        '                                                               a' +
        's PLACILO_ALL'
      '                      from RACUNI_PLACILA'
      
        '                  group by RACUNI_PLACILA.RACUN_ID, RACUNI_PLACI' +
        'LA.RACUN_ZAP) PL,'
      #9#9'   ('
      '                   select RACUNI.RACUN_ID, RACUNI.RACUN_ZAP,'
      
        '                   '#9'      (RACUNI.DATUM_DO-RACUNI.DATUM_OD) * A.' +
        'GOSTOV as ST_NOCI,'
      
        '                   '#9'      (RACUNI.DATUM_DO-RACUNI.DATUM_OD) * A.' +
        'SOB as ST_SOB'
      '                   from RACUNI,'
      '                   ('
      
        '                   select RACUN_ID, count(PRIJAVA_ID) GOSTOV, co' +
        'unt(distinct PROSTOR_ID) SOB from ('
      
        '                   select P.RACUN_ID, P.PRIJAVA_ID, nvl(PREMESTI' +
        'TEV.PROSTOR_ID,0) PROSTOR_ID'
      '                   from'
      '                   (select distinct RACUN_ID,PRIJAVA_ID'
      '                    from RACUNI'
      '                    union'
      
        '                    select RACUN_PRIJAVE.RACUN_ID,RACUN_PRIJAVE.' +
        'PRIJAVA_ID'
      '                    from RACUN_PRIJAVE'
      '                   ) P, PREMESTITEV'
      '                   where P.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+)'
      '                     and PREMESTITEV.VRSTA_STORITVE(+)=3'
      '                     and PREMESTITEV.STATUS(+)='#39'A'#39
      '                   ) group by RACUN_ID'
      '                   ) A'
      '                   where RACUNI.RACUN_ID = A.RACUN_ID'
      '                     and RACUNI.OBRAT_ID >= :Obrat'
      '                     and RACUNI.OBRAT_ID <= :Obrat'
      '                     and RACUNI.DATUM_RACUNA >= :OdDatum'
      '                     and RACUNI.DATUM_RACUNA <=:DoDatum'
      '                     and RACUNI.STATUS between 1 and 2'
      '                  ) RSOB'
      '           where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '             and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '             and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP(+)'
      '             and RACUNI.RACUN_ID = PL.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = PL.RACUN_ZAP(+)'
      '             and RACUNI.RACUN_ID = RSOB.RACUN_ID(+)'
      '             and RACUNI.RACUN_ZAP = RSOB.RACUN_ZAP(+)'
      '             and RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '             and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      
        '             and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROS' +
        'TORA(+)'
      
        '             and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTO' +
        'R_ID(+)'
      '             and RACUNI.OBRAT_ID = PROSTOR.OBRAT_ID(+)'
      '             and RACUNI.PROSTOR_ID = PROSTOR.PROSTOR_ID(+)'
      '             and RACUNI.OBRAT_ID >= :Obrat'
      '             and RACUNI.OBRAT_ID <= :Obrat'
      '             and RACUNI.DATUM_RACUNA >= :OdDatum'
      '             and RACUNI.DATUM_RACUNA <=:DoDatum'
      '             and RACUNI.STATUS between 1 and 2'
      '             and RACUN_STORITVE.VRSTA_STORITVE=3'
      '    ) RR'
      ') PP, PLACILO'
      'where PP.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      'group by PLACILO.VRSTA_PLACILA'
      'order by PLACILO.VRSTA_PLACILA'
      '')
    Left = 850
    Top = 60
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39680d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39692d
      end>
  end
  object sql_osn_noc: TFDQuery
    OnCalcFields = sqlPrometCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PLACILO.VRSTA_PLACILA,'
      
        '       sum(ST_SOB) as ST_SOB, sum(KOLICINA) as ST_NOCI, sum(ZNES' +
        'EK) as ZNESEK, sum(POPUST) as POPUST'
      'from PLACANE_STOR, PLACILO'
      'where PLACANE_STOR.GOT_NEGOT = PLACILO.TIP_PLACILO_ID(+)'
      '  and PLACANE_STOR.VRSTA_STORITVE = 1  '
      '  and PLACANE_STOR.OBRAT_ID >= :Obrat'
      '  and PLACANE_STOR.OBRAT_ID <= :Obrat'
      '  and PLACANE_STOR.DATUM >= :OdDatum'
      '  and PLACANE_STOR.DATUM <=:DoDatum'
      'group by PLACILO.VRSTA_PLACILA'
      '')
    Left = 936
    Top = 62
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39680d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 39692d
      end>
  end
end
