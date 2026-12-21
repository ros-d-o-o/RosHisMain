object dmDQStoritve: TdmDQStoritve
  OldCreateOrder = True
  Height = 275
  Width = 228
  object dcStoritve: TDecisionCube
    DataSet = sqlStoritve
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'VRSTA_STORITVE'
        BaseName = 'SINT_STORITVE.VRSTA_STORITVE'
        Name = 'Vrsta storitve'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 5
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'STORITEV_ID'
        BaseName = 'SINT_STORITVE.STORITEV_ID'
        Name = #352'ifra storitve'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 86
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_STORITVE.DATUM'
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
        Fieldname = 'KOLICINA'
        BaseName = 'SINT_STORITVE.KOLICINA'
        Name = 'KOLI'#268'INA'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZNESEK'
        BaseName = 'SINT_STORITVE.ZNESEK'
        Name = 'PROMET'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNTALL'
        BaseName = '*'
        Name = 'COUNTALL'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftUnknown
        Fieldname = 'Average of SINT_STORITVE.KOLICINA'
        BaseName = 'SINT_STORITVE.KOLICINA'
        Name = '***'
        DerivedFrom = 4
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftUnknown
        Fieldname = 'Average of SINT_STORITVE.ZNESEK'
        BaseName = 'SINT_STORITVE.ZNESEK'
        Name = 'POVPRE'#268'NA CENA'
        DerivedFrom = 5
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 15
    MaxCells = 0
    Left = 124
    Top = 68
  end
  object dqStoritve: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT VRSTA_STORITVE, STORITEV_ID, DATUM, SUM( KOLICINA ), COUN' +
        'T( KOLICINA ), SUM( CENA ), COUNT( CENA ), SUM( ZNESEK ), COUNT(' +
        ' * ) COUNTALL'
      'FROM "SINT_STORITVE" SINT_STORITVE'
      'GROUP BY VRSTA_STORITVE, STORITEV_ID, DATUM')
    Left = 124
    Top = 8
  end
  object dsStoritveDQ: TDecisionSource
    DecisionCube = dcStoritve
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 124
    Top = 124
    DimensionCount = 4
    SummaryCount = 5
    CurrentSummary = 1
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
      -1
      1
      -1
      2
      2
      -1)
  end
  object dqStoritve1: TDecisionQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT DOMACI_TUJ, VRSTA_STORITVE, DATUM, SUM( KOLICINA ), COUNT' +
        '( KOLICINA ), SUM( CENA ), COUNT( CENA ), SUM( ZNESEK ), COUNT( ' +
        '* ) COUNTALL'
      'FROM SINT_STORITVE SINT_STORITVE'
      'GROUP BY DOMACI_TUJ, VRSTA_STORITVE, DATUM')
    Left = 40
    Top = 8
  end
  object dcStoritve1: TDecisionCube
    DataSet = sqlStoritve1
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'DOMACI_TUJ'
        BaseName = 'SINT_STORITVE.DOMACI_TUJ'
        Name = 'Doma'#269'i / tuji'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'VRSTA_STORITVE'
        BaseName = 'SINT_STORITVE.VRSTA_STORITVE'
        Name = 'Vrsta storitve'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 5
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_STORITVE.DATUM'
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
        BaseName = 'SINT_STORITVE.OBRAT_ID'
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
        Fieldname = 'KOLICINA'
        BaseName = 'SINT_STORITVE.KOLICINA'
        Name = 'KOLI'#268'INA'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'ZNESEK'
        BaseName = 'SINT_STORITVE.ZNESEK'
        Name = 'PROMET'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'COUNTALL'
        Name = 'COUNTALL'
        DerivedFrom = -1
        DimensionType = dimCount
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftUnknown
        Fieldname = 'Average of SINT_STORITVE.ZNESEK'
        BaseName = 'SINT_STORITVE.ZNESEK'
        Name = 'POVPRE'#268'NA CENA'
        DerivedFrom = 5
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftUnknown
        Fieldname = 'Average of SINT_STORITVE.KOLICINA'
        BaseName = 'SINT_STORITVE.KOLICINA'
        Name = '***'
        DerivedFrom = 4
        DimensionType = dimAverage
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 5
    MaxSummaries = 10
    MaxCells = 0
    Left = 40
    Top = 72
  end
  object dsStoritveDQ1: TDecisionSource
    DecisionCube = dcStoritve1
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 44
    Top = 128
    DimensionCount = 4
    SummaryCount = 5
    CurrentSummary = 1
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
  object sqlStoritve1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DECODE(DOMACI_TUJ,0,'#39'doma'#269'i'#39','#39'tuji'#39') as DOMACI_TUJ,'
      
        '       TO_CHAR(SINT_STORITVE.VRSTA_STORITVE)||'#39'-'#39'||VRSTA_STORITV' +
        'E.NAZIV as VRSTA_STORITVE,'
      '       DATUM,STR_MESTO.NAZIV as OBRAT,'
      '       SUM( KOLICINA ) KOLICINA, SUM( ZNESEK ) ZNESEK,'
      '       SUM( KOLICINA ) COUNTALL'
      'FROM SINT_STORITVE,VRSTA_STORITVE,STR_MESTO'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE and'
      '      SINT_STORITVE.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      'GROUP BY DECODE(DOMACI_TUJ,0,'#39'doma'#269'i'#39','#39'tuji'#39'),'
      
        '         TO_CHAR(SINT_STORITVE.VRSTA_STORITVE)||'#39'-'#39'||VRSTA_STORI' +
        'TVE.NAZIV,'
      '         SINT_STORITVE.DATUM,STR_MESTO.NAZIV'
      '')
    Left = 48
    Top = 184
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36892d
      end>
    object sqlStoritve1DOMACI_TUJ: TStringField
      FieldName = 'DOMACI_TUJ'
      Size = 6
    end
    object sqlStoritve1VRSTA_STORITVE: TStringField
      FieldName = 'VRSTA_STORITVE'
      Size = 71
    end
    object sqlStoritve1DATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlStoritve1OBRAT: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlStoritve1KOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritve1ZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritve1COUNTALL: TFloatField
      DisplayLabel = '** countall'
      FieldName = 'COUNTALL'
      Visible = False
    end
  end
  object sqlStoritve: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TO_CHAR(SINT_STORITVE.VRSTA_STORITVE)||'#39'-'#39'||VRSTA_STORITV' +
        'E.NAZIV as VRSTA_STORITVE,'
      '       STORITEV_ID, DATUM,STR_MESTO.NAZIV as OBRAT,'
      '       SUM( KOLICINA ) KOLICINA, SUM( ZNESEK ) ZNESEK,'
      '       SUM( KOLICINA ) COUNTALL'
      'FROM SINT_STORITVE,VRSTA_STORITVE,STR_MESTO'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORIT' +
        'VE and'
      '      SINT_STORITVE.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM >= :DatOd and'
      '      DATUM <= :DatDo'
      
        'GROUP BY TO_CHAR(SINT_STORITVE.VRSTA_STORITVE)||'#39'-'#39'||VRSTA_STORI' +
        'TVE.NAZIV,'
      '         STORITEV_ID, DATUM, STR_MESTO.NAZIV'
      '')
    Left = 128
    Top = 184
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36892d
      end>
    object sqlStoritveVRSTA_STORITVE: TStringField
      FieldName = 'VRSTA_STORITVE'
      Size = 71
    end
    object sqlStoritveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritveDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlStoritveOBRAT: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlStoritveKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveCOUNTALL: TFloatField
      DisplayLabel = '** countall'
      FieldName = 'COUNTALL'
      Visible = False
    end
  end
end
