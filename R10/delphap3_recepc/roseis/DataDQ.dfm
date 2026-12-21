object dmDQ: TdmDQ
  Left = 533
  Top = 163
  Height = 308
  Width = 287
  object DQsqlR_HOTEL: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT DATUM, TIP_PROSTOR, PROSTOR_ID, SUM( PROSTO ), SUM( ZASED' +
        'ENO ), COUNT( PROSTO ), COUNT( PROSTOR_ID )'
      'FROM R_PREGLED R_PREGLED'
      'GROUP BY DATUM, TIP_PROSTOR, PROSTOR_ID')
    Left = 72
    Top = 72
  end
  object DQR_HOTEL: TDecisionCube
    DataSet = DQsqlR_HOTEL
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'R_PREGLED.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 31
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROSTOR'
        BaseName = 'R_PREGLED.TIP_PROSTOR'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROSTOR_ID'
        BaseName = 'R_PREGLED.PROSTOR_ID'
        Name = '`tevilka sobe'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 41
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(PROSTO)'
        BaseName = 'R_PREGLED.PROSTO'
        Name = 'Vsota prostih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(ZASEDENO)'
        BaseName = 'R_PREGLED.ZASEDENO'
        Name = 'Vsota zasedenih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNT(PROSTO)'
        BaseName = 'R_PREGLED.PROSTO'
        Name = '`tevilo prostih'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNT(PROSTOR_ID)'
        BaseName = 'R_PREGLED.PROSTOR_ID'
        Name = 'Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftUnknown
        Fieldname = 'Average of R_PREGLED.PROSTO'
        BaseName = 'R_PREGLED.PROSTO'
        Name = 'Povpreno prostih sob'
        DerivedFrom = 3
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 72
    Top = 128
  end
  object dsDQR_HOTEL: TDecisionSource
    DecisionCube = DQR_HOTEL
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 72
    Top = 184
    DimensionCount = 3
    SummaryCount = 5
    CurrentSummary = 3
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      -1
      1
      0
      1
      0
      -1
      1
      -1
      2
      1
      -1)
  end
  object ds2: TDecisionSource
    DecisionCube = dc2
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 144
    Top = 184
    DimensionCount = 3
    SummaryCount = 6
    CurrentSummary = 5
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      -1
      1
      0
      1
      0
      -1
      1
      -1
      2
      1
      0)
  end
  object dq2: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT DATUM, TIP_PROSTOR, PROSTOR_ID, SUM( AVANS ), COUNT( AVAN' +
        'S ), SUM( CENA ), SUM( ZASEDENO ), SUM( PROSTO )'
      'FROM R_PREGLED R_PREGLED'
      'GROUP BY DATUM, TIP_PROSTOR, PROSTOR_ID')
    Left = 144
    Top = 72
  end
  object dc2: TDecisionCube
    DataSet = dq2
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'R_PREGLED.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 31
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROSTOR'
        BaseName = 'R_PREGLED.TIP_PROSTOR'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROSTOR_ID'
        BaseName = 'R_PREGLED.PROSTOR_ID'
        Name = '`tevilka sobe'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 41
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(AVANS)'
        BaseName = 'R_PREGLED.AVANS'
        Name = 'Vsota avansov'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNT(AVANS)'
        BaseName = 'R_PREGLED.AVANS'
        Name = '`tevilo avansov'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(CENA)'
        BaseName = 'R_PREGLED.CENA'
        Name = 'Vsota cen(vrednosti)'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(ZASEDENO)'
        BaseName = 'R_PREGLED.ZASEDENO'
        Name = '`tevilo zasedenih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(PROSTO)'
        BaseName = 'R_PREGLED.PROSTO'
        Name = '`tevilo prostih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftUnknown
        Fieldname = 'Average of R_PREGLED.AVANS'
        BaseName = 'R_PREGLED.AVANS'
        Name = 'Povpreni avans'
        DerivedFrom = 3
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 14
    MaxCells = 0
    Left = 144
    Top = 120
  end
  object dq3: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR, DATUM, PROSTOR_ID, SUM( PROSTO ), SUM( ZASED' +
        'ENO ), COUNT( PROSTO ), SUM( AVANS ), SUM( CENA )'
      'FROM R_PREGLED R_PREGLED'
      'GROUP BY TIP_PROSTOR, DATUM, PROSTOR_ID')
    Left = 208
    Top = 72
  end
  object dc3: TDecisionCube
    DataSet = dq3
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROSTOR'
        BaseName = 'R_PREGLED.TIP_PROSTOR'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'R_PREGLED.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 31
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROSTOR_ID'
        BaseName = 'R_PREGLED.PROSTOR_ID'
        Name = '`tevilka sobe'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 41
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(PROSTO)'
        BaseName = 'R_PREGLED.PROSTO'
        Name = 'Vsota prostih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(ZASEDENO)'
        BaseName = 'R_PREGLED.ZASEDENO'
        Name = 'Vsota zasedenih'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNT(PROSTO)'
        BaseName = 'R_PREGLED.PROSTO'
        Name = 'Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(AVANS)'
        BaseName = 'R_PREGLED.AVANS'
        Name = 'Vsota avansov'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM(CENA)'
        BaseName = 'R_PREGLED.CENA'
        Name = 'Vsota cen(vrednost)'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftUnknown
        Fieldname = 'Average of R_PREGLED.PROSTO'
        BaseName = 'R_PREGLED.PROSTO'
        Name = 'Povpreno prostih sob'
        DerivedFrom = 3
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 208
    Top = 120
  end
  object ds3: TDecisionSource
    DecisionCube = dc3
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 208
    Top = 184
    DimensionCount = 3
    SummaryCount = 6
    CurrentSummary = 5
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      -1
      1
      0
      1
      0
      -1
      1
      -1
      2
      1
      -1)
  end
end
