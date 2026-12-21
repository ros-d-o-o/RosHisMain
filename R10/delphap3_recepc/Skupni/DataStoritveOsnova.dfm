inherited dmStoritveOsnova: TdmStoritveOsnova
  object tblStoritve: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'STORITEV'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 64
    Top = 32
    object tblStoritveVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblStoritveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblStoritveNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblStoritveTIP_OBROK: TStringField
      FieldName = 'TIP_OBROK'
      Size = 1
    end
    object tblStoritveZZZS_ID: TFloatField
      FieldName = 'ZZZS_ID'
    end
    object tblStoritveCAS_NORM: TFloatField
      FieldName = 'CAS_NORM'
    end
    object tblStoritveVEZNASIFRA_ID: TStringField
      FieldName = 'VEZNASIFRA_ID'
      Size = 15
    end
    object tblStoritveKONTO_ID: TFloatField
      FieldName = 'KONTO_ID'
    end
    object tblStoritveSTS_AKT: TStringField
      FieldName = 'STS_AKT'
      Size = 1
    end
    object tblStoritveMAX_POPUST: TFloatField
      FieldName = 'MAX_POPUST'
    end
    object tblStoritvePLANSKA_CENA: TFloatField
      FieldName = 'PLANSKA_CENA'
    end
    object tblStoritveMINIMALNACENA: TFloatField
      FieldName = 'MINIMALNACENA'
    end
  end
end
