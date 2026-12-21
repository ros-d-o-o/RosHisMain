inherited dmCenikiSestaveVrsticeOsnova: TdmCenikiSestaveVrsticeOsnova
  object tblCenikiSestaveVrstice: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'CENIK_SESTAV_VR'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 48
    object tblCenikiSestaveVrsticeSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
    end
    object tblCenikiSestaveVrsticeVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblCenikiSestaveVrsticeCENA: TFloatField
      FieldName = 'CENA'
    end
    object tblCenikiSestaveVrsticeCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
  end
end
