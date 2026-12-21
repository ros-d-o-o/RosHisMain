object dmPrenos: TdmPrenos
  OnCreate = dmPrenosCreate
  Left = 311
  Top = 158
  Height = 150
  Width = 215
  object tblPartnerji: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'PARTNER'
    Left = 20
    Top = 8
    object tblPartnerjiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblPartnerjiOCE_PARTNER_ID: TFloatField
      FieldName = 'OCE_PARTNER_ID'
    end
    object tblPartnerjiTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
    object tblPartnerjiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblPartnerjiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerjiPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerjiNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerjiDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblPartnerjiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblPartnerjiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblPartnerjiZZZS_OE_IZP: TStringField
      FieldName = 'ZZZS_OE_IZP'
      Size = 5
    end
    object tblPartnerjiTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblPartnerjiFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblPartnerjiKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerjiZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 22
    end
    object tblPartnerjiSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 22
    end
    object tblPartnerjiRABAT: TFloatField
      FieldName = 'RABAT'
    end
    object tblPartnerjiNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerjiPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerjiKLAVZULA: TFloatField
      FieldName = 'KLAVZULA'
    end
    object tblPartnerjiKONTO_DOB: TStringField
      FieldName = 'KONTO_DOB'
      Size = 8
    end
    object tblPartnerjiKONTO_KUP: TStringField
      FieldName = 'KONTO_KUP'
      Size = 8
    end
    object tblPartnerjiVRS_PROMET_DOB: TFloatField
      FieldName = 'VRS_PROMET_DOB'
    end
    object tblPartnerjiVRS_PROMET_KUP: TFloatField
      FieldName = 'VRS_PROMET_KUP'
    end
    object tblPartnerjiDOB_ROK_PLA: TFloatField
      FieldName = 'DOB_ROK_PLA'
    end
    object tblPartnerjiKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object tblPartnerjiEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblPartnerjiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 80
    end
    object tblPartnerjiNAZIVMEMO: TStringField
      FieldName = 'NAZIVMEMO'
      Size = 240
    end
  end
  object dsPartnerji: TDataSource
    DataSet = tblPartnerji
    Left = 108
    Top = 12
  end
  object tblGost: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'GOST'
    Left = 24
    Top = 68
    object tblGostGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
    end
    object tblGostTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Required = True
      Size = 1
    end
    object tblGostSTALNOST: TStringField
      FieldName = 'STALNOST'
      Required = True
      Size = 1
    end
    object tblGostNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblGostSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGostDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object tblGostEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object tblGostKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 30
    end
    object tblGostNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblGostNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblGostDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblGostPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Size = 40
    end
    object tblGostPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object tblGostDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object tblGostSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
    end
    object tblGostSTAN: TFloatField
      FieldName = 'STAN'
    end
    object tblGostTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object tblGostID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object tblGostIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object tblGostDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object tblGostDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object tblGostSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object tblGostINTERES: TFloatField
      FieldName = 'INTERES'
    end
    object tblGostOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblGostSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
  end
  object dsGost: TDataSource
    DataSet = tblGost
    Left = 108
    Top = 64
  end
end
