object dmDQInverti: TdmDQInverti
  Left = 332
  Top = 241
  Height = 219
  Width = 392
  object dsDInverti: TDecisionSource
    DecisionCube = dcInvertiLezisca
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 104
    Top = 128
    DimensionCount = 2
    SummaryCount = 7
    CurrentSummary = 6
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
  object dqInvertiLezisca: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'SELECT TIP_PROSTOR_ID, DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Potrjeno,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasedPot,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasRezPot,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) Prosto'
      'FROM INVERTI'
      'WHERE PROSTOR_ID=0 AND DATUM>=:1 AND DATUM<=:2 AND OBRAT_ID=:3'
      'GROUP BY TIP_PROSTOR_ID, DATUM')
    Params.Data = {
      010003000131000B080000004866C5ABCC4200010132000B08000000E692DCAB
      CC420001013300030400010000000001}
    Left = 116
    Top = 24
  end
  object dcInvertiLezisca: TDecisionCube
    DataSet = dqInvertiLezisca
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'TIP_PROSTOR_ID'
        BaseName = 'INVERTI.TIP_PROSTOR_ID'
        Name = 'Tip Prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 13
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'INVERTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 10
        Active = True
        StartValue = 35582.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Rezervirano'
        Name = 'Rezervirano'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Zasedeno'
        Name = 'Zasedeno'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Potrjeno'
        Name = 'Potrjeno'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZasedPot'
        Name = 'ZasedPot'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZasRezPot'
        Name = 'ZasRezPot'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Kapaciteta'
        Name = 'Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Prosto'
        Name = 'Prosto'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 112
    Top = 72
  end
  object dqInvertiLeto: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR_ID, DATUM,  SUM( REZERVIRANO ) +  ( (SUM( REZ' +
        'ERVIRANO_M ) + SUM( REZERVIRANO_Z ))  / SUM( KAPACITETA_L ))   R' +
        'ezervirano,  SUM( ZASEDENO ) +  ( (SUM( ZASEDENO_M ) + SUM( ZASE' +
        'DENO_Z ))  / SUM( KAPACITETA_L ))   Zasedeno, SUM( KAPACITETA ) ' +
        'Kapaciteta,   (SUM( KAPACITETA ) -  (SUM( REZERVIRANO ) +  ( (SU' +
        'M( REZERVIRANO_M ) + SUM( REZERVIRANO_Z ))  / SUM( KAPACITETA_L ' +
        ')) ) )  +  (SUM( ZASEDENO ) +  ( (SUM( ZASEDENO_M ) + SUM( ZASED' +
        'ENO_Z ))  / SUM( KAPACITETA_L )) )   Prosto'
      'FROM INVERTI'
      'WHERE  PROSTOR_ID = 0 AND DATUM>=:0 AND OBRAT_ID = :1'
      'GROUP BY TIP_PROSTOR_ID, DATUM')
    Params.Data = {
      010002000130000B0800000006048DA6CC420001013100030400020000000001}
    Left = 32
    Top = 24
  end
  object dcInvertiLeto: TDecisionCube
    DataSet = dqInvertiLeto
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'TIP_PROSTOR_ID'
        BaseName = 'INVERTI.TIP_PROSTOR_ID'
        Name = 'Tip Prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 11
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'INVERTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binMonth
        ValueCount = 8
        Active = True
        StartValue = 35582.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'REZERVIRANO'
        BaseName = 
          ' (SUM( REZERVIRANO ) +  ( (SUM( REZERVIRANO_M ) + SUM( REZERVIRA' +
          'NO_Z ))  / SUM( KAPACITETA_L )) ) '
        Name = 'Rezervirano'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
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
        Name = 'Zasedeno'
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
        Name = 'Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROSTO'
        BaseName = 
          ' ( (SUM( KAPACITETA ) -  (SUM( REZERVIRANO ) +  ( (SUM( REZERVIR' +
          'ANO_M ) + SUM( REZERVIRANO_Z ))  / SUM( KAPACITETA_L )) ) )  +  ' +
          '(SUM( ZASEDENO ) +  ( (SUM( ZASEDENO_M ) + SUM( ZASEDENO_Z ))  /' +
          ' SUM( KAPACITETA_L )) ) ) '
        Name = 'Prosto'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 32
    Top = 80
  end
  object dsDInvertiLeto: TDecisionSource
    DecisionCube = dcInvertiLeto
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 32
    Top = 128
    DimensionCount = 2
    SummaryCount = 4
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
  object dqInvertiTip: TDecisionQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Potrjeno,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasedPot,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasRezPot,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      
        '( SUM(KAPACITETA) - SUM(REZERVIRANO) - SUM(POTRJENO) - SUM(ZASED' +
        'ENO) -'
      '  ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(KAPACITETA_L)) -'
      '  ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITETA_L)) -'
      '  ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITETA_L)) ) Prosto'
      'FROM INVERTI'
      
        'WHERE PROSTOR_ID=0 AND DATUM>=:1 AND DATUM<=:2 AND OBRAT_ID=:3 A' +
        'ND TIP_PROSTOR_ID=:4'
      'GROUP BY DATUM')
    Params.Data = {
      010004000131000B080000004866C5ABCC4200010132000B08000000E692DCAB
      CC420001013300030400010000000001013400030400030000000001}
    Left = 196
    Top = 24
  end
  object dcInvertiTip: TDecisionCube
    DataSet = dqInvertiTip
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'INVERTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 32
        Active = True
        StartValue = 35582.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Rezervirano'
        Name = 'Rezervirano'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Zasedeno'
        Name = 'Zasedeno'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Potrjeno'
        Name = 'Potrjeno'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZasedPot'
        Name = 'ZasedPot'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZasRezPot'
        Name = 'ZasRezPot'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Kapaciteta'
        Name = 'Kapaciteta'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'Prosto'
        Name = 'Prosto'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 196
    Top = 72
  end
  object dsInvertiTip: TDecisionSource
    DecisionCube = dcInvertiTip
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 188
    Top = 128
    DimensionCount = 1
    SummaryCount = 7
    CurrentSummary = 1
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      -1)
  end
  object sqlInvertiTip: TFDQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) Potrjeno,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasedPot,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZasRezPot,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) Prosto'
      'FROM INVERTI'
      
        'WHERE  PROSTOR_ID = 0 AND DATUM >=:0 AND DATUM <=:1 AND OBRAT_ID' +
        ' = :2 AND TIP_PROSTOR_ID = :3 '
      'GROUP BY DATUM')
    Params.Data = {
      010004000130000B080000005EE912A7CC4200010131000B0800000016361DA7
      CC420001013200030400020000000001013300030400020000000001}
    Left = 268
    Top = 24
  end
  object dsInveriTip: TDataSource
    DataSet = sqlInvertiTip
    Left = 268
    Top = 72
  end
end
