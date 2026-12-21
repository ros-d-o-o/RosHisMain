inherited dmPrijaveOsnova: TdmPrijaveOsnova
  Left = 662
  Top = 99
  object tblPrijave: TwwTable
    AutoCalcFields = False
    BeforeCancel = tblPrijaveBeforeCancel
    OnNewRecord = tblPrijaveNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'OBRAT_ID;PRIJAVA_ID'
    TableName = 'PRIJAVA'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 68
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
      EditMask = '!90/90/0000;1;_'
    end
    object tblPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
      EditMask = '!90/90/0000;1;_'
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
    object tblPrijaveFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Size = 1
    end
    object tblPrijaveTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object tblPrijaveOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblPrijaveDATUM_PRIHODA: TDateTimeField
      FieldName = 'DATUM_PRIHODA'
    end
    object tblPrijaveZAPORED_DT_ID: TFloatField
      FieldName = 'ZAPORED_DT_ID'
    end
    object tblPrijaveTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object tblPrijavePLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
    end
    object tblPrijaveDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblPrijaveDATUM_ODHODA: TDateTimeField
      FieldName = 'DATUM_ODHODA'
    end
  end
end
