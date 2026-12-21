inherited dmKonti: TdmKonti
  Left = 224
  Top = 233
  Width = 387
  object providerKonti: TProvider
    DataSet = sqlKonti
    Left = 224
    Top = 40
  end
  object sqlKonti: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT  * FROM KONTI')
    Left = 312
    Top = 40
  end
  object dsKonti: TwwDataSource
    DataSet = tblKonti
    Left = 120
    Top = 40
  end
  object tblKonti: TwwClientDataSet
    ProviderName = 'providerKonti'
    AfterPost = tblKontiAfterPost
    AfterDelete = tblKontiAfterPost
    OnNewRecord = tblKontiNewRecord
    OnReconcileError = tblKontiReconcileError
    ValidateWithMask = True
    Left = 40
    Top = 40
    object tblKontiVRSTA_KOMITENTA: TFloatField
      FieldName = 'VRSTA_KOMITENTA'
    end
    object tblKontiPROTI_KONTO: TStringField
      FieldName = 'PROTI_KONTO'
      Size = 6
    end
    object tblKontiNAZIV_KONTO: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV_KONTO'
      Size = 48
    end
    object tblKontiKONTO_ID: TStringField
      DisplayLabel = 'Konto'
      FieldName = 'KONTO_ID'
      Size = 6
    end
    object tblKontiSALDAKONTI: TStringField
      DisplayLabel = 'SK'
      FieldName = 'SALDAKONTI'
      Size = 2
    end
    object tblKontiKONTROLA_STRM: TStringField
      DisplayLabel = 'SM'
      FieldName = 'KONTROLA_STRM'
      Size = 2
    end
    object tblKontiIZPIS_VIRMANA: TStringField
      DisplayLabel = 'VIR'
      FieldName = 'IZPIS_VIRMANA'
      Size = 2
    end
    object tblKontiBREME_DOBRO: TStringField
      DisplayLabel = 'B/D'
      FieldName = 'BREME_DOBRO'
      Size = 1
    end
    object tblKontiDEVIZNI_KONTO: TStringField
      DisplayLabel = 'DEV'
      FieldName = 'DEVIZNI_KONTO'
      Size = 2
    end
  end
end
