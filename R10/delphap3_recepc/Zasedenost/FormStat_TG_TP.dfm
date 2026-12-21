object frmStat_TG_TP: TfrmStat_TG_TP
  Left = 245
  Top = 269
  Width = 995
  Height = 460
  Caption = 'frmStat_TG_TP'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel
    Left = 24
    Top = 112
    Width = 60
    Height = 13
    Caption = 'Od kreditorja'
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 414
    Width = 987
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 371
    Width = 987
    Height = 43
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      TabOrder = 1
      OnClick = btnTiskajClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 218
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 987
    Height = 127
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 8
      Width = 279
      Height = 13
      Caption = 'STATISTIKA  TIPI GOSTOV - TIPI PROGRAMOV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 17
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 204
      Top = 66
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 43
      Top = 40
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label7: TLabel
      Left = 40
      Top = 94
      Width = 31
      Height = 13
      Caption = 'Prika~i'
    end
    object EditDatumOd: TMaskEdit
      Left = 76
      Top = 62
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 260
      Top = 62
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 76
      Top = 36
      Width = 185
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
    object cbVsiObrati: TCheckBox
      Left = 276
      Top = 38
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel1: TPanel
      Left = 76
      Top = 86
      Width = 424
      Height = 31
      BevelOuter = bvLowered
      TabOrder = 4
      object cb_TG: TCheckBox
        Left = 68
        Top = 6
        Width = 65
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip gosta'
        State = cbChecked
        TabOrder = 0
      end
      object cb_TP: TCheckBox
        Left = 144
        Top = 6
        Width = 85
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip programa'
        State = cbChecked
        TabOrder = 1
      end
      object cb_Drz: TCheckBox
        Left = 344
        Top = 6
        Width = 65
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Dr~ava'
        State = cbChecked
        TabOrder = 2
      end
      object cb_PK: TCheckBox
        Left = 246
        Top = 6
        Width = 85
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Prodajni kanal'
        State = cbChecked
        TabOrder = 3
      end
      object cb_Obrat: TCheckBox
        Left = 8
        Top = 6
        Width = 46
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Obrat'
        State = cbChecked
        TabOrder = 4
      end
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 292
    Width = 987
    Height = 79
    Align = alBottom
    TabOrder = 2
    object Label2: TLabel
      Left = 322
      Top = 34
      Width = 53
      Height = 13
      Caption = 'SKUPAJ ---'
    end
    object SkupPromet: TEdit
      Left = 879
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupProm_Z: TEdit
      Left = 688
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object SkupProm_T: TEdit
      Left = 783
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupNoc: TEdit
      Left = 442
      Top = 30
      Width = 50
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupProm_H: TEdit
      Left = 496
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupProm_D: TEdit
      Left = 592
      Top = 30
      Width = 90
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupPrij: TEdit
      Left = 387
      Top = 30
      Width = 50
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 127
    Width = 987
    Height = 165
    Selected.Strings = (
      'STRMESTO'#9'20'#9'Obrat'
      'TIPGOSTA'#9'30'#9'Tip gosta'
      'TIPPROGRAMA'#9'30'#9'Tip programa'
      'PRODKANAL'#9'30'#9'Prodajni kanal'
      'DRZAVA'#9'8'#9'Dr~ava'
      'PRIJAVE'#9'8'#9'Prijave'
      'NOCITVE'#9'8'#9'Noitve'
      'PROMET_H'#9'14'#9'Promet hotel.'
      'PROMET_D'#9'14'#9'Promet dodat.'
      'PROMET_Z'#9'14'#9'Promet zdrav.'
      'PROMET_T'#9'14'#9'Dajatve'
      'PROMET'#9'14'#9'Skupni promet')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = DmZased.dsStatTG_TP
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    IndicatorColor = icBlack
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
    Params.Data = {
      01000400074F644F627261740000000007446F4F6272617400000000074F6444
      6174756D0000000007446F446174756D00000000}
    ValidateWithMask = True
    Left = 412
    Top = 40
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
      'FROM ('
      
        '      select OBRAT_ID, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, D' +
        'RZAVA_ID,'
      '    '#9'     SUM(DECODE(VRSTA_STORITVE,1,KOLICINA,0)) as Nocitve,'
      '             SUM(DECODE(TIP,'#39'H'#39',ZNESEK,0)) as Promet_H,'
      '             SUM(DECODE(TIP,'#39'D'#39',ZNESEK,0)) as Promet_D,'
      '             SUM(DECODE(TIP,'#39'Z'#39',ZNESEK,0)) as Promet_Z,'
      '             SUM(DECODE(TIP,'#39'T'#39',ZNESEK,0)) as Promet_T,'
      '             SUM(ZNESEK) as Promet'
      '      from ('
      
        #9'   select SINT_STORITVE.OBRAT_ID, SINT_STORITVE.VRSTA_STORITVE,' +
        ' SINT_STORITVE.STORITEV_ID,'
      '              SINT_STORITVE.KOLICINA, SINT_STORITVE.ZNESEK,'
      
        '              SINT_STORITVE.TIP_GOST_ID, SINT_STORITVE.TIP_PROGR' +
        'AM_ID, SINT_STORITVE.TIP_PK_ID, SINT_STORITVE.DRZAVA_ID,'
      
        '       '#9'      decode(T.TIP,null,decode(SINT_STORITVE.VRSTA_STORI' +
        'TVE,6,'#39'Z'#39',7,'#39'Z'#39','#39'D'#39'),T.TIP) as TIP'
      '       FROM SINT_STORITVE,'
      
        '            (select min(TIP) as TIP, VRSTA_STORITVE, STORITEV_ID' +
        ' from ('
      
        '                    select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                               (select distinct STORITEV.KRITERI' +
        'J_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=1)'
      '                    union all'
      
        '                    select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                               (select distinct STORITEV.KRITERI' +
        'J_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=2)'
      '                    union all'
      
        '                    select '#39'T'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                              (select distinct STORITEV.KRITERIJ' +
        '_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=4) )'
      '             group by VRSTA_STORITVE, STORITEV_ID'
      '         '#9'  ) T'
      
        '       where SINT_STORITVE.VRSTA_STORITVE = T.VRSTA_STORITVE(+) ' +
        'AND'
      '             SINT_STORITVE.STORITEV_ID = T.STORITEV_ID(+) AND'
      '             SINT_STORITVE.OBRAT_ID>=:OdObrat AND'
      '             SINT_STORITVE.OBRAT_ID<=:DoObrat AND'
      '             SINT_STORITVE.DATUM>=:OdDatum AND'
      '             SINT_STORITVE.DATUM<=:DoDatum'
      #9'   ) S'
      
        #9'  group by OBRAT_ID, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, DR' +
        'ZAVA_ID   '
      #9' ) SS,'
      #9' ('
      
        '      select OBRAT_ID, TIP_GOST_ID, PROGRAM_ID as TIP_PROGRAM_ID' +
        ', TIP_PK_ID, DRZAVA_ID,'
      '             SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave'
      '      FROM SINT_GOSTI'
      '      WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '            SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '            SINT_GOSTI.DATUM>=:OdDatum AND'
      '            SINT_GOSTI.DATUM<=:DoDatum'
      
        '      group by OBRAT_ID, TIP_GOST_ID, PROGRAM_ID, TIP_PK_ID, DRZ' +
        'AVA_ID'
      #9' ) SG,'
      '     STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA'
      'WHERE SS.OBRAT_ID = SG.OBRAT_ID(+) AND'
      '      SS.TIP_GOST_ID = SG.TIP_GOST_ID(+) AND '
      #9'  SS.TIP_PROGRAM_ID = SG.TIP_PROGRAM_ID(+) AND'
      #9'  SS.TIP_PK_ID = SG.TIP_PK_ID(+) AND '
      #9'  SS.DRZAVA_ID = SG.DRZAVA_ID(+) AND'
      '      SS.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SS.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SS.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SS.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '')
    Params.Data = {
      01000800074F644F627261740000000007446F4F6272617400000000074F6444
      6174756D0000000007446F446174756D00000000074F644F6272617400000000
      07446F4F6272617400000000074F64446174756D0000000007446F446174756D
      00000000}
    ValidateWithMask = True
    Left = 498
    Top = 40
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
      'FROM ('
      
        '      select OBRAT_ID, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, D' +
        'RZAVA_ID,'
      '    '#9'     SUM(DECODE(VRSTA_STORITVE,1,KOLICINA,0)) as Nocitve,'
      '             SUM(DECODE(TIP,'#39'H'#39',ZNESEK,0)) as Promet_H,'
      '             SUM(DECODE(TIP,'#39'D'#39',ZNESEK,0)) as Promet_D,'
      '             SUM(DECODE(TIP,'#39'Z'#39',ZNESEK,0)) as Promet_Z,'
      '             SUM(DECODE(TIP,'#39'T'#39',ZNESEK,0)) as Promet_T,'
      '             SUM(ZNESEK) as Promet'
      '      from ('
      
        #9'   select SINT_STORITVE.OBRAT_ID, SINT_STORITVE.VRSTA_STORITVE,' +
        ' SINT_STORITVE.STORITEV_ID,'
      '              SINT_STORITVE.KOLICINA, SINT_STORITVE.ZNESEK,'
      
        '              SINT_STORITVE.TIP_GOST_ID, SINT_STORITVE.TIP_PROGR' +
        'AM_ID, SINT_STORITVE.TIP_PK_ID, SINT_STORITVE.DRZAVA_ID,'
      
        '       '#9'      decode(T.TIP,null,decode(SINT_STORITVE.VRSTA_STORI' +
        'TVE,6,'#39'Z'#39',7,'#39'Z'#39','#39'D'#39'),T.TIP) as TIP'
      '       FROM SINT_STORITVE,'
      
        '            (select min(TIP) as TIP, VRSTA_STORITVE, STORITEV_ID' +
        ' from ('
      
        '                    select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                               (select distinct STORITEV.KRITERI' +
        'J_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=1)'
      '                    union all'
      
        '                    select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                               (select distinct STORITEV.KRITERI' +
        'J_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=2)'
      '                    union all'
      
        '                    select '#39'H'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      '                               (45,46,52)'
      '                    union all'
      
        '                    select '#39'T'#39' as TIP, STORITEV.VRSTA_STORITVE, ' +
        'STORITEV.STORITEV_ID, STORITEV.NAZIV from STORITEV where STORITE' +
        'V.KRITERIJ_ID_1 in'
      
        '                              (select distinct STORITEV.KRITERIJ' +
        '_ID_1 from STORITEV where STORITEV.VRSTA_STORITVE=4) )'
      '             group by VRSTA_STORITVE, STORITEV_ID'
      '         '#9'  ) T'
      
        '       where SINT_STORITVE.VRSTA_STORITVE = T.VRSTA_STORITVE(+) ' +
        'AND'
      '             SINT_STORITVE.STORITEV_ID = T.STORITEV_ID(+) AND'
      '             SINT_STORITVE.OBRAT_ID>=:OdObrat AND'
      '             SINT_STORITVE.OBRAT_ID<=:DoObrat AND'
      '             SINT_STORITVE.DATUM>=:OdDatum AND'
      '             SINT_STORITVE.DATUM<=:DoDatum'
      #9'   ) S'
      
        #9'  group by OBRAT_ID, TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, DR' +
        'ZAVA_ID   '
      #9' ) SS,'
      #9' ('
      
        '      select OBRAT_ID, TIP_GOST_ID, PROGRAM_ID as TIP_PROGRAM_ID' +
        ', TIP_PK_ID, DRZAVA_ID,'
      '             SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave'
      '      FROM SINT_GOSTI'
      '      WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '            SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '            SINT_GOSTI.DATUM>=:OdDatum AND'
      '            SINT_GOSTI.DATUM<=:DoDatum'
      
        '      group by OBRAT_ID, TIP_GOST_ID, PROGRAM_ID, TIP_PK_ID, DRZ' +
        'AVA_ID'
      #9' ) SG,'
      '     STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA'
      'WHERE SS.OBRAT_ID = SG.OBRAT_ID(+) AND'
      '      SS.TIP_GOST_ID = SG.TIP_GOST_ID(+) AND '
      #9'  SS.TIP_PROGRAM_ID = SG.TIP_PROGRAM_ID(+) AND'
      #9'  SS.TIP_PK_ID = SG.TIP_PK_ID(+) AND '
      #9'  SS.DRZAVA_ID = SG.DRZAVA_ID(+) AND'
      '      SS.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SS.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SS.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SS.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SS.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      '')
    Params.Data = {
      01000800074F644F627261740000000007446F4F6272617400000000074F6444
      6174756D0000000007446F446174756D00000000074F644F6272617400000000
      07446F4F6272617400000000074F64446174756D0000000007446F446174756D
      00000000}
    ValidateWithMask = True
    Left = 592
    Top = 38
  end
end
