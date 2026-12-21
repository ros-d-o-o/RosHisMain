inherited dmDrzaveOsnova: TdmDrzaveOsnova
  Left = 468
  Top = 349
  object tblDrzave: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'DRZAVA_ID'
    TableName = 'DRZAVA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 32
    object tblDrzaveDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Required = True
    end
    object tblDrzaveOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblDrzaveNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblDrzavePRIVZET_JEZIK_SK: TFloatField
      FieldName = 'PRIVZET_JEZIK_SK'
    end
    object tblDrzaveVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
  end
end
