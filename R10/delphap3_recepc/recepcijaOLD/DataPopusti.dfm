object dmPopusti: TdmPopusti
  OnCreate = dmPopustiCreate
  Left = 201
  Top = 109
  Height = 159
  Width = 215
  object tblPopusti: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'POPUST'
    Left = 36
    Top = 20
    object tblPopustiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblPopustiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblPopustiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object tblPopustiZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
  end
  object dsPopusti: TDataSource
    DataSet = tblPopusti
    Left = 120
    Top = 20
  end
  object tblPopustiLookup: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'POPUST'
    Left = 36
    Top = 76
    object tblPopustiLookupPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblPopustiLookupNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblPopustiLookupODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object tblPopustiLookupZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
  end
end
