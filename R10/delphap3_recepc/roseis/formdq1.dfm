object Form1: TForm1
  Left = 200
  Top = 108
  Width = 544
  Height = 375
  Caption = 'Form1'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object DecisionPivot1: TDecisionPivot
    Left = 160
    Top = 8
    Width = 345
    Height = 41
    ButtonAutoSize = True
    DecisionSource = DecisionSource1
    GroupLayout = xtHorizontal
    Groups = [xtRows, xtColumns, xtSummaries]
    ButtonSpacing = 3
    ButtonWidth = 64
    ButtonHeight = 24
    GroupSpacing = 10
    BorderWidth = 3
    BorderStyle = bsNone
    TabOrder = 0
  end
  object DecisionGrid1: TDecisionGrid
    Left = 8
    Top = 64
    Width = 513
    Height = 177
    DefaultColWidth = 100
    DefaultRowHeight = 20
    CaptionColor = clActiveCaption
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clCaptionText
    CaptionFont.Height = -11
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = []
    DataColor = clInfoBk
    DataSumColor = clNone
    DataFont.Charset = DEFAULT_CHARSET
    DataFont.Color = clWindowText
    DataFont.Height = -11
    DataFont.Name = 'MS Sans Serif'
    DataFont.Style = []
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = DecisionSource1
    Dimensions = <
      item
        FieldName = 'NAZIV_OSEBA'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'SPOL'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'DATUM_KON'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'SUM(KOLIKO_OSEB)'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'SUM(KOLIKO_SOB)'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end>
    Totals = True
    ShowCubeEditor = False
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 1
  end
  object DecisionQuery1: TDecisionQuery
    Active = True
    ConnectionName = 'RCP1'
    SQL.Strings = (
      
        'SELECT NAZIV_OSEBA, SPOL, DATUM_KON, SUM( KOLIKO_OSEB ), SUM( KO' +
        'LIKO_SOB )'
      'FROM REZERV_DOLOCILA'
      'GROUP BY NAZIV_OSEBA, SPOL, DATUM_KON')
    Left = 40
    Top = 16
  end
  object DecisionCube1: TDecisionCube
    DataSet = DecisionQuery1
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'NAZIV_OSEBA'
        BaseName = 'REZERV_DOLOCILA.NAZIV_OSEBA'
        Name = 'NAZIV_OSEBA'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 56
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'SPOL'
        BaseName = 'REZERV_DOLOCILA.SPOL'
        Name = 'SPOL'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM_KON'
        BaseName = 'REZERV_DOLOCILA.DATUM_KON'
        Name = 'DATUM_KON'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 12
        Active = True
        StartValue = 35612.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(KOLIKO_OSEB)'
        BaseName = 'REZERV_DOLOCILA.KOLIKO_OSEB'
        Name = 'SUM(KOLIKO_OSEB)'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(KOLIKO_SOB)'
        BaseName = 'REZERV_DOLOCILA.KOLIKO_SOB'
        Name = 'SUM(KOLIKO_SOB)'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 80
    Top = 16
  end
  object DecisionSource1: TDecisionSource
    DecisionCube = DecisionCube1
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 128
    Top = 16
    DimensionCount = 3
    SummaryCount = 2
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      1
      0
      1
      0
      -1
      2
      -1
      2
      0
      0
      1
      -1
      2
      1
      0)
  end
end
