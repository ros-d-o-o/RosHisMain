inherited dmPopustiOsnova: TdmPopustiOsnova
  Left = 417
  Top = 424
  object tblPopusti: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'POPUST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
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
end
