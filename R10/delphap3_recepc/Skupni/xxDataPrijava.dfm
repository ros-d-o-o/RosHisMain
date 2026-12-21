inherited dmPrijava: TdmPrijava
  Left = 414
  Top = 274
  object tblPrijava: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'OSEBA_ID'
    TableName = 'OSEBJE'
    Left = 72
    Top = 40
    object tblPrijavaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPrijavaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblPrijavaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPrijavaNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblPrijavaNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblPrijavaFUNKCIJA: TFloatField
      FieldName = 'FUNKCIJA'
    end
    object tblPrijavaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblPrijavaKAD_NORMATIV: TStringField
      FieldName = 'KAD_NORMATIV'
      Size = 5
    end
    object tblPrijavaREG_ST_ZDRAVNIK: TFloatField
      FieldName = 'REG_ST_ZDRAVNIK'
    end
    object tblPrijavaSIS_KONTO: TStringField
      FieldName = 'SIS_KONTO'
    end
    object tblPrijavaKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
    object tblPrijavaUPORABNISKO_IME: TStringField
      FieldName = 'UPORABNISKO_IME'
      Size = 10
    end
    object tblPrijavaGESLO: TStringField
      FieldName = 'GESLO'
      Size = 10
    end
    object tblPrijavaPRIORITETA: TFloatField
      FieldName = 'PRIORITETA'
    end
    object tblPrijavaPRIVILEGIJI: TStringField
      FieldName = 'PRIVILEGIJI'
      Size = 40
    end
  end
end
