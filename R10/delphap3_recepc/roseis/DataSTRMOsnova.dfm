inherited dmSTRMOsnova: TdmSTRMOsnova
  object tblSTRM: TFDTable
    Active = True
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'STR_MESTO_ID'
    TableName = 'STR_MESTO'
    Left = 60
    Top = 44
    object tblSTRMSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
      Required = True
    end
    object tblSTRMOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
    end
    object tblSTRMTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
    end
    object tblSTRMNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblSTRMPOD_NAZIV: TStringField
      FieldName = 'POD_NAZIV'
      Size = 30
    end
    object tblSTRMNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblSTRMNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblSTRMNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblSTRMTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblSTRMFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblSTRMKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object tblSTRMDIREKTOR: TStringField
      FieldName = 'DIREKTOR'
      Size = 30
    end
    object tblSTRMZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 30
    end
    object tblSTRMSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 30
    end
    object tblSTRMKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
    object tblSTRMBPIZD_ID: TFloatField
      FieldName = 'BPIZD_ID'
    end
    object tblSTRMOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
  end
end
