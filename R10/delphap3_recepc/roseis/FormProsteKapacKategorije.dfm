object frmProsteKapacKategor: TfrmProsteKapacKategor
  Left = 278
  Top = 57
  Width = 731
  Height = 517
  Caption = 'PROSTE KAPACITETE PO KATEGORIJAH'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 438
    Width = 723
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
  end
  object dpProsteKap: TDecisionPivot
    Left = 0
    Top = 65
    Width = 723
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
    Width = 723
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
        FieldName = 'Kategorija'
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
    Width = 723
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 723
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
        ValueCount = 2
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
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'NAZIV'
        Name = 'Kategorija'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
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
    Left = 560
    Top = 16
  end
  object dsProsteKap: TDecisionSource
    DecisionCube = dcProsteKap
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    OnLayoutChange = dsProsteKapLayoutChange
    Left = 640
    Top = 16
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
      1
      1
      1
      0)
  end
  object sqlProsteKap: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      
        '       TIP_PROSTOR.KATEGORIJA_ID || '#39' '#39' || KATEGORIJA.NAZIV as N' +
        'AZIV,'
      '  SUM(KAPACITETA -'
      '      (ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      
        '       REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) ' +
        '+'
      
        '       POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L)) ) ' +
        'PROSTO,'
      '  SUM(KAPACITETA)  KAPACITETA,'
      
        '  SUM(ZASEDENO + ((ZASEDENO_M+ZASEDENO_Z)/KAPACITETA_L)) ZASEDEN' +
        'O,'
      
        '  SUM(POTRJENO + ((POTRJENO_M+POTRJENO_Z)/KAPACITETA_L)) POTRJEN' +
        'O,'
      
        '  SUM(REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L)) ' +
        'REZERVIRANO,'
      '  SUM(ZASEDENO + ((ZASEDENO_M+ZASEDENO_Z)/KAPACITETA_L) +'
      
        '      POTRJENO + ((POTRJENO_M+POTRJENO_Z)/KAPACITETA_L) ) ZASEDP' +
        'OT,'
      '  SUM(ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      '      REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) +'
      
        '      POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L) ) ZA' +
        'SREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR,KATEGORIJA'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      #9'  INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      
        '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,TIP_PROSTOR.KATEGORIJA' +
        '_ID,KATEGORIJA.NAZIV'
      
        'ORDER BY INVERTI.DATUM,INVERTI.OBRAT_ID,TIP_PROSTOR.KATEGORIJA_I' +
        'D'
      '')
    Params.Data = {
      01000200054461744F64000B0800000008F4FDCACC42000105446174446F000B
      08000000A62015CBCC420001}
    Left = 412
    Top = 16
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      
        '       TIP_PROSTOR.KATEGORIJA_ID || '#39' '#39' || KATEGORIJA.NAZIV as N' +
        'AZIV,'
      '       SUM(KAPACITETA -'
      '      (ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      
        '       REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) ' +
        '+'
      
        '       POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L)) ) ' +
        'PROSTO,'
      '       SUM(KAPACITETA)  KAPACITETA,'
      
        '       SUM(ZASEDENO + ((ZASEDENO_M+ZASEDENO_Z)/KAPACITETA_L)) ZA' +
        'SEDENO,'
      
        '       SUM(POTRJENO + ((POTRJENO_M+POTRJENO_Z)/KAPACITETA_L)) PO' +
        'TRJENO,'
      
        '       SUM(REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA' +
        '_L)) REZERVIRANO,'
      '       SUM(ZASEDENO + ((ZASEDENO_M+ZASEDENO_Z)/KAPACITETA_L) +'
      
        '      POTRJENO + ((POTRJENO_M+POTRJENO_Z)/KAPACITETA_L) ) ZASEDP' +
        'OT,'
      
        '      SUM(ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) ' +
        '+'
      '      REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) +'
      
        '      POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L) ) ZA' +
        'SREZPOT'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR,KATEGORIJA'
      '')
    Left = 482
    Top = 18
  end
end
