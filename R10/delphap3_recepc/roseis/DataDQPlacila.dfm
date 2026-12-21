object dmPlacila: TdmPlacila
  Left = 316
  Top = 147
  Height = 233
  Width = 215
  object dqPlacila: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TIP_PLACILO_ID, DATUM, SUM( ZNESEK ), SUM( NETO_ZNESEK ),' +
        ' COUNT( * ) COUNTALL'
      'FROM "SINT_PLACILA" SINT_PLACILA'
      'GROUP BY TIP_PLACILO_ID, DATUM')
    Left = 48
    Top = 16
  end
  object dcPlacila: TDecisionCube
    DataSet = sqlPlacila
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PLACILO_ID'
        BaseName = 'SINT_PLACILA.TIP_PLACILO_ID'
        Name = 'Plailno sredstvo'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 8
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_PLACILA.DATUM'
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
        FieldType = ftFloat
        Fieldname = 'ZNESEK'
        Name = 'ZNESEK'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'NETO_ZNESEK'
        Name = 'NETO_ZNESEK'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'OBRAT'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 48
    Top = 80
  end
  object dsPlacila: TDecisionSource
    DecisionCube = dcPlacila
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 128
    Top = 112
    DimensionCount = 3
    SummaryCount = 2
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      0
      1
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
  object sqlPlacila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT LPAD(SINT_PLACILA.TIP_PLACILO_ID,2)||'#39'-'#39'||PLACILO.TIP_PLA' +
        'CILO AS TIP_PLACILO_ID,'
      '       SINT_PLACILA.DATUM AS DATUM,'
      '       SUM( SINT_PLACILA.ZNESEK ) AS ZNESEK,'
      '       SUM( SINT_PLACILA.NETO_ZNESEK ) AS NETO_ZNESEK,'
      '       STR_MESTO.NAZIV as OBRAT'
      'FROM SINT_PLACILA,PLACILO,STR_MESTO'
      'WHERE SINT_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID and'
      '      SINT_PLACILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      
        'GROUP BY LPAD(SINT_PLACILA.TIP_PLACILO_ID,2)||'#39'-'#39'||PLACILO.TIP_P' +
        'LACILO,'
      '         SINT_PLACILA.DATUM,STR_MESTO.NAZIV')
    Params.Data = {
      01000200054461744F64000B080000007011C1AFCC42000105446174446F000B
      08000000D4500EB0CC420001}
    Left = 136
    Top = 16
    object sqlPlacilaTIP_PLACILO_ID: TStringField
      FieldName = 'TIP_PLACILO_ID'
      Size = 23
    end
    object sqlPlacilaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlPlacilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacilaNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacilaOBRAT: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
  end
end
