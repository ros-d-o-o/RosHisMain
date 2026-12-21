inherited dmSTRMOsnova: TdmSTRMOsnova
  Left = 181
  Top = 373
  object tblSTRM: TwwTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'STR_MESTO_ID'
    TableName = 'STR_MESTO'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 64
    Top = 32
    object tblSTRMNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblSTRMSTR_MESTO_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'STR_MESTO_ID'
      Required = True
    end
    object tblSTRMOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
      Visible = False
    end
    object tblSTRMTIP_STR_MESTO: TFloatField
      DisplayLabel = 'Tip STRM'
      FieldName = 'TIP_STR_MESTO'
      Visible = False
    end
    object tblSTRMPOD_NAZIV: TStringField
      FieldName = 'POD_NAZIV'
      Visible = False
      Size = 30
    end
    object tblSTRMNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Visible = False
      Size = 30
    end
    object tblSTRMNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object tblSTRMNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Visible = False
      Size = 30
    end
    object tblSTRMTEL: TStringField
      FieldName = 'TEL'
      Visible = False
      Size = 15
    end
    object tblSTRMFAX: TStringField
      FieldName = 'FAX'
      Visible = False
      Size = 15
    end
    object tblSTRMKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Visible = False
      Size = 30
    end
    object tblSTRMDIREKTOR: TStringField
      FieldName = 'DIREKTOR'
      Visible = False
      Size = 30
    end
    object tblSTRMZIRO: TStringField
      FieldName = 'ZIRO'
      Visible = False
      Size = 30
    end
    object tblSTRMSKLIC: TStringField
      FieldName = 'SKLIC'
      Visible = False
      Size = 30
    end
    object tblSTRMKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Visible = False
      Size = 15
    end
    object tblSTRMBPIZD_ID: TFloatField
      FieldName = 'BPIZD_ID'
      Visible = False
    end
    object tblSTRMOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Visible = False
      Size = 30
    end
  end
end
