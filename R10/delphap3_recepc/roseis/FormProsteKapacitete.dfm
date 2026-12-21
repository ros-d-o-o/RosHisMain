object frmProsteKapacitete: TfrmProsteKapacitete
  Left = 218
  Top = 74
  Width = 861
  Height = 517
  Caption = 'PROSTE KAPACITETE'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 438
    Width = 853
    Height = 33
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 524
      Top = 4
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
    object btnTiskaj: TBitBtn
      Left = 432
      Top = 4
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
    object BitBtn2: TBitBtn
      Left = 330
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn2Click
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
  object dpProsteKap: TDecisionPivot
    Left = 0
    Top = 65
    Width = 853
    Height = 33
    ButtonAutoSize = True
    DecisionSource = dsProsteKap
    GroupLayout = xtHorizontal
    Groups = [xtRows, xtColumns, xtSummaries]
    ButtonSpacing = 3
    ButtonWidth = 64
    ButtonHeight = 24
    GroupSpacing = 10
    BorderWidth = 3
    BorderStyle = bsNone
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object grdProsteKap: TDecisionGrid
    Left = 0
    Top = 98
    Width = 853
    Height = 340
    Options = [cgGridLines]
    DefaultColWidth = 120
    DefaultRowHeight = 20
    CaptionColor = clActiveCaption
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clCaptionText
    CaptionFont.Height = -11
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = []
    DataColor = clInfoBk
    DataSumColor = clSilver
    DataFont.Charset = DEFAULT_CHARSET
    DataFont.Color = clWindowText
    DataFont.Height = -11
    DataFont.Name = 'MS Sans Serif'
    DataFont.Style = [fsBold]
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = dsProsteKap
    Dimensions = <
      item
        FieldName = 'Datum'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Obrat'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Tip prostora'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Prosto'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Kapaciteta'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Zasedeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Potrjeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Rezerviranio'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Zasedeno+Potrjeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = '--Zased.+Pot.+Rez.'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end>
    Totals = True
    ShowCubeEditor = False
    Align = alClient
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 3
    OnDecisionDrawCell = grdProsteKapDecisionDrawCell
    OnEnter = grdProsteKapEnter
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 471
    Width = 853
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 853
    Height = 65
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 24
      Top = 16
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 24
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 168
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 12
      Width = 225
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
    object edDatumOd: TwwDBDateTimePicker
      Left = 80
      Top = 36
      Width = 80
      Height = 21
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
      Left = 225
      Top = 36
      Width = 80
      Height = 21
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
      Left = 322
      Top = 38
      Width = 111
      Height = 17
      Caption = 'Upoatevaj zakup'
      TabOrder = 3
    end
  end
  object dcProsteKap: TDecisionCube
    DataSet = sqlProsteKap
    DimensionMap = <
      item
        ActiveFlag = diActive
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'INVERTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 10
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'OBRAT_ID'
        BaseName = 'INVERTI.OBRAT_ID'
        Name = 'OBRAT_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = False
      end
      item
        ActiveFlag = diActive
        FieldType = ftString
        Fieldname = 'OBRAT'
        BaseName = 'STR_MESTO.NAZIV'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'TIP_PROSTOR_ID'
        BaseName = 'INVERTI.TIP_PROSTOR_ID'
        Name = 'TIP_PROSTOR_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 30
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIPPROSTOR'
        BaseName = 'TIP_PROSTOR.NAZIV'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 30
        Active = True
      end
      item
        ActiveFlag = diActive
        FieldType = ftFloat
        Fieldname = 'PROSTO'
        BaseName = 
          ' ( ( ( ( ( (SUM( KAPACITETA ) - SUM( REZERVIRANO ))  -  ( (SUM( ' +
          'REZERVIRANO_M ) + SUM( REZERVIRANO_Z ))  / SUM( KAPACITETA_L )) ' +
          ')  - SUM( POTRJENO ))  -  ( (SUM( POTRJENO_M ) + SUM( POTRJENO_Z' +
          ' ))  / SUM( KAPACITETA_L )) )  - SUM( ZASEDENO ))  -  ( (SUM( ZA' +
          'SEDENO_M ) + SUM( ZASEDENO_Z ))  / SUM( KAPACITETA_L )) ) '
        Name = 'Prosto'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'KAPACITETA'
        BaseName = 'INVERTI.KAPACITETA'
        Name = '--Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZASEDENO'
        BaseName = 
          ' (SUM( ZASEDENO ) +  ( (SUM( ZASEDENO_M ) + SUM( ZASEDENO_Z ))  ' +
          '/ SUM( KAPACITETA_L )) ) '
        Name = '--Zasedeno'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'POTRJENO'
        BaseName = 
          ' (SUM( POTRJENO ) +  ( (SUM( POTRJENO_M ) + SUM( POTRJENO_Z ))  ' +
          '/ SUM( KAPACITETA_L )) ) '
        Name = '--Potrjeno'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'REZERVIRANO'
        BaseName = 
          ' (SUM( REZERVIRANO ) +  ( (SUM( REZERVIRANO_M ) + SUM( REZERVIRA' +
          'NO_Z ))  / SUM( KAPACITETA_L )) ) '
        Name = '--Rezerviranio'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZASEDPOT'
        BaseName = 
          ' ( ( (SUM( ZASEDENO ) +  ( (SUM( ZASEDENO_M ) + SUM( ZASEDENO_Z ' +
          '))  / SUM( KAPACITETA_L )) )  + SUM( POTRJENO ))  +  ( (SUM( POT' +
          'RJENO_M ) + SUM( POTRJENO_Z ))  / SUM( KAPACITETA_L )) ) '
        Name = '--Zasedeno+Potrjeno'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZASREZPOT'
        BaseName = 
          ' ( ( ( ( (SUM( REZERVIRANO ) +  ( (SUM( REZERVIRANO_M ) + SUM( R' +
          'EZERVIRANO_Z ))  / SUM( KAPACITETA_L )) )  + SUM( ZASEDENO ))  +' +
          '  ( (SUM( ZASEDENO_M ) + SUM( ZASEDENO_Z ))  / SUM( KAPACITETA_L' +
          ' )) )  + SUM( POTRJENO ))  +  ( (SUM( POTRJENO_M ) + SUM( POTRJE' +
          'NO_Z ))  / SUM( KAPACITETA_L )) ) '
        Name = '--Zased.+Pot.+Rez.'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = False
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 562
    Top = 18
  end
  object dsProsteKap: TDecisionSource
    DecisionCube = dcProsteKap
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    OnLayoutChange = dsProsteKapLayoutChange
    Left = 640
    Top = 18
    DimensionCount = 3
    SummaryCount = 7
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      1
      0
      1
      0
      0
      2
      0
      1
      0
      0
      1
      -1
      2
      1
      0)
  end
  object sqlProsteKap: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as TipProstor,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      '         INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
      '')
    Params.Data = {
      01000200054461744F64000B0800000008F4FDCACC42000105446174446F000B
      08000000A62015CBCC420001}
    Left = 442
    Top = 16
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as TipProstor,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      '')
    Left = 502
    Top = 16
  end
  object sqlZakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '          select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(su' +
        'm(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ('
      '            select * from ('
      
        '            select OBRAT_ID, DATUM, PARTNER_ID, TIP_PROSTOR_ID, ' +
        'sum(KOLIKO_S) KOLIKO_S from ( '
      '            select * from ( '
      
        '            select ZAKUP.OBRAT_ID, DATUM.DATUM, ZAKUP.POGODBA_ID' +
        ',ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,  '
      
        '                   sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) ' +
        '- ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '
      '            from ZAKUP,DATUM '
      '            where DATUM.DATUM >= :DatOd AND '
      '                  DATUM.DATUM <= :DatDo AND '
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 AND '
      '                  ZAKUP.DATUM_DO > :DatOd AND '
      '                  ZAKUP.DATUM_OD <= :DatDo AND '
      '                  ZAKUP.OBRAT_ID >= :ObrOd AND '
      '                  ZAKUP.OBRAT_ID <= :ObrDo '
      
        '            group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PART' +
        'NER_ID,ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '
      '            ) where KOLIKO_S>0 '
      '            union all'
      
        '            SELECT R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,' +
        'R.TIP_PROSTORA,SUM(R.KOLIKO_S) KOLIKO_S '
      '            FROM ( '
      
        '            select OBRAT_ID, POGODBA_ID,PARTNER_ID, TIP_PROSTORA' +
        ',  '
      '                   DATUM_ZAC,DATUM_KON, '
      '                   -sum(KOLIKO_S) as KOLIKO_S '
      '            from ( '
      
        '            select REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.POGODBA' +
        '_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,  '
      
        '                   REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DAT' +
        'UM_KON, '
      '                   REZERV_DOLOCILA.KOLIKO_SOB as KOLIKO_S, '
      
        '                   trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_' +
        'DOLOCILA.KORISTI_OSEB) * '
      
        '                          REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DO' +
        'LOCILA.KOLIKO_OSEB '
      '                         ) as KOLIKO_S_KOR '
      '            from REZERVACIJA,REZERV_DOLOCILA '
      
        '            where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and '
      '                  REZERVACIJA.POGODBA_ID<>0 and '
      '                  REZERV_DOLOCILA.DATUM_KON > :DatOd AND '
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AN' +
        'D '
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and '
      '                  REZERV_DOLOCILA.OBRAT_ID >= :ObrOd AND '
      '                  REZERV_DOLOCILA.OBRAT_ID <= :ObrDo '
      '            ) '
      '            where KOLIKO_S>0 '
      
        '            group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA' +
        ',DATUM_ZAC,DATUM_KON'
      '            ) R, ( '
      '            SELECT DATUM '
      '            FROM DATUM '
      '            where DATUM >= :DatOd AND '
      '                  DATUM <= :DatDo '
      '            ) I '
      '            WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '
      
        '            GROUP BY R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_I' +
        'D,R.TIP_PROSTORA '
      '            ) '
      
        '            group by OBRAT_ID,DATUM, POGODBA_ID,PARTNER_ID, TIP_' +
        'PROSTOR_ID'
      '            ) '
      '            where KOLIKO_S>0 '
      '             ) '
      '        group by OBRAT_ID, DATUM, TIP_PROSTOR_ID'
      '        ) ZAK  '
      '        where INV.OBRAT_ID=ZAK.OBRAT_ID(+)'
      '          and INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+)'
      '          and INV.DATUM = ZAK.DATUM(+)'
      '')
    Params.Data = {
      01000C00054461744F640000000005446174446F00000000054461744F640000
      000005446174446F00000000054F62724F6400000000054F6272446F00000000
      054461744F640000000005446174446F00000000054F62724F6400000000054F
      6272446F00000000054461744F640000000005446174446F00000000}
    Left = 712
    Top = 16
  end
  object sqlProsteKap_excel: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select datum, max(Obr1) as Obr1,'
      #9'   '#9#9'  max(Obr2) as Obr2,'
      #9'   '#9#9'  max(Obr3) as Obr3,'
      #9'   '#9#9'  max(Obr4) as Obr4,'
      #9'   '#9#9'  max(Obr5) as Obr5'
      'from ('
      'select '#39' '#39' datum,'
      '       (case when iti=1 then naziv'
      '   '#9'       else '#39#39' end) as Obr1,'
      '       (case when iti=2 then naziv'
      '   '#9'       else '#39#39' end) as Obr2,'
      '       (case when iti=3 then naziv'
      '   '#9'       else '#39#39' end) as Obr3,'
      '       (case when iti=4 then naziv'
      '   '#9'       else '#39#39' end) as Obr4,'
      '       (case when iti=5 then naziv'
      '   '#9'       else '#39#39' end) as Obr5'
      'from'
      '(select rownum iti, obr, naziv from'
      ' (select str_mesto_id obr, naziv from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id))'
      ')'
      'group by datum'
      'union all'
      'select to_char(datum),'
      '       to_char(sum(case when iti=1 and obrat_id=obr then prosto'
      '   '#9'       else 0 end)) as Obr1,'
      '       to_char(sum(case when iti=2 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr2,'
      '       to_char(sum(case when iti=3 and obrat_id=obr then prosto'
      '     '#9'   else 0 end)) as Obr3,'
      '       to_char(sum(case when iti=4 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr4,'
      '       to_char(sum(case when iti=5 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr5'
      'from ('
      'select i.datum, i.obrat_id, sum(i.prosto) prosto, sm.iti, sm.obr'
      'from ('
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as TipProstor,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      #9'  INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      #9'  INVERTI.PROSTOR_ID = 0 AND'
      #9'  INVERTI.OBRAT_ID >= :ObrOd AND'
      #9'  INVERTI.OBRAT_ID <= :ObrDo AND'
      #9'  INVERTI.DATUM >= :DatOd AND'
      #9'  INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
      ') I ,'
      '(select rownum iti, obr from'
      ' (select str_mesto_id obr from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id)) SM'
      'group by i.datum, i.obrat_id, sm.iti, sm.obr'
      'order by datum, iti, obrat'
      ') II'
      'group by datum'
      'order by datum')
    Params.Data = {
      01000800054F62724F6400000000054F6272446F00000000054F62724F640000
      0000054F6272446F00000000054461744F64000B0800000008F4FDCACC420001
      05446174446F000B08000000A62015CBCC420001054F62724F6400000000054F
      6272446F00000000}
    Left = 524
    Top = 90
  end
  object sqlProsteKap_excel_NiZ: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select datum, max(Obr1) as Obr1,'
      #9'   '#9#9'  max(Obr2) as Obr2,'
      #9'   '#9#9'  max(Obr3) as Obr3,'
      #9'   '#9#9'  max(Obr4) as Obr4,'
      #9'   '#9#9'  max(Obr5) as Obr5'
      'from ('
      'select '#39' '#39' datum,'
      '       (case when iti=1 then naziv'
      '   '#9'       else '#39#39' end) as Obr1,'
      '       (case when iti=2 then naziv'
      '   '#9'       else '#39#39' end) as Obr2,'
      '       (case when iti=3 then naziv'
      '   '#9'       else '#39#39' end) as Obr3,'
      '       (case when iti=4 then naziv'
      '   '#9'       else '#39#39' end) as Obr4,'
      '       (case when iti=5 then naziv'
      '   '#9'       else '#39#39' end) as Obr5'
      'from'
      '(select rownum iti, obr, naziv from'
      ' (select str_mesto_id obr, naziv from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id))'
      ')'
      'group by datum'
      'union all'
      'select to_char(datum),'
      '       to_char(sum(case when iti=1 and obrat_id=obr then prosto'
      '   '#9'       else 0 end)) as Obr1,'
      '       to_char(sum(case when iti=2 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr2,'
      '       to_char(sum(case when iti=3 and obrat_id=obr then prosto'
      '     '#9'   else 0 end)) as Obr3,'
      '       to_char(sum(case when iti=4 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr4,'
      '       to_char(sum(case when iti=5 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr5'
      'from ('
      'select i.datum, i.obrat_id, sum(i.prosto) prosto, sm.iti, sm.obr'
      'from ('
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as TipProstor,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      #9'  INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      #9'  INVERTI.PROSTOR_ID = 0 AND'
      #9'  INVERTI.OBRAT_ID >= :ObrOd AND'
      #9'  INVERTI.OBRAT_ID <= :ObrDo AND'
      #9'  INVERTI.DATUM >= :DatOd AND'
      #9'  INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
      ') I ,'
      '(select rownum iti, obr from'
      ' (select str_mesto_id obr from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id)) SM'
      'group by i.datum, i.obrat_id, sm.iti, sm.obr'
      'order by datum, iti, obrat'
      ') II'
      'group by datum'
      'order by datum')
    Params.Data = {
      01000800054F62724F6400000000054F6272446F00000000054F62724F640000
      0000054F6272446F00000000054461744F64000B0800000008F4FDCACC420001
      05446174446F000B08000000A62015CBCC420001054F62724F6400000000054F
      6272446F00000000}
    Left = 632
    Top = 102
  end
  object sqlProsteKap_excel_Z: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select datum, max(Obr1) as Obr1,'
      #9'   '#9#9'  max(Obr2) as Obr2,'
      #9'   '#9#9'  max(Obr3) as Obr3,'
      #9'   '#9#9'  max(Obr4) as Obr4,'
      #9'   '#9#9'  max(Obr5) as Obr5'
      'from ('
      'select '#39' '#39' datum,'
      '       (case when iti=1 then naziv'
      '   '#9'       else '#39#39' end) as Obr1,'
      '       (case when iti=2 then naziv'
      '   '#9'       else '#39#39' end) as Obr2,'
      '       (case when iti=3 then naziv'
      '   '#9'       else '#39#39' end) as Obr3,'
      '       (case when iti=4 then naziv'
      '   '#9'       else '#39#39' end) as Obr4,'
      '       (case when iti=5 then naziv'
      '   '#9'       else '#39#39' end) as Obr5'
      'from'
      '(select rownum iti, obr, naziv from'
      ' (select str_mesto_id obr, naziv from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id))'
      ')'
      'group by datum'
      'union all'
      'select to_char(datum),'
      '       to_char(sum(case when iti=1 and obrat_id=obr then prosto'
      '   '#9'       else 0 end)) as Obr1,'
      '       to_char(sum(case when iti=2 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr2,'
      '       to_char(sum(case when iti=3 and obrat_id=obr then prosto'
      '     '#9'   else 0 end)) as Obr3,'
      '       to_char(sum(case when iti=4 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr4,'
      '       to_char(sum(case when iti=5 and obrat_id=obr then prosto'
      #9'       else 0 end)) as Obr5'
      'from ('
      'select i.datum, i.obrat_id, sum(i.prosto) prosto, sm.iti, sm.obr'
      'from ('
      'select INV.DATUM,'
      '       INV.OBRAT_ID, INV.Obrat,'
      '       INV.TIP_PROSTOR_ID, INV.TipProstor,'
      '       INV.PROSTO - nvl(ZAK.KOLIKO,0) as PROSTO'
      'from ('
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as TipProstor,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      #9'  INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      #9'  INVERTI.PROSTOR_ID = 0 AND'
      #9'  INVERTI.OBRAT_ID >= :ObrOd AND'
      #9'  INVERTI.OBRAT_ID <= :ObrDo AND'
      #9'  INVERTI.DATUM >= :DatOd AND'
      #9'  INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' INVERTI.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV'
      'ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,INVERTI.TIP_PROSTOR_ID'
      
        ') INV, (  select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(su' +
        'm(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ('
      '            select * from ('
      
        '            select OBRAT_ID, DATUM, PARTNER_ID, TIP_PROSTOR_ID, ' +
        'sum(KOLIKO_S) KOLIKO_S from ('
      '            select * from ('
      
        '            select ZAKUP.OBRAT_ID, DATUM.DATUM, ZAKUP.POGODBA_ID' +
        ',ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,'
      
        '                   sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) ' +
        '- ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '            from ZAKUP,DATUM'
      '            where DATUM.DATUM >= :DatOd AND'
      '                  DATUM.DATUM <= :DatDo AND'
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 AND'
      '                  ZAKUP.DATUM_DO > :DatOd AND'
      '                  ZAKUP.DATUM_OD <= :DatDo AND'
      '                  ZAKUP.OBRAT_ID >= :ObrOd AND'
      '                  ZAKUP.OBRAT_ID <= :ObrDo'
      
        '            group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PART' +
        'NER_ID,ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM'
      '            ) where KOLIKO_S>0'
      '            union all'
      
        '            SELECT R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,' +
        'R.TIP_PROSTORA,SUM(R.KOLIKO_S) KOLIKO_S'
      '            FROM ('
      
        '            select OBRAT_ID, POGODBA_ID,PARTNER_ID, TIP_PROSTORA' +
        ','
      '                   DATUM_ZAC,DATUM_KON,'
      '                   -sum(KOLIKO_S) as KOLIKO_S'
      '            from ('
      
        '            select REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.POGODBA' +
        '_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '                   REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DAT' +
        'UM_KON,'
      '                   REZERV_DOLOCILA.KOLIKO_SOB as KOLIKO_S,'
      
        '                   trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_' +
        'DOLOCILA.KORISTI_OSEB) *'
      
        '                          REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DO' +
        'LOCILA.KOLIKO_OSEB'
      '                         ) as KOLIKO_S_KOR'
      '            from REZERVACIJA,REZERV_DOLOCILA'
      
        '            where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and'
      '                  REZERVACIJA.POGODBA_ID<>0 and'
      '                  REZERV_DOLOCILA.DATUM_KON > :DatOd AND'
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND'
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AN' +
        'D'
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '                  REZERV_DOLOCILA.OBRAT_ID >= :ObrOd AND'
      '                  REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      '            )'
      '            where KOLIKO_S>0'
      
        '            group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA' +
        ',DATUM_ZAC,DATUM_KON'
      '            ) R, ('
      '            SELECT DATUM'
      '            FROM DATUM'
      '            where DATUM >= :DatOd AND'
      '                  DATUM <= :DatDo'
      '            ) I'
      '            WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1'
      
        '            GROUP BY R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_I' +
        'D,R.TIP_PROSTORA'
      '            )'
      
        '            group by OBRAT_ID,DATUM, POGODBA_ID,PARTNER_ID, TIP_' +
        'PROSTOR_ID'
      '            )'
      '            where KOLIKO_S>0'
      '             )'
      '        group by OBRAT_ID, DATUM, TIP_PROSTOR_ID'
      '        ) ZAK'
      '        where INV.OBRAT_ID=ZAK.OBRAT_ID(+)'
      '          and INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+)'
      '          and INV.DATUM = ZAK.DATUM(+)'
      ') I ,'
      '(select rownum iti, obr from'
      ' (select str_mesto_id obr from str_mesto'
      
        '  where tip_str_mesto=14 and str_mesto_id >= :ObrOd and str_mest' +
        'o_id <= :ObrDo order by str_mesto_id)) SM'
      'group by i.datum, i.obrat_id, sm.iti, sm.obr'
      'order by datum, iti, obrat'
      ') II'
      'group by datum'
      'order by datum')
    Params.Data = {
      01001400054F62724F6400000000054F6272446F00000000054F62724F640000
      0000054F6272446F00000000054461744F64000B0800000008F4FDCACC420001
      05446174446F000B08000000A62015CBCC420001054461744F64000B08000000
      08F4FDCACC42000105446174446F000B08000000A62015CBCC42000105446174
      4F64000B0800000008F4FDCACC42000105446174446F000B08000000A62015CB
      CC420001054F62724F6400000000054F6272446F00000000054461744F64000B
      0800000008F4FDCACC42000105446174446F000B08000000A62015CBCC420001
      054F62724F6400000000054F6272446F00000000054461744F64000B08000000
      08F4FDCACC42000105446174446F000B08000000A62015CBCC420001054F6272
      4F6400000000054F6272446F00000000}
    Left = 748
    Top = 112
  end
end
