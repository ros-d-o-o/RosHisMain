object dmPopusti: TdmPopusti
  Left = 588
  Top = 161
  Height = 233
  Width = 215
  object dqPopusti: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT POPUST_ID, DATUM, SUM( ZNESEK )'
      'FROM SINT_POPUSTI SINT_POPUSTI'
      'GROUP BY POPUST_ID, DATUM')
    Left = 48
    Top = 16
  end
  object dcPopusti: TDecisionCube
    DataSet = sqlPopusti
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'POPUST'
        BaseName = 'POPUST.NAZIV'
        Name = 'Vrsta popusta'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_POPUSTI.DATUM'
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
        BaseName = 'SINT_POPUSTI.ZNESEK'
        Name = 'ZNESEK'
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
        BaseName = 'STR_MESTO.NAZIV'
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
    Top = 64
  end
  object dsPopusti: TDecisionSource
    DecisionCube = dcPopusti
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 48
    Top = 120
    DimensionCount = 3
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
  object sqlPopusti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT POPUST.NAZIV as POPUST, SINT_POPUSTI.DATUM as DATUM,STR_M' +
        'ESTO.NAZIV as OBRAT,'
      '       SUM( SINT_POPUSTI.ZNESEK ) as ZNESEK'
      'FROM SINT_POPUSTI, POPUST, STR_MESTO'
      'WHERE SINT_POPUSTI.POPUST_ID = POPUST.POPUST_ID and'
      '      SINT_POPUSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      'GROUP BY POPUST.NAZIV, SINT_POPUSTI.DATUM, STR_MESTO.NAZIV'
      '')
    Params.Data = {
      01000200054461744F64000B080000007011C1AFCC42000105446174446F000B
      08000000D4500EB0CC420001}
    Left = 120
    Top = 16
    object sqlPopustiPOPUST: TStringField
      FieldName = 'POPUST'

      Size = 30
    end
    object sqlPopustiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlPopustiZNESEK: TFloatField
      FieldName = 'ZNESEK'

      DisplayFormat = '##,###,##0.00'
    end
    object sqlPopustiOBRAT: TStringField
      FieldName = 'OBRAT'

      Size = 30
    end
  end
end
