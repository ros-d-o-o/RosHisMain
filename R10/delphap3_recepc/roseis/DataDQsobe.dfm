object dmSobe: TdmSobe
  Left = 477
  Top = 227
  Height = 230
  Width = 215
  object dqSobe: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT DATUM, KATEGORIJA_ID, SUM( ZASEDENE_SOBE ), COUNT( ZASEDE' +
        'NE_SOBE ), COUNT( * ) COUNTALL'
      'FROM "SINT_SOBE" SINT_SOBE'
      'GROUP BY DATUM, KATEGORIJA_ID')
    Left = 48
    Top = 8
  end
  object dcSobe: TDecisionCube
    DataSet = sqlSobe
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROSTORA'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 5
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'KATEGORIJA'
        Name = 'Kategorija'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_SOBE.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binMonth
        ValueCount = 8
        Active = True
        StartValue = 35431.000000000000000000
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
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZASEDENE_SOBE'
        Name = 'ZASEDENE SOBE'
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
    Left = 48
    Top = 56
  end
  object dsSobe: TDecisionSource
    DecisionCube = dcSobe
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 48
    Top = 104
    DimensionCount = 4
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
      -1
      1
      -1
      2
      1
      0
      1
      -1
      2
      2
      -1)
  end
  object sqlSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TO_CHAR(TIP_PROSTOR.TIP_PROSTOR_ID)||'#39'-'#39'||TIP_PROSTOR.NAZ' +
        'IV as TIP_PROSTORA,'
      '       KATEGORIJA.NAZIV as KATEGORIJA,'
      '       DATUM, STR_MESTO.NAZIV as OBRAT,'
      '       SUM( ZASEDENE_SOBE ) ZASEDENE_SOBE'
      'FROM SINT_SOBE,TIP_PROSTOR,KATEGORIJA,STR_MESTO'
      'WHERE SINT_SOBE.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 and'
      '      SINT_SOBE.KATEGORIJA_ID=KATEGORIJA.KATEGORIJA_ID and'
      '      SINT_SOBE.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      
        'GROUP BY TO_CHAR(TIP_PROSTOR.TIP_PROSTOR_ID)||'#39'-'#39'||TIP_PROSTOR.N' +
        'AZIV,'
      '         KATEGORIJA.NAZIV,DATUM, STR_MESTO.NAZIV'
      '')
    Params.Data = {
      01000200054461744F64000B080000007011C1AFCC42000105446174446F000B
      08000000347D6FB3CC420001}
    Left = 48
    Top = 152
    object sqlSobeTIP_PROSTORA: TStringField
      FieldName = 'TIP_PROSTORA'
      Size = 71
    end
    object sqlSobeKATEGORIJA: TStringField
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object sqlSobeDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlSobeOBRAT: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlSobeZASEDENE_SOBE: TFloatField
      FieldName = 'ZASEDENE_SOBE'
    end
  end
  object dcNocitve: TDecisionCube
    DataSet = sqlNocitve
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROSTORA'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 6
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'KATEGORIJA'
        Name = 'Kategorija'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_SOBE.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binMonth
        ValueCount = 8
        Active = True
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'OBRAT'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'STEV_NOCITVE'
        Name = '`TEVILO NOITEV'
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
    Left = 128
    Top = 56
  end
  object dsNocitve: TDecisionSource
    DecisionCube = dcNocitve
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 128
    Top = 104
    DimensionCount = 4
    SummaryCount = 1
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
      0
      1
      -1
      2
      2
      0)
  end
  object sqlNocitve: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TO_CHAR(TIP_PROSTOR.TIP_PROSTOR_ID)||'#39'-'#39'||TIP_PROSTOR.NAZ' +
        'IV as TIP_PROSTORA,'
      '       KATEGORIJA.NAZIV as KATEGORIJA,'
      '       DATUM, STR_MESTO.NAZIV as OBRAT,'
      '       SUM( STEV_NOCITEV ) STEV_NOCITVE'
      'FROM SINT_GOSTI,TIP_PROSTOR,KATEGORIJA,STR_MESTO'
      'WHERE SINT_GOSTI.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 and'
      '      SINT_GOSTI.KATEGORIJA_ID=KATEGORIJA.KATEGORIJA_ID and'
      '      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      
        'GROUP BY TO_CHAR(TIP_PROSTOR.TIP_PROSTOR_ID)||'#39'-'#39'||TIP_PROSTOR.N' +
        'AZIV,'
      '         KATEGORIJA.NAZIV,DATUM, STR_MESTO.NAZIV'
      '')
    Params.Data = {
      01000200054461744F64000B080000007011C1AFCC42000105446174446F000B
      08000000347D6FB3CC420001}
    Left = 128
    Top = 152
    object StringField1: TStringField
      FieldName = 'TIP_PROSTORA'
      Size = 71
    end
    object StringField2: TStringField
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM'
    end
    object StringField3: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlNocitveSTEV_NOCITVE: TFloatField
      FieldName = 'STEV_NOCITVE'
    end
  end
end
