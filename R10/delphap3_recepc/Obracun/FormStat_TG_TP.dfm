object frmStat_TG_TP: TfrmStat_TG_TP
  Left = 104
  Top = 85
  Caption = 'Statistika Tipi Gostov - Tipi Programov'
  ClientHeight = 433
  ClientWidth = 987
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
    Top = 414
    Width = 987
    Height = 19
    Panels = <>
    ExplicitTop = 413
    ExplicitWidth = 983
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 377
    Width = 987
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 371
    DesignSize = (
      987
      37)
    object btnCancel: TBitBtn
      Left = 904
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
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 987
    Height = 137
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 7
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 223
      Top = 73
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 40
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label7: TLabel
      Left = 32
      Top = 105
      Width = 42
      Height = 16
      Caption = 'Prika'#382'i:'
    end
    object EditDatumOd: TMaskEdit
      Left = 81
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 296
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 81
      Top = 39
      Width = 295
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
    object cbVsiObrati: TCheckBox
      Left = 382
      Top = 42
      Width = 83
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel1: TPanel
      Left = 81
      Top = 99
      Width = 560
      Height = 31
      BevelOuter = bvLowered
      TabOrder = 4
      object cb_TG: TCheckBox
        Left = 156
        Top = 6
        Width = 73
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip gosta'
        Checked = True
        State = cbChecked
        TabOrder = 0
      end
      object cb_TP: TCheckBox
        Left = 241
        Top = 6
        Width = 100
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip programa'
        Checked = True
        State = cbChecked
        TabOrder = 1
      end
      object cb_Drz: TCheckBox
        Left = 489
        Top = 6
        Width = 60
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Dr'#382'ava'
        Checked = True
        State = cbChecked
        TabOrder = 2
      end
      object cb_PK: TCheckBox
        Left = 370
        Top = 6
        Width = 103
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Prodajni kanal'
        Checked = True
        State = cbChecked
        TabOrder = 3
      end
      object cb_Obrat: TCheckBox
        Left = 8
        Top = 6
        Width = 53
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Obrat'
        Checked = True
        State = cbChecked
        TabOrder = 4
      end
      object cbMeseci: TCheckBox
        Left = 81
        Top = 6
        Width = 60
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Mesec'
        TabOrder = 5
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 985
      Height = 32
      Align = alTop
      Caption = 'Statistika Tipi Gostov - Tipi Programov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 981
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 298
    Width = 987
    Height = 79
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 291
    ExplicitWidth = 983
    object Label2: TLabel
      Left = 333
      Top = 34
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupPromet: TEdit
      Left = 879
      Top = 30
      Width = 90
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
    end
    object SkupProm_Z: TEdit
      Left = 688
      Top = 30
      Width = 90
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
    end
    object SkupProm_T: TEdit
      Left = 783
      Top = 30
      Width = 90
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
    end
    object SkupNoc: TEdit
      Left = 442
      Top = 30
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
      TabOrder = 5
    end
    object SkupProm_H: TEdit
      Left = 496
      Top = 30
      Width = 90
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
    end
    object SkupProm_D: TEdit
      Left = 592
      Top = 30
      Width = 90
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
    end
    object SkupPrij: TEdit
      Left = 387
      Top = 30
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
      TabOrder = 6
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 137
    Width = 987
    Height = 161
    Selected.Strings = (
      'STRMESTO'#9'20'#9'Obrat'
      'TIPGOSTA'#9'30'#9'Tip gosta'
      'TIPPROGRAMA'#9'30'#9'Tip programa'
      'PRODKANAL'#9'30'#9'Prodajni kanal'
      'DRZAVA'#9'8'#9'Dr'#382'ava'
      'PRIJAVE'#9'8'#9'Prijave'
      'NOCITVE'#9'8'#9'No'#269'itve'
      'PROMET_H'#9'14'#9'Promet hotel.'
      'PROMET_D'#9'14'#9'Promet dodat.'
      'PROMET_Z'#9'14'#9'Promet zdrav.'
      'PROMET_T'#9'14'#9'Dajatve'
      'PROMET'#9'14'#9'Skupni promet')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmObracun.dsStatTG_TP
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
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    ExplicitTop = 161
    ExplicitWidth = 983
    ExplicitHeight = 130
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve,'
      '       SUM(SINT_GOSTI.PROMET_H) as Promet_H,'
      '       SUM(SINT_GOSTI.PROMET_D) as Promet_D,'
      '       SUM(SINT_GOSTI.PROMET_Z) as Promet_Z,'
      '       SUM(SINT_GOSTI.PROMET_T) as Promet_T,'
      
        '       SUM(SINT_GOSTI.PROMET_H+SINT_GOSTI.PROMET_D+SINT_GOSTI.PR' +
        'OMET_Z+SINT_GOSTI.PROMET_T ) as Promet'
      
        'FROM SINT_GOSTI, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL' +
        ', DRZAVA'
      'WHERE SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SINT_GOSTI.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '      SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum'
      '')
    Left = 748
    Top = 50
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaSinS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       SUM(NVL(SG.PRIJAVE,0)) as PRIJAVE,'
      '       SUM(SS.NOCITVE) as Nocitve,'
      '       SUM(SS.PROMET_H) as Promet_H,'
      '       SUM(SS.PROMET_D) as Promet_D,'
      '       SUM(SS.PROMET_Z) as Promet_Z,'
      '       SUM(SS.PROMET_T) as Promet_T,'
      '       SUM(SS.PROMET) as Promet'
      
        'FROM (select OBRAT_ID, DATUM, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_P' +
        'K_ID, DRZAVA_ID,'
      '    '#9'     SUM(DECODE(VRSTA_STORITVE,1,KOLICINA,0)) as Nocitve,'
      '             SUM(DECODE(TIP,'#39'H'#39',ZNESEK,0)) as Promet_H,'
      '             SUM(DECODE(TIP,'#39'D'#39',ZNESEK,0)) as Promet_D,'
      '             SUM(DECODE(TIP,'#39'Z'#39',ZNESEK,0)) as Promet_Z,'
      '             SUM(DECODE(TIP,'#39'T'#39',ZNESEK,0)) as Promet_T,'
      '             SUM(ZNESEK) as Promet'
      '      from ('
      
        #9'   select SINT_STORITVE.OBRAT_ID, SINT_STORITVE.DATUM, SINT_STO' +
        'RITVE.VRSTA_STORITVE, SINT_STORITVE.STORITEV_ID,'
      '                  SINT_STORITVE.KOLICINA, SINT_STORITVE.ZNESEK,'
      
        '                  SINT_STORITVE.TIP_GOST_ID, SINT_STORITVE.TIP_P' +
        'ROGRAM_ID, SINT_STORITVE.TIP_PK_ID, SINT_STORITVE.DRZAVA_ID,'
      
        '                  decode(T.TIP,null,decode(SINT_STORITVE.VRSTA_S' +
        'TORITVE,6,'#39'Z'#39',7,'#39'Z'#39','#39'D'#39'),T.TIP) as TIP'
      '           FROM SINT_STORITVE,'
      
        '               (select min(TIP) as TIP, VRSTA_STORITVE, STORITEV' +
        '_ID from ('
      
        '                       select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITV' +
        'E, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STOR' +
        'ITEV.KRITERIJ_ID_1 in'
      
        '                                  (select distinct STORITEV.KRIT' +
        'ERIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=1)'
      '                       union all'
      
        '                       select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITV' +
        'E, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STOR' +
        'ITEV.KRITERIJ_ID_1 in'
      
        '                                  (select distinct STORITEV.KRIT' +
        'ERIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=2)'
      '                       union all'
      
        '                       select '#39'T'#39' as TIP, STORITEV.VRSTA_STORITV' +
        'E, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STOR' +
        'ITEV.KRITERIJ_ID_1 in'
      
        '                                 (select distinct STORITEV.KRITE' +
        'RIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=4) )'
      '                group by VRSTA_STORITVE, STORITEV_ID'
      '                ) T'
      '           where'
      
        '             SINT_STORITVE.VRSTA_STORITVE = T.VRSTA_STORITVE(+) ' +
        'AND'
      '             SINT_STORITVE.STORITEV_ID = T.STORITEV_ID(+) AND'
      '             SINT_STORITVE.OBRAT_ID>=:OdObrat AND'
      '             SINT_STORITVE.OBRAT_ID<=:DoObrat AND'
      '             SINT_STORITVE.DATUM>=:OdDatum AND'
      '             SINT_STORITVE.DATUM<=:DoDatum'
      #9'   ) S'
      
        '      group by OBRAT_ID, DATUM, TIP_GOST_ID, TIP_PROGRAM_ID, TIP' +
        '_PK_ID, DRZAVA_ID'
      '     ) SS,'
      
        '     (select OBRAT_ID, DATUM, TIP_GOST_ID, PROGRAM_ID as TIP_PRO' +
        'GRAM_ID, TIP_PK_ID, DRZAVA_ID,'
      '             SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave'
      '      FROM SINT_GOSTI'
      '      WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '            SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '            SINT_GOSTI.DATUM>=:OdDatum AND'
      '            SINT_GOSTI.DATUM<=:DoDatum'
      
        '      group by OBRAT_ID, DATUM, TIP_GOST_ID, PROGRAM_ID, TIP_PK_' +
        'ID, DRZAVA_ID'
      '     ) SG,'
      '     STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA'
      'WHERE SS.OBRAT_ID = SG.OBRAT_ID(+) AND'
      '      SS.DATUM = SG.DATUM(+) AND'
      '      SS.TIP_GOST_ID = SG.TIP_GOST_ID(+) AND'
      '      SS.TIP_PROGRAM_ID = SG.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = SG.TIP_PK_ID(+) AND'
      '      SS.DRZAVA_ID = SG.DRZAVA_ID(+) AND'
      '      SS.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      SS.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SS.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SS.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '')
    Left = 834
    Top = 48
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end>
  end
  object sqlOnsSinS_Olimje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       SUM(NVL(SG.PRIJAVE,0)) as PRIJAVE,'
      '       SUM(SS.NOCITVE) as Nocitve,'
      '       SUM(SS.PROMET_H) as Promet_H,'
      '       SUM(SS.PROMET_D) as Promet_D,'
      '       SUM(SS.PROMET_Z) as Promet_Z,'
      '       SUM(SS.PROMET_T) as Promet_T,'
      '       SUM(SS.PROMET) as Promet'
      
        'FROM (select OBRAT_ID, DATUM, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_P' +
        'K_ID, DRZAVA_ID,'
      '    '#9'     SUM(DECODE(VRSTA_STORITVE,1,KOLICINA,0)) as Nocitve,'
      '             SUM(DECODE(TIP,'#39'H'#39',ZNESEK,0)) as Promet_H,'
      '             SUM(DECODE(TIP,'#39'D'#39',ZNESEK,0)) as Promet_D,'
      '             SUM(DECODE(TIP,'#39'Z'#39',ZNESEK,0)) as Promet_Z,'
      '             SUM(DECODE(TIP,'#39'T'#39',ZNESEK,0)) as Promet_T,'
      '             SUM(ZNESEK) as Promet'
      
        '      from (select SINT_STORITVE.OBRAT_ID, SINT_STORITVE.DATUM, ' +
        'SINT_STORITVE.VRSTA_STORITVE, SINT_STORITVE.STORITEV_ID,'
      '                   SINT_STORITVE.KOLICINA, SINT_STORITVE.ZNESEK,'
      
        '                   SINT_STORITVE.TIP_GOST_ID, SINT_STORITVE.TIP_' +
        'PROGRAM_ID, SINT_STORITVE.TIP_PK_ID, SINT_STORITVE.DRZAVA_ID,'
      
        '    '#9'           decode(T.TIP,null,decode(SINT_STORITVE.VRSTA_STO' +
        'RITVE,6,'#39'Z'#39',7,'#39'Z'#39','#39'D'#39'),T.TIP) as TIP'
      '            FROM SINT_STORITVE,'
      
        '                 (select min(TIP) as TIP, VRSTA_STORITVE, STORIT' +
        'EV_ID from ('
      
        '                         select '#39'H'#39' as TIP, STORITEV.VRSTA_STORI' +
        'TVE, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where ST' +
        'ORITEV.KRITERIJ_ID_1 in'
      
        '                                    (select distinct STORITEV.KR' +
        'ITERIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=1)'
      '                         union all'
      
        '                         select '#39'H'#39' as TIP, STORITEV.VRSTA_STORI' +
        'TVE, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where ST' +
        'ORITEV.KRITERIJ_ID_1 in'
      
        '                                    (select distinct STORITEV.KR' +
        'ITERIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=2)'
      '                         union all'
      
        '                         select '#39'H'#39' as TIP, STORITEV.VRSTA_STORI' +
        'TVE, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where ST' +
        'ORITEV.KRITERIJ_ID_1 in'
      '                                    (45,46,52)'
      '                         union all'
      
        '                         select '#39'T'#39' as TIP, STORITEV.VRSTA_STORI' +
        'TVE, STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where ST' +
        'ORITEV.KRITERIJ_ID_1 in'
      
        '                                   (select distinct STORITEV.KRI' +
        'TERIJ_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=4) )'
      '                  group by VRSTA_STORITVE, STORITEV_ID'
      '                       ) T'
      
        '            where SINT_STORITVE.VRSTA_STORITVE = T.VRSTA_STORITV' +
        'E(+) AND'
      
        '                  SINT_STORITVE.STORITEV_ID = T.STORITEV_ID(+) A' +
        'ND'
      '                  SINT_STORITVE.OBRAT_ID>=:OdObrat AND'
      '                  SINT_STORITVE.OBRAT_ID<=:DoObrat AND'
      '                  SINT_STORITVE.DATUM>=:OdDatum AND'
      '                  SINT_STORITVE.DATUM<=:DoDatum'
      #9'   ) S'
      
        '      group by OBRAT_ID, DATUM, TIP_GOST_ID, TIP_PROGRAM_ID, TIP' +
        '_PK_ID, DRZAVA_ID'
      '     ) SS,'
      
        '     (select OBRAT_ID, DATUM, TIP_GOST_ID, PROGRAM_ID as TIP_PRO' +
        'GRAM_ID, TIP_PK_ID, DRZAVA_ID,'
      '             SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave'
      '      FROM SINT_GOSTI'
      '      WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '            SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '            SINT_GOSTI.DATUM>=:OdDatum AND'
      '            SINT_GOSTI.DATUM<=:DoDatum'
      
        '      group by OBRAT_ID, DATUM, TIP_GOST_ID, PROGRAM_ID, TIP_PK_' +
        'ID, DRZAVA_ID'
      '     ) SG,'
      '     STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA'
      'WHERE SS.OBRAT_ID = SG.OBRAT_ID(+) AND'
      '      SS.DATUM = SG.DATUM(+) AND'
      '      SS.TIP_GOST_ID = SG.TIP_GOST_ID(+) AND'
      '      SS.TIP_PROGRAM_ID = SG.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = SG.TIP_PK_ID(+) AND'
      '      SS.DRZAVA_ID = SG.DRZAVA_ID(+) AND'
      '      SS.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SS.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SS.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SS.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '')
    Left = 928
    Top = 46
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end>
  end
end
