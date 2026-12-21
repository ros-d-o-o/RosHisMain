inherited dmPrijaveOsnova: TdmPrijaveOsnova
  Left = 357
  Top = 203
  object tblPrijave: TwwTable
    Active = True
    ConnectionName = 'DBRECEPC'
    TableName = 'PRIJAVA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 32
    object tblPrijaveOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Required = True
    end
    object tblPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Required = True
    end
    object tblPrijaveGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
    end
    object tblPrijaveSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object tblPrijaveTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Required = True
    end
    object tblPrijaveREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblPrijavePOSTAVKA_ID: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object tblPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
      Required = True
    end
    object tblPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object tblPrijaveTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object tblPrijaveTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object tblPrijaveALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object tblPrijaveOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPrijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
  end
end
