object dmDQGosti: TdmDQGosti
  OldCreateOrder = True
  Height = 150
  Width = 215
  object dqGosti: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TIP_GOST_ID, DRZAVA_ID, DATUM, SUM( STEV_PRIJAV ), COUNT(' +
        ' STEV_PRIJAV ), SUM( STEV_NOCITEV ), COUNT( STEV_NOCITEV ), COUN' +
        'T( * ) COUNTALL'
      'FROM "SINT_GOSTI" SINT_GOSTI'
      'GROUP BY TIP_GOST_ID, DRZAVA_ID, DATUM')
    Left = 56
    Top = 16
  end
  object dcGosti: TDecisionCube
    DataSet = sqlGosti
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_GOST_ID'
        BaseName = 'TIP_GOST.NAZIV'
        Name = 'Tip gosta'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'DRZAVE_ID'
        BaseName = 'DRZAVA.OZNAKA'
        Name = 'Dr'#382'ava'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 9
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_GOSTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binMonth
        ValueCount = 1
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'OBRAT'
        BaseName = 'STR_MESTO.NAZIV'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'STEV_PRIJAV'
        BaseName = 'SINT_GOSTI.STEV_PRIJAV'
        Name = 'PRIJAVE'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'STEV_NOCITVE'
        BaseName = 'SINT_GOSTI.STEV_NOCITEV'
        Name = 'NO'#268'ITVE'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROGRAM_ID'
        Name = 'Tip programa'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROMET'
        Name = 'PROMET'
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
    Left = 56
    Top = 72
  end
  object dsGosti: TDecisionSource
    DecisionCube = dcGosti
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 112
    Top = 72
    DimensionCount = 5
    SummaryCount = 3
    CurrentSummary = 1
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      0
      2
      -1
      2
      2
      0
      1
      -1
      2
      0
      -1
      1
      -1
      2
      1
      -1
      2
      -1
      2
      1
      0)
  end
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TIP_GOST.NAZIV as TIP_GOST_ID, TIP_PROGRAM.NAZIV as TIP_P' +
        'ROGRAM_ID,'
      
        '       DRZAVA.OZNAKA as DRZAVE_ID,DATUM, STR_MESTO.NAZIV as OBRA' +
        'T,'
      
        '       SUM( STEV_PRIJAV ) STEV_PRIJAV, SUM( STEV_NOCITEV ) STEV_' +
        'NOCITVE,'
      '       SUM( PROMET_H+PROMET_D+PROMET_Z+PROMET_T ) PROMET'
      'FROM SINT_GOSTI, TIP_GOST, TIP_PROGRAM, DRZAVA, STR_MESTO'
      'WHERE SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID and'
      '      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      
        'GROUP BY TIP_GOST.NAZIV, TIP_PROGRAM.NAZIV, DRZAVA.OZNAKA, DATUM' +
        ', STR_MESTO.NAZIV')
    Left = 120
    Top = 16
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36892d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36922d
      end>
    object sqlGostiTIP_GOST_ID: TStringField
      FieldName = 'TIP_GOST_ID'

      Size = 30
    end
    object sqlGostiDRZAVE_ID: TStringField
      FieldName = 'DRZAVE_ID'

      Size = 5
    end
    object sqlGostiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlGostiOBRAT: TStringField
      FieldName = 'OBRAT'

      Size = 30
    end
    object sqlGostiSTEV_PRIJAV: TFloatField
      FieldName = 'STEV_PRIJAV'

    end
    object sqlGostiSTEV_NOCITVE: TFloatField
      FieldName = 'STEV_NOCITVE'

    end
    object sqlGostiTIP_PROGRAM_ID: TStringField
      FieldName = 'TIP_PROGRAM_ID'
      Size = 30
    end
    object sqlGostiPROMET: TFloatField
      FieldName = 'PROMET'
      DisplayFormat = '##,###,##0.00'
    end
  end
end
