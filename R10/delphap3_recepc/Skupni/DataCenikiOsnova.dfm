inherited dmCenikiOsnova: TdmCenikiOsnova
  Left = 539
  Top = 113
  object tblCeniki: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'CENIK'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblCenikiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblCenikiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblCenikiDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object tblCenikiVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblCenikiSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblCenikiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblCenikiDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
    object tblCenikiCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
  end
end
