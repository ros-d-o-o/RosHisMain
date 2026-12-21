object dmStrMesta: TdmStrMesta
  OnCreate = DataModuleCreate
  Left = 43
  Top = 24
  Height = 150
  Width = 171
  object tblStrMesta: TFDTable
    Active = True
    OnNewRecord = tblStrMestaNewRecord
    ConnectionName = 'recepcija'
    TableName = 'str_mesto.db'
    Left = 25
    Top = 15
    object tblStrMestaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblStrMestaOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
    end
    object tblStrMestaTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
    end
    object tblStrMestaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblStrMestaPOD_NAZIV: TStringField
      FieldName = 'POD_NAZIV'
      Size = 30
    end
    object tblStrMestaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblStrMestaNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblStrMestaNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblStrMestaTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblStrMestaFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblStrMestaKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 30
    end
    object tblStrMestaDIREKTOR: TStringField
      FieldName = 'DIREKTOR'
      Size = 30
    end
    object tblStrMestaZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 30
    end
    object tblStrMestaSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 30
    end
    object tblStrMestaKNJIG_SIFRA: TFloatField
      FieldName = 'KNJIG_SIFRA'
    end
    object tblStrMestaBPIZD_ID: TFloatField
      FieldName = 'BPIZD_ID'
    end
    object tblStrMestaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
  end
  object dsStrMesta: TDataSource
    DataSet = tblStrMesta
    Left = 26
    Top = 68
  end
end
