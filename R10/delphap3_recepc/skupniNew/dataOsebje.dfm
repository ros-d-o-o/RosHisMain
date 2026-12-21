inherited dmOsebje: TdmOsebje
  Left = 354
  Top = 195
  Width = 265
  object sqlOsebje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  * FROM OSEBJE '
      'ORDER BY NAZIV')
    Left = 192
    Top = 24
  end
  object ProviderOsebje: TProvider
    DataSet = sqlOsebje
    Left = 136
    Top = 24
  end
  object tblOsebje: TwwClientDataSet
    ProviderName = 'ProviderOsebje'
    AfterPost = tblOsebjeAfterPost
    AfterDelete = tblOsebjeAfterPost
    OnNewRecord = tblOsebjeNewRecord
    OnReconcileError = tblOsebjeReconcileError
    ValidateWithMask = True
    Left = 24
    Top = 24
    object tblOsebjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblOsebjeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblOsebjeNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblOsebjeNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblOsebjeNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblOsebjeFUNKCIJA: TFloatField
      FieldName = 'FUNKCIJA'
    end
    object tblOsebjeSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblOsebjeKAD_NORMATIV: TStringField
      FieldName = 'KAD_NORMATIV'
      Size = 5
    end
    object tblOsebjeREG_ST_ZDRAVNIK: TFloatField
      FieldName = 'REG_ST_ZDRAVNIK'
    end
    object tblOsebjeSIS_KONTO: TStringField
      FieldName = 'SIS_KONTO'
    end
    object tblOsebjeKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
    object tblOsebjeUPORABNISKO_IME: TStringField
      FieldName = 'UPORABNISKO_IME'
      Size = 10
    end
    object tblOsebjeGESLO: TStringField
      FieldName = 'GESLO'
      Size = 10
    end
    object tblOsebjePRIORITETA: TFloatField
      FieldName = 'PRIORITETA'
    end
    object tblOsebjePRIVILEGIJI: TStringField
      FieldName = 'PRIVILEGIJI'
      Size = 40
    end
  end
  object dsOsebje: TwwDataSource
    DataSet = tblOsebje
    Left = 72
    Top = 32
  end
end
