inherited dmPartnerji: TdmPartnerji
  Left = 231
  Top = 250
  Width = 380
  object sqlPartner: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM PARTNER'
      'ORDER BY NAZIV')
    Left = 288
    Top = 32
  end
  object ProviderPartner: TProvider
    DataSet = sqlPartner
    Left = 200
    Top = 32
  end
  object dsPartner: TwwDataSource
    DataSet = tblPartnerji
    Left = 120
    Top = 32
  end
  object tblPartnerji: TwwClientDataSet
    ProviderName = 'ProviderPartner'
    AfterPost = tblPartnerjiAfterPost
    OnNewRecord = tblPartnerjiNewRecord
    OnReconcileError = tblPartnerjiReconcileError
    ValidateWithMask = True
    Left = 40
    Top = 32
    object tblPartnerjiPARTNER_ID: TFloatField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER_ID'
    end
    object tblPartnerjiOCE_PARTNER_ID: TFloatField
      DisplayLabel = 'Oce partner'
      FieldName = 'OCE_PARTNER_ID'
    end
    object tblPartnerjiTIP_PARTNER: TFloatField
      DisplayLabel = 'Tip'
      FieldName = 'TIP_PARTNER'
    end
    object tblPartnerjiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblPartnerjiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerjiPOSTA_ID: TStringField
      DisplayLabel = 'Posta'
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerjiNazivPoste: TStringField
      FieldName = 'Naziv Poste'
      LookupDataSet = dmPoste.tblPoste
      LookupKeyFields = 'POSTA_ID'
      LookupResultField = 'NAZIVPOSTA'
      KeyFields = 'POSTA_ID'
      Size = 40
      Lookup = True
    end
    object tblPartnerjiNAZIVPOSTA: TStringField
      DisplayLabel = 'Naziv poate'
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerjiDAVCNASTEVILKA: TFloatField
      DisplayLabel = 'Davna at.'
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblPartnerjiDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr~ava'
      FieldName = 'DRZAVA_ID'
    end
    object tblPartnerjiOBCINA_ID: TFloatField
      DisplayLabel = 'Obina'
      FieldName = 'OBCINA_ID'
    end
    object tblPartnerjiZZZS_OE_IZP: TStringField
      DisplayLabel = 'ZZZS OE'
      FieldName = 'ZZZS_OE_IZP'
      Size = 5
    end
    object tblPartnerjiTEL: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'TEL'
      Size = 15
    end
    object tblPartnerjiFAX: TStringField
      DisplayLabel = 'TeleFax'
      FieldName = 'FAX'
      Size = 15
    end
    object tblPartnerjiKON_OSEBA: TStringField
      DisplayLabel = 'Kontaktna oseba'
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerjiZIRO: TStringField
      DisplayLabel = '}iro'
      FieldName = 'ZIRO'
      EditMask = '#####-###-###-#########'
      Size = 22
    end
    object tblPartnerjiSKLIC: TStringField
      DisplayLabel = 'Sklic na at.'
      FieldName = 'SKLIC'
      Size = 22
    end
    object tblPartnerjiRABAT: TFloatField
      DisplayLabel = 'Rabat'
      FieldName = 'RABAT'
    end
    object tblPartnerjiNAC_OBRACUN: TFloatField
      DisplayLabel = 'Nain obrauna'
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerjiPROVIZIJA: TFloatField
      DisplayLabel = 'Provizija'
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerjiKLAVZULA: TFloatField
      DisplayLabel = 'Klavzula'
      FieldName = 'KLAVZULA'
    end
    object tblPartnerjiKONTO_DOB: TStringField
      DisplayLabel = 'Konto DOB'
      FieldName = 'KONTO_DOB'
      Size = 8
    end
    object tblPartnerjiKONTO_KUP: TStringField
      DisplayLabel = 'Konto KUP'
      FieldName = 'KONTO_KUP'
      Size = 8
    end
    object tblPartnerjiVRS_PROMET_DOB: TFloatField
      DisplayLabel = 'VP DOB'
      FieldName = 'VRS_PROMET_DOB'
    end
    object tblPartnerjiVRS_PROMET_KUP: TFloatField
      DisplayLabel = 'VP KUP'
      FieldName = 'VRS_PROMET_KUP'
    end
    object tblPartnerjiDOB_ROK_PLA: TFloatField
      DisplayLabel = 'Rok pla.'
      FieldName = 'DOB_ROK_PLA'
    end
    object tblPartnerjiKATEGORIJA_ID: TFloatField
      DisplayLabel = 'Kategorija'
      FieldName = 'KATEGORIJA_ID'
    end
    object tblPartnerjiEMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblPartnerjiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 80
    end
    object tblPartnerjiNAZIVMEMO: TStringField
      DisplayLabel = 'Dolgi Naziv'
      FieldName = 'NAZIVMEMO'
      Size = 240
    end
  end
end
