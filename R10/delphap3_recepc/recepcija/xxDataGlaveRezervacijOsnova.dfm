object dmGlaveRezervacijOsnova: TdmGlaveRezervacijOsnova
  OnCreate = dmGlaveRezervacijOsnovaCreate
  Left = 418
  Top = 378
  Height = 138
  Width = 203
  object tblGlaveRezervacij: TwwTable
    BeforeCancel = tblGlaveRezervacijBeforeCancel
    BeforeDelete = tblGlaveRezervacijBeforeDelete
    OnNewRecord = tblGlaveRezervacijNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'REZERVACIJA_ID'
    TableName = 'REZERVACIJA'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 48
    Top = 32
    object tblGlaveRezervacijREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object tblGlaveRezervacijOBRAT_ID: TFloatField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblGlaveRezervacijSTATUS: TStringField
      DisplayLabel = 'S'
      FieldName = 'STATUS'
      Size = 1
    end
    object tblGlaveRezervacijDAT_REZERVACIJA: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DAT_REZERVACIJA'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblGlaveRezervacijDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/9999;1; '
    end
    object tblGlaveRezervacijPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object tblGlaveRezervacijPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object tblGlaveRezervacijNAZIV_OSEBA: TStringField
      DisplayLabel = 'Oseba'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object tblGlaveRezervacijNAS_ULICA: TStringField
      DisplayLabel = 'Ulica'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGlaveRezervacijPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblGlaveRezervacijNAS_POSTA: TStringField
      DisplayLabel = 'Poata'
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblGlaveRezervacijSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGlaveRezervacijOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object tblGlaveRezervacijOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      BlobType = ftMemo
      Size = 500
    end
    object tblGlaveRezervacijNAC_OBRAC_PRO: TStringField
      FieldName = 'NAC_OBRAC_PRO'
      Size = 3
    end
    object tblGlaveRezervacijZNE_PROVIZIJA1: TFloatField
      FieldName = 'ZNE_PROVIZIJA1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblGlaveRezervacijDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
    object tblGlaveRezervacijTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblGlaveRezervacijFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblGlaveRezervacijEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblGlaveRezervacijZZZS_ZDRAV: TStringField
      FieldName = 'ZZZS_ZDRAV'
      Size = 1
    end
    object tblGlaveRezervacijSTAT_ZDRAV: TStringField
      FieldName = 'STAT_ZDRAV'
      Size = 1
    end
    object tblGlaveRezervacijOPIS_ZDRAV: TStringField
      FieldName = 'OPIS_ZDRAV'
      Size = 12
    end
    object tblGlaveRezervacijPARTICIPAC: TStringField
      FieldName = 'PARTICIPAC'
      Size = 1
    end
    object tblGlaveRezervacijSTEVILO_DNI: TStringField
      FieldName = 'STEVILO_DNI'
      Size = 15
    end
    object tblGlaveRezervacijDEL_FAKT_1: TStringField
      FieldName = 'DEL_FAKT_1'
      Size = 1
    end
    object tblGlaveRezervacijDEL_FAKT_2: TStringField
      FieldName = 'DEL_FAKT_2'
      Size = 1
    end
    object tblGlaveRezervacijDEL_FAKT_3: TStringField
      FieldName = 'DEL_FAKT_3'
      Size = 1
    end
    object tblGlaveRezervacijKONC_FAKT: TStringField
      FieldName = 'KONC_FAKT'
      Size = 1
    end
    object tblGlaveRezervacijDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblGlaveRezervacijDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      Size = 30
    end
    object tblGlaveRezervacijPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
    end
    object tblGlaveRezervacijNAS_ZNAK: TStringField
      FieldName = 'NAS_ZNAK'
    end
    object tblGlaveRezervacijPROC_AVANS: TFloatField
      FieldName = 'PROC_AVANS'
    end
    object tblGlaveRezervacijDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'
    end
    object tblGlaveRezervacijNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object tblGlaveRezervacijZNES_AVANS: TFloatField
      FieldName = 'ZNES_AVANS'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########.##'
    end
    object tblGlaveRezervacijNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
    end
    object tblGlaveRezervacijBARVA: TFloatField
      FieldName = 'BARVA'
    end
    object tblGlaveRezervacijDAVCNASTEVILKA: TStringField
      FieldName = 'DAVCNASTEVILKA'
      Size = 24
    end
  end
end
