inherited dmOsebjeOsnova: TdmOsebjeOsnova
  Left = 537
  Top = 136
  object tblOsebje: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'OSEBA_ID'
    TableName = 'OSEBJE'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 48
    object tblOsebjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Required = True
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
  object sqlosebje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select oseba_id,naziv,reg_st_zdravnik'
      'from osebje where oseba_id=:stosebe')
    Params.Data = {010001000773746F7365626500030400000000000000}
    ValidateWithMask = True
    Left = 136
    Top = 32
    object sqlosebjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

    end
    object sqlosebjeNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlosebjeREG_ST_ZDRAVNIK: TFloatField
      FieldName = 'REG_ST_ZDRAVNIK'

    end
  end
end
