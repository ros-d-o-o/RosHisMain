inherited dmPartnerjiOsnova: TdmPartnerjiOsnova
  Left = 396
  Top = 298
  Height = 139
  Width = 329
  object tblPartnerji: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'PARTNER_ID'
    TableName = 'PARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = False
    Left = 52
    Top = 32
    object tblPartnerjiPARTNER_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
    end
    object tblPartnerjiTIP_PARTNER: TFloatField
      DisplayLabel = 'Tip Partnerja'
      DisplayWidth = 10
      FieldName = 'TIP_PARTNER'
    end
    object tblPartnerjiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblPartnerjiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 30
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerjiKON_OSEBA: TStringField
      DisplayWidth = 40
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerjiOCE_PARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OCE_PARTNER_ID'
    end
    object tblPartnerjiPOSTA_ID: TStringField
      DisplayWidth = 9
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerjiNAZIVPOSTA: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerjiDAVCNASTEVILKA: TFloatField
      DisplayWidth = 10
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblPartnerjiDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
    end
    object tblPartnerjiOBCINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBCINA_ID'
    end
    object tblPartnerjiZZZS_OE_IZP: TStringField
      DisplayWidth = 5
      FieldName = 'ZZZS_OE_IZP'
      Size = 5
    end
    object tblPartnerjiTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'
      Size = 15
    end
    object tblPartnerjiFAX: TStringField
      DisplayWidth = 15
      FieldName = 'FAX'
      Size = 15
    end
    object tblPartnerjiZIRO: TStringField
      DisplayWidth = 22
      FieldName = 'ZIRO'
      Size = 22
    end
    object tblPartnerjiSKLIC: TStringField
      DisplayWidth = 22
      FieldName = 'SKLIC'
      Size = 22
    end
    object tblPartnerjiRABAT: TFloatField
      DisplayWidth = 10
      FieldName = 'RABAT'
    end
    object tblPartnerjiNAC_OBRACUN: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerjiPROVIZIJA: TFloatField
      DisplayWidth = 10
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerjiKLAVZULA: TFloatField
      DisplayWidth = 10
      FieldName = 'KLAVZULA'
    end
    object tblPartnerjiKONTO_DOB: TStringField
      DisplayWidth = 8
      FieldName = 'KONTO_DOB'
      Size = 8
    end
    object tblPartnerjiKONTO_KUP: TStringField
      DisplayWidth = 8
      FieldName = 'KONTO_KUP'
      Size = 8
    end
    object tblPartnerjiVRS_PROMET_DOB: TFloatField
      DisplayWidth = 10
      FieldName = 'VRS_PROMET_DOB'
    end
    object tblPartnerjiVRS_PROMET_KUP: TFloatField
      DisplayWidth = 10
      FieldName = 'VRS_PROMET_KUP'
    end
    object tblPartnerjiDOB_ROK_PLA: TFloatField
      DisplayWidth = 10
      FieldName = 'DOB_ROK_PLA'
    end
    object tblPartnerjiKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
    end
    object tblPartnerjiEMAIL: TStringField
      DisplayWidth = 30
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblPartnerjiOPOMBA: TStringField
      DisplayWidth = 80
      FieldName = 'OPOMBA'
      Size = 80
    end
    object tblPartnerjiNAZIVMEMO: TStringField
      DisplayWidth = 240
      FieldName = 'NAZIVMEMO'
      Size = 240
    end
  end
  object tblPartnerjiLookup: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'PARTNER_ID'
    TableName = 'PARTNER'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 124
    Top = 32
    object tblPartnerjiLookupPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Required = True
    end
    object tblPartnerjiLookupNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 40
    end
    object tblPartnerjiLookupNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerjiLookupPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerjiLookupNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerjiLookupPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerjiLookupOCE_PARTNER_ID: TFloatField
      FieldName = 'OCE_PARTNER_ID'
    end
    object tblPartnerjiLookupTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
      Required = True
    end
    object tblPartnerjiLookupDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblPartnerjiLookupDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblPartnerjiLookupOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblPartnerjiLookupZZZS_OE_IZP: TStringField
      FieldName = 'ZZZS_OE_IZP'
      Size = 5
    end
    object tblPartnerjiLookupTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblPartnerjiLookupFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblPartnerjiLookupKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerjiLookupZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 22
    end
    object tblPartnerjiLookupSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 22
    end
    object tblPartnerjiLookupRABAT: TFloatField
      FieldName = 'RABAT'
    end
    object tblPartnerjiLookupNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerjiLookupKLAVZULA: TFloatField
      FieldName = 'KLAVZULA'
    end
    object tblPartnerjiLookupKONTO_DOB: TStringField
      FieldName = 'KONTO_DOB'
      Size = 8
    end
    object tblPartnerjiLookupKONTO_KUP: TStringField
      FieldName = 'KONTO_KUP'
      Size = 8
    end
    object tblPartnerjiLookupVRS_PROMET_DOB: TFloatField
      FieldName = 'VRS_PROMET_DOB'
    end
    object tblPartnerjiLookupVRS_PROMET_KUP: TFloatField
      FieldName = 'VRS_PROMET_KUP'
    end
    object tblPartnerjiLookupDOB_ROK_PLA: TFloatField
      FieldName = 'DOB_ROK_PLA'
    end
    object tblPartnerjiLookupKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object tblPartnerjiLookupEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblPartnerjiLookupOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 80
    end
    object tblPartnerjiLookupNAZIVMEMO: TStringField
      FieldName = 'NAZIVMEMO'
      Size = 240
    end
  end
end
