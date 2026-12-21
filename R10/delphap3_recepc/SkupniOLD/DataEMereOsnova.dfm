inherited dmEMereOsnova: TdmEMereOsnova
  Left = 445
  Top = 241
  object tblEMere: TwwTable
    ConnectionName = 'GASTRO'
    TableName = 'EMEREDAT'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 88
    Top = 32
    object tblEMereEMERE_ID: TFloatField
      DisplayLabel = 'Em'
      FieldName = 'EMERE_ID'
    end
    object tblEMereENOTA_NAZIV: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'ENOTA_NAZIV'
      Size = 7
    end
    object tblEMereNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
    end
  end
end
