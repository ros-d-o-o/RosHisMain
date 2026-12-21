inherited dmMetodeOsnova: TdmMetodeOsnova
  Left = 301
  Top = 333
  object tblMetode: TwwTable
    ConnectionName = 'GASTRO'
    TableName = 'METODE'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 64
    Top = 40
    object tblMetodeMETODA_ID: TFloatField
      FieldName = 'METODA_ID'
    end
    object tblMetodeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
end
