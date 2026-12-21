inherited dmProstoriOsnova: TdmProstoriOsnova
  Left = 494
  Top = 127
  object tblProstori: TwwTable
    ConnectionName = 'SKUPNI'
    TableName = 'PROSTOR'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 72
    Top = 40
    object tblProstoriOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblProstoriVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblProstoriPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblProstoriTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblProstoriSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object tblProstoriNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object tblProstoriOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblProstoriOPREMA: TStringField
      FieldName = 'OPREMA'
      Size = 30
    end
    object tblProstoriBIVANJE: TFloatField
      FieldName = 'BIVANJE'
    end
    object tblProstoriTEL: TFloatField
      FieldName = 'TEL'
    end
    object tblProstoriKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
  end
end
