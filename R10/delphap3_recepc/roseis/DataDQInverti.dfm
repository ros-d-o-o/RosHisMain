object dmDQInverti: TdmDQInverti
  Left = 312
  Top = 171
  Height = 256
  Width = 392
  object dsDInverti: TDecisionSource
    DecisionCube = dcInvertiLezisca
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    OnLayoutChange = dsDInvertiLayoutChange
    Left = 102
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
      0
      1
      0
      1
      0
      0)
  end
  object tblInverti: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'INVERTI'
    Left = 328
    Top = 24
  end
  object dqInvertiLezisca: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR.KATEGORIJA_ID * 100 + INVERTI.TIP_PROSTOR_ID ' +
        'as TIP_PROSTOR_ID,'
      '       DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) POTRJENO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASREZPOT,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M(TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) PROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:DAT_OD AND INV' +
        'ERTI.DATUM <=:DAT_DO AND INVERTI.OBRAT_ID = :OBRAT'
      
        'GROUP BY TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TIP_PROSTOR_ID, INVE' +
        'RTI.DATUM'
      
        'ORDER BY TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TIP_PROSTOR_ID, INVE' +
        'RTI.DATUM')
    Params.Data = {
      01000300064441545F4F44000B080000002C845D40CB420000064441545F444F
      000B080000002C845D40CB420000054F4252415400030400000000000000}
    Left = 112
    Top = 22
  end
  object dcInvertiLezisca: TDecisionCube
    DataSet = dqInvertiLezisca
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'TIP_PROSTOR_ID'
        Name = 'Tip Prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 15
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
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'REZERVIRANO'
        BaseName = 
          ' (SUM( INVERTI.REZERVIRANO ) +  ( (SUM( INVERTI.REZERVIRANO_M ) ' +
          '+ SUM( INVERTI.REZERVIRANO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC +' +
          ' TIP_PROSTOR.ST_POM_LEZISC  )) ) '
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
          ' (SUM( INVERTI.ZASEDENO ) +  ( (SUM( INVERTI.ZASEDENO_M ) + SUM(' +
          ' INVERTI.ZASEDENO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC + TIP_PROS' +
          'TOR.ST_POM_LEZISC  )) ) '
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
        Fieldname = 'POTRJENO'
        BaseName = 
          ' (SUM( INVERTI.POTRJENO ) +  ( (SUM( INVERTI.POTRJENO_M ) + SUM(' +
          ' INVERTI.POTRJENO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC + TIP_PROS' +
          'TOR.ST_POM_LEZISC  )) ) '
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
        Fieldname = 'ZASEDPOT'
        BaseName = 
          ' ( ( (SUM( INVERTI.ZASEDENO ) +  ( (SUM( INVERTI.ZASEDENO_M ) + ' +
          'SUM( INVERTI.ZASEDENO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC + TIP_' +
          'PROSTOR.ST_POM_LEZISC  )) )  + SUM( INVERTI.POTRJENO ))  +  ( (S' +
          'UM( INVERTI.POTRJENO_M ) + SUM( INVERTI.POTRJENO_Z ))  / SUM(  T' +
          'IP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC  )) ) '
        Name = 'Zasedeno+Potrjeno'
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
          ' ( ( ( ( (SUM( INVERTI.REZERVIRANO ) +  ( (SUM( INVERTI.REZERVIR' +
          'ANO_M ) + SUM( INVERTI.REZERVIRANO_Z ))  / SUM(  TIP_PROSTOR.ST_' +
          'LEZISC + TIP_PROSTOR.ST_POM_LEZISC  )) )  + SUM( INVERTI.ZASEDEN' +
          'O ))  +  ( (SUM( INVERTI.ZASEDENO_M ) + SUM( INVERTI.ZASEDENO_Z ' +
          '))  / SUM(  TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC  )' +
          ') )  + SUM( INVERTI.POTRJENO ))  +  ( (SUM( INVERTI.POTRJENO_M )' +
          ' + SUM( INVERTI.POTRJENO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC + T' +
          'IP_PROSTOR.ST_POM_LEZISC  )) ) '
        Name = 'Zased+Potrjeno+Rezerv'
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
          ' ( ( ( ( ( (SUM( INVERTI.KAPACITETA ) - SUM( INVERTI.REZERVIRANO' +
          ' ))  -  ( (SUM( INVERTI.REZERVIRANO_M ) + SUM( INVERTI.REZERVIRA' +
          'NO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZI' +
          'SC  )) )  - SUM( INVERTI.POTRJENO ))  -  ( (SUM( INVERTI.POTRJEN' +
          'O_M ) + SUM( INVERTI.POTRJENO_Z ))  / SUM(  TIP_PROSTOR.ST_LEZIS' +
          'C + TIP_PROSTOR.ST_POM_LEZISC  )) )  - SUM( INVERTI.ZASEDENO )) ' +
          ' -  ( (SUM( INVERTI.ZASEDENO_M ) + SUM( INVERTI.ZASEDENO_Z ))  /' +
          ' SUM(  TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC  )) ) '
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
    Top = 74
  end
  object dqInvertiLeto: TDecisionQuery
    ConnectionName = 'DBRECEPC'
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
        Fieldname = 'Rezervirano'
        Name = 'Rezervirano'
        DerivedFrom = -1
        DimensionType = dimUnknown
        BinType = binNone
        ValueCount = -1
        Active = False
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
        Active = False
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
        Active = False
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
        Active = False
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
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Potrjeno,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZasedPot,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZasRezPot,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      
        '( SUM(KAPACITETA) - SUM(REZERVIRANO) - SUM(POTRJENO) - SUM(ZASED' +
        'ENO) -'
      
        '  ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(TIP_PROSTOR.ST_LE' +
        'ZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROSTOR.ST_LEZISC+T' +
        'IP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROSTOR.ST_LEZISC+T' +
        'IP_PROSTOR.ST_POM_LEZISC)) ) Prosto'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:0 AND INVERTI.' +
        'DATUM <=:1 AND INVERTI.OBRAT_ID = :2 AND'
      '      INVERTI.TIP_PROSTOR_ID = :3'
      'GROUP BY DATUM')
    Params.Data = {
      010004000130000000000131000B0800000098D6DCA6CC420001013200030400
      020000000001013300030400010000000001}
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
        Fieldname = 'POTRJENO'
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
        Fieldname = 'ZASEDPOT'
        Name = 'Zasedeno+potrjeno'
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
        Name = 'Zased+Rezerv+Potrjeno'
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
        Fieldname = 'PROSTO'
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
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Rezervirano,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Zasedeno,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Potrjeno,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZasedPot,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZasRezPot,'
      '( SUM(KAPACITETA) ) Kapaciteta,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) Prosto'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:0 AND INVERTI.' +
        'DATUM <=:1 AND INVERTI.OBRAT_ID = :2 AND'
      '      INVERTI.TIP_PROSTOR_ID = :3'
      'GROUP BY DATUM')
    Params.Data = {
      010004000130000B080000005EE912A7CC4200010131000B0800000016361DA7
      CC420001013200030400020000000001013300030400020000000001}
    Left = 268
    Top = 24
    object sqlInvertiTipDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlInvertiTipREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipZASEDENO: TFloatField
      FieldName = 'ZASEDENO'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipPOTRJENO: TFloatField
      FieldName = 'POTRJENO'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipZASEDPOT: TFloatField
      FieldName = 'ZASEDPOT'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipZASREZPOT: TFloatField
      FieldName = 'ZASREZPOT'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

      DisplayFormat = '0.##'
    end
    object sqlInvertiTipPROSTO: TFloatField
      FieldName = 'PROSTO'

      DisplayFormat = '0.##'
    end
  end
  object dsInveriTip: TDataSource
    DataSet = sqlInvertiTip
    Left = 268
    Top = 72
  end
end
