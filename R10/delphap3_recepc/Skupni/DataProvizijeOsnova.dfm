inherited dmProvizijeOsnova: TdmProvizijeOsnova
  Left = 412
  Top = 360
  object tblProvizije: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'PROVIZIJA_ID'
    TableName = 'PROVIZIJA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblProvizijeNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblProvizijePROVIZIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PROVIZIJA_ID'
    end
    object tblProvizijeODSTOTEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'
    end
    object tblProvizijeZNESEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ZNESEK'
    end
  end
end
