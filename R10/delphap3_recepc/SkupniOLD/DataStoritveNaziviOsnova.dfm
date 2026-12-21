inherited dmStoritveNaziviOsnova: TdmStoritveNaziviOsnova
  Left = 502
  Top = 184
  object tblStoritveNazivi: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'STORITEV_NAZIVI'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 56
    Top = 56
    object tblStoritveNaziviJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object tblStoritveNaziviVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblStoritveNaziviSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblStoritveNaziviNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
end
