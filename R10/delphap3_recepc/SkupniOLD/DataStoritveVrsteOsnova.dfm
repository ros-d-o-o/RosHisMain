inherited dmStoritveVrsteOsnova: TdmStoritveVrsteOsnova
  Left = 198
  Top = 370
  object tblStoritveVrste: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'VRSTA_STORITVE'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 56
    Top = 40
    object tblStoritveVrsteVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblStoritveVrsteNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
end
