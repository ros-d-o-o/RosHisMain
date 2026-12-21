object dmPlahta: TdmPlahta
  OldCreateOrder = True
  OnCreate = dmPlahtaCreate
  Height = 241
  Width = 233
  object dqPlahta: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT DATUM, PROSTOR_ID, TIP_ZASEDENOSTI, SUM( TIP_ZASEDENOSTI ' +
        ')'
      'FROM R_PREGLED'
      'GROUP BY DATUM, PROSTOR_ID, TIP_ZASEDENOSTI')
    Left = 28
    Top = 12
  end
  object dcPlahta: TDecisionCube
    DataSet = dqPlahta
    DimensionMap = <
      item
        ActiveFlag = diActive
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'R_PREGLED.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 30
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diActive
        FieldType = ftString
        Fieldname = 'PROSTOR_ID'
        BaseName = 'R_PREGLED.PROSTOR_ID'
        Name = #352'tevilka sobe'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 101
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'TIP_ZASEDENOSTI'
        BaseName = 'R_PREGLED.TIP_ZASEDENOSTI'
        Name = 'Tip zasedenosti'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'SUM OF TIP_ZASEDENOSTI'
        BaseName = 'R_PREGLED.TIP_ZASEDENOSTI'
        Name = 'Suma zasedenosti'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = False
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 32
    Top = 64
  end
  object dsPlahta: TDecisionSource
    DecisionCube = dcPlahta
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 32
    Top = 124
    DimensionCount = 2
    SummaryCount = 1
    CurrentSummary = 0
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
      -1)
  end
  object dqPlahtaTipi: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT DATUM, TIP_ZASEDENOSTI, TIP_PROSTOR, COUNT( TIP_ZASEDENOS' +
        'TI )'
      'FROM R_PREGLED R_PREGLED'
      'GROUP BY DATUM, TIP_ZASEDENOSTI, TIP_PROSTOR')
    Left = 124
    Top = 8
  end
  object dcPlahtaTipi: TDecisionCube
    DataSet = dqPlahtaTipi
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
        ValueCount = 22
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'TIP_ZASEDENOSTI'
        BaseName = 'R_PREGLED.TIP_ZASEDENOSTI'
        Name = 'Tip zasedenosti'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 4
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
        ValueCount = 11
        Active = True
      end
      item
        ActiveFlag = diActive
        FieldType = ftInteger
        Fieldname = 'COUNT OF TIP_ZASEDENOSTI'
        BaseName = 'R_PREGLED.TIP_ZASEDENOSTI'
        Name = #353'tevilo zasedenih po tipu'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 124
    Top = 68
  end
  object dsPlahtaTipi: TDecisionSource
    DecisionCube = dcPlahtaTipi
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 128
    Top = 132
    DimensionCount = 3
    SummaryCount = 1
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      1
      0
      1
      0
      0
      1
      1
      1
      1
      0
      2
      0
      1
      0
      0)
  end
end
