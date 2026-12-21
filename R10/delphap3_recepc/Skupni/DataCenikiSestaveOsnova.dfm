inherited dmCenikiSestaveOsnova: TdmCenikiSestaveOsnova
  object tblCenikiSestave: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'CENIK_SEST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 40
    object tblCenikiSestaveCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object tblCenikiSestaveVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblCenikiSestaveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblCenikiSestaveKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object tblCenikiSestaveIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object tblCenikiSestaveSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
    end
  end
end
