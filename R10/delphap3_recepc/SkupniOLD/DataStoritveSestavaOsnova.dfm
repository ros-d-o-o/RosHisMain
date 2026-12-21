inherited dmStoritveSestavaOsnova: TdmStoritveSestavaOsnova
  Left = 269
  Top = 246
  object tblStoritveSestava: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'SES_STORITEV'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 40
    object tblStoritveSestavaSES_VRSTA_STORITVE: TFloatField
      FieldName = 'SES_VRSTA_STORITVE'
    end
    object tblStoritveSestavaSES_STORITEV_ID: TFloatField
      FieldName = 'SES_STORITEV_ID'
    end
    object tblStoritveSestavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblStoritveSestavaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblStoritveSestavaKOL: TFloatField
      FieldName = 'KOL'
    end
    object tblStoritveSestavaEM: TStringField
      FieldName = 'EM'
      Size = 4
    end
    object tblStoritveSestavaIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
  end
end
