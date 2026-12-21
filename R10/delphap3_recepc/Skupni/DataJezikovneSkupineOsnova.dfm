inherited dmJezikovneSkupineOsnova: TdmJezikovneSkupineOsnova
  object tblJezikovneSkupine: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'JEZIKOVNA_SKUPINA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 48
    object tblJezikovneSkupineJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object tblJezikovneSkupineNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
end
