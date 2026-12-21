object dmGlaveRezervacij: TdmGlaveRezervacij
  OnCreate = dmGlaveRezervacijCreate
  Left = 523
  Top = 218
  Height = 539
  Width = 475
  object tblGlaveRezervacij: TFDQuery
    BeforeOpen = tblGlaveRezervacijBeforeOpen
    BeforeInsert = tblGlaveRezervacijBeforeInsert
    BeforeEdit = tblGlaveRezervacijBeforeEdit
    BeforePost = tblGlaveRezervacijBeforePost
    AfterPost = tblGlaveRezervacijAfterPost
    BeforeCancel = tblGlaveRezervacijBeforeCancel
    BeforeDelete = tblGlaveRezervacijBeforeDelete
    OnNewRecord = tblGlaveRezervacijNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM REZERVACIJA WHERE REZERVACIJA_ID=:TekocaRez')
    Params.Data = {010001000954656B6F636152657A00030400000000000000}
    ValidateWithMask = True
    Left = 40
    Top = 26
    object tblGlaveRezervacijREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'

    end
    object tblGlaveRezervacijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object tblGlaveRezervacijSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 1
    end
    object tblGlaveRezervacijDAT_REZERVACIJA: TDateTimeField
      FieldName = 'DAT_REZERVACIJA'

      EditMask = '!99/99/0000;1; '
    end
    object tblGlaveRezervacijDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'

      EditMask = '!99/99/0000;1; '
    end
    object tblGlaveRezervacijPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'

      OnChange = tblGlaveRezervacijPARTNER_IDChange
    end
    object tblGlaveRezervacijPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
    object tblGlaveRezervacijNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'

      Size = 50
    end
    object tblGlaveRezervacijNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object tblGlaveRezervacijPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'

      OnChange = tblGlaveRezervacijPOSTA_IDChange
      Size = 9
    end
    object tblGlaveRezervacijNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'

      Size = 30
    end
    object tblGlaveRezervacijSPOL: TStringField
      FieldName = 'SPOL'

      Size = 1
    end
    object tblGlaveRezervacijOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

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

    end
    object tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'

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
    object tblGlaveRezervacijDAVCNASTEVILKA: TStringField
      FieldName = 'DAVCNASTEVILKA'

      Size = 24
    end
    object tblGlaveRezervacijDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'

    end
    object tblGlaveRezervacijNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'

    end
    object tblGlaveRezervacijZNES_AVANS: TFloatField
      FieldName = 'ZNES_AVANS'

    end
    object tblGlaveRezervacijNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'

    end
    object tblGlaveRezervacijBARVA: TFloatField
      FieldName = 'BARVA'

    end
    object tblGlaveRezervacijPODATKI: TMemoField
      FieldName = 'PODATKI'

      BlobType = ftMemo
      Size = 500
    end
    object tblGlaveRezervacijAMBULANTA: TStringField
      FieldName = 'AMBULANTA'

      Size = 100
    end
    object tblGlaveRezervacijTUJA_SIFRA: TStringField
      FieldName = 'TUJA_SIFRA'

      Size = 40
    end
    object tblGlaveRezervacijPOT_DOKUMENT_1: TStringField
      FieldName = 'POT_DOKUMENT_1'

      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_2: TStringField
      FieldName = 'POT_DOKUMENT_2'

      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_3: TStringField
      FieldName = 'POT_DOKUMENT_3'

      Size = 250
    end
  end
  object dsGlaveRezervacij: TwwDataSource
    DataSet = tblGlaveRezervacij
    Left = 146
    Top = 26
  end
  object sqlGlaveRezervacij: TFDQuery
    OnCalcFields = sqlGlaveRezervacijCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT REZERV_DOLOCILA."REZERVACIJA_ID" ,'
      ' REZERV_DOLOCILA."DOLOCILO_ID" ,'
      ' REZERV_DOLOCILA."DATUM_ZAC" ,'
      
        ' REZERV_DOLOCILA."DATUM_KON" , REZERVACIJA."DAT_OPCIJA", REZERVA' +
        'CIJA."NAS_ZNAK",'
      
        ' REZERVACIJA.STATUS as STATUS_R, REZERVACIJA.DAT_REZERVACIJA, RE' +
        'ZERVACIJA.POGODBA_ID,'
      
        ' REZERV_DOLOCILA."NAZIV_OSEBA",REZERV_DOLOCILA."OBRAT_ID",REZERV' +
        '_DOLOCILA."KOLIKO_SOB",'
      ' REZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,'
      
        ' REZERV_DOLOCILA.KOLIKO_OTROK + REZERV_DOLOCILA.KOLIKO_OTROK_1 +' +
        ' REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK,'
      
        ' REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PROC as ' +
        'POPUST_PROC_1,'
      
        ' REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_PROC_1' +
        ' as POPUST_PROC_2,'
      
        ' REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_PROC_2' +
        ' as POPUST_PROC_3,'
      
        ' REZERV_DOLOCILA.TIP_OBROK_P, REZERV_DOLOCILA.TIP_OBROK_O, REZER' +
        'V_DOLOCILA.OBROKI,'
      
        ' REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as Naziv_TG, REZERV' +
        '_DOLOCILA.TIP_PROGRAM_ID,'
      
        ' REZERV_DOLOCILA."STATUS", REZERVACIJA."PARTNER_ID", REZERVACIJA' +
        '.NAR_PARTNER_ID, REZERV_DOLOCILA."TIP_PROSTORA",'
      
        ' REZERV_DOLOCILA."OSEBA_ID", REZERV_DOLOCILA.DATUM_UPDATE, REZER' +
        'VACIJA."OSEBA_ID" as OSEBA_ID_R, REZERVACIJA.NOSILEC_ID,'
      
        ' REZERV_DOLOCILA.OPOMBA, REZERV_DOLOCILA.POGODBA_ID as POGODBA_C' +
        'EN, REZERV_DOLOCILA.GOST_ID,'
      
        ' REZERVACIJA.NAZIV_OSEBA as IME_GOSTA, REZERVACIJA.NAS_ULICA as ' +
        'NASLOV, REZERVACIJA.POSTA_ID||'#39' '#39'||REZERVACIJA.NAS_POSTA as KRAJ'
      
        'FROM "REZERV_DOLOCILA" REZERV_DOLOCILA , "REZERVACIJA" REZERVACI' +
        'JA , TIP_GOST'
      'WHERE'
      
        '  ( REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_ID ' +
        ')'
      '  AND '
      '  ( REZERV_DOLOCILA."OBRAT_ID" = :TEKOCI )'
      'ORDER BY'
      ' REZERV_DOLOCILA."REZERVACIJA_ID", REZERV_DOLOCILA."DOLOCILO_ID"')
    Params.Data = {010001000654454B4F434900030400000000000000}
    Left = 48
    Top = 92
    object sqlGlaveRezervacijREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlGlaveRezervacijDOLOCILO_ID: TFloatField
      DisplayLabel = 'Dolocilo'
      FieldName = 'DOLOCILO_ID'
    end
    object sqlGlaveRezervacijStat_Rez: TStringField
      FieldName = 'Stat_Rez'
      Calculated = True
    end
    object sqlGlaveRezervacijSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlGlaveRezervacijDAT_REZERVACIJA: TDateTimeField
      DisplayLabel = 'Datum_rez'
      FieldName = 'DAT_REZERVACIJA'

    end
    object sqlGlaveRezervacijDAT_OPCIJA: TDateTimeField
      DisplayLabel = 'Datum_opcije'
      FieldName = 'DAT_OPCIJA'

    end
    object sqlGlaveRezervacijDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Zaetek'
      FieldName = 'DATUM_ZAC'
    end
    object sqlGlaveRezervacijDATUM_KON: TDateTimeField
      DisplayLabel = 'Konec'
      FieldName = 'DATUM_KON'
    end
    object sqlGlaveRezervacijNAZIV_OSEBA: TStringField
      DisplayLabel = 'Oseba'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlGlaveRezervacijPARTNER_ID: TFloatField
      DisplayLabel = 'Skupina'
      FieldName = 'PARTNER_ID'
    end
    object sqlGlaveRezervacijNAZIV: TStringField
      DisplayLabel = 'Naziv skupine'
      FieldName = 'NAZIV'
      Size = 30
      Calculated = True
    end
    object sqlGlaveRezervacijObrat: TStringField
      FieldName = 'Obrat'
      Calculated = True
    end
    object sqlGlaveRezervacijTIP_PROSTORA: TFloatField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTORA'

    end
    object sqlGlaveRezervacijNAZIVTIPA: TStringField
      DisplayLabel = 'Naziv tipa'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPA'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTORA'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object sqlGlaveRezervacijKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'KOLIKO_SOB'

    end
    object sqlGlaveRezervacijKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'KOLIKO_OSEB'

    end
    object sqlGlaveRezervacijKOLIKO_OTROK: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Otrok'
      FieldName = 'KOLIKO_OTROK'

    end
    object sqlGlaveRezervacijSteviloOseb: TStringField
      FieldName = 'SteviloOseb'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijFizicnaSoba: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'FizicnaSoba'
      Calculated = True
    end
    object sqlGlaveRezervacijPOGODBA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'

    end
    object sqlGlaveRezervacijOpisPogodbe: TStringField
      DisplayLabel = 'Opis pogodbe'
      FieldName = 'OpisPogodbe'
      Calculated = True
    end
    object sqlGlaveRezervacijPlacnik: TStringField
      FieldName = 'Placnik'
      Calculated = True
    end
    object sqlGlaveRezervacijZadnjasprememba: TStringField
      FieldName = 'Zadnja sprememba'
      Size = 30
      Calculated = True
    end
    object sqlGlaveRezervacijDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum spremembe'
      FieldName = 'DATUM_UPDATE'

    end
    object sqlGlaveRezervacijPrviVpis: TStringField
      DisplayLabel = 'Prvi Vpis'
      FieldName = 'PrviVpis'
      Calculated = True
    end
    object sqlGlaveRezervacijNosilecPogodbe: TStringField
      DisplayLabel = 'Nosilec Pogodbe'
      FieldName = 'NosilecPogodbe'
      Calculated = True
    end
    object sqlGlaveRezervacijOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'

      Size = 255
    end
    object sqlGlaveRezervacijNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'

      Size = 30
    end
    object sqlGlaveRezervacijTIP_OBROK_P: TStringField
      DisplayLabel = 'Prva storitev'
      FieldName = 'TIP_OBROK_P'

      Size = 1
    end
    object sqlGlaveRezervacijTIP_OBROK_O: TStringField
      DisplayLabel = 'Zadnja storitev'
      FieldName = 'TIP_OBROK_O'

      Size = 1
    end
    object sqlGlaveRezervacijPostrezba: TStringField
      FieldName = 'Postrezba'
      Calculated = True
    end
    object sqlGlaveRezervacijTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

      Visible = False
    end
    object sqlGlaveRezervacijTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'

      Visible = False
    end
    object sqlGlaveRezervacijNAS_ZNAK: TStringField
      FieldName = 'NAS_ZNAK'

      Visible = False
    end
    object sqlGlaveRezervacijOSEBA_ID_R: TFloatField
      FieldName = 'OSEBA_ID_R'

      Visible = False
    end
    object sqlGlaveRezervacijZnesekAk: TFloatField
      FieldName = 'ZnesekAk'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlGlaveRezervacijRacunAk: TStringField
      FieldName = 'RacunAk'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijDatumAk: TDateField
      FieldName = 'DatumAk'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'

      Visible = False
    end
    object sqlGlaveRezervacijOBROKI: TStringField
      FieldName = 'OBROKI'

      Visible = False
      Size = 3
    end
    object sqlGlaveRezervacijSTATUS_R: TStringField
      FieldName = 'STATUS_R'

      Visible = False
      Size = 1
    end
    object sqlGlaveRezervacijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

      Visible = False
    end
    object sqlGlaveRezervacijOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

      Visible = False
    end
    object sqlGlaveRezervacijKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KORISTI_OSEB'

      Visible = False
    end
    object sqlGlaveRezervacijNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'

    end
    object sqlGlaveRezervacijKOLIKO_OTROK_1: TFloatField
      FieldName = 'KOLIKO_OTROK_1'

    end
    object sqlGlaveRezervacijPOPUST_PROC_1: TFloatField
      FieldName = 'POPUST_PROC_1'

    end
    object sqlGlaveRezervacijKOLIKO_OTROK_2: TFloatField
      FieldName = 'KOLIKO_OTROK_2'

    end
    object sqlGlaveRezervacijPOPUST_PROC_2: TFloatField
      FieldName = 'POPUST_PROC_2'

    end
    object sqlGlaveRezervacijKOLIKO_OTROK_3: TFloatField
      FieldName = 'KOLIKO_OTROK_3'

    end
    object sqlGlaveRezervacijPOPUST_PROC_3: TFloatField
      FieldName = 'POPUST_PROC_3'

    end
    object sqlGlaveRezervacijPromet: TFloatField
      FieldName = 'Promet'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlGlaveRezervacijPOGODBA_CEN: TFloatField
      FieldName = 'POGODBA_CEN'

      Visible = False
    end
    object sqlGlaveRezervacijNaziv_cenika: TStringField
      DisplayWidth = 30
      FieldName = 'Naziv_cenika'
      Size = 30
      Calculated = True
    end
    object sqlGlaveRezervacijGOST_ID: TFloatField
      FieldName = 'GOST_ID'

    end
    object sqlGlaveRezervacijJeCRM: TIntegerField
      FieldName = 'JeCRM'
      Calculated = True
    end
    object sqlGlaveRezervacijCRMstatus: TStringField
      DisplayLabel = 'PZ status'
      FieldName = 'CRMstatus'
      Calculated = True
    end
    object sqlGlaveRezervacijIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'

      Size = 50
    end
    object sqlGlaveRezervacijNASLOV: TStringField
      FieldName = 'NASLOV'

      Size = 30
    end
    object sqlGlaveRezervacijKRAJ: TStringField
      FieldName = 'KRAJ'

      Size = 40
    end
  end
  object dsGlaveRezervacijSQL: TDataSource
    DataSet = sqlGlaveRezervacij
    Left = 164
    Top = 92
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 277
    Top = 14
  end
  object sqlRezerv_stor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_' +
        'ID,'
      
        '       REZERV_STORITVE.OBLIKA_STORITVE, REZERV_STORITVE.POGODBA_' +
        'ID,'
      
        '       REZERV_STORITVE.KOLICINA, REZERV_STORITVE.CENA, REZERV_ST' +
        'ORITVE.VALUTA_ID ,REZERV_STORITVE.CENIK_AI,'
      '       STORITEV.CENA_NA_SOBO,'
      
        '       decode(REZERV_STORITVE.VRSTA_STORITVE,3,REZERV_STORITVE.C' +
        'ENA/nvl(CENIK_SEST.KOLICINA,1),REZERV_STORITVE.CENA) CENA_DAN'
      'from REZERV_STORITVE,STORITEV,CENIK_SEST'
      'where REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI(+)'
      '  and nvl(CENIK_SEST.VRSTA_STORITVE,1) = 1'
      '  and REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and REZERV_STORITVE.REZERVACIJA_ID = :Rezervacija'
      '  and REZERV_STORITVE.DOLOCILO_ID = :Dolocilo'
      '')
    Params.Data = {
      010002000B52657A6572766163696A610003040000000000000008446F6C6F63
      696C6F00030400000000000000}
    Left = 46
    Top = 168
    object sqlRezerv_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlRezerv_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlRezerv_storPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
    object sqlRezerv_storVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlRezerv_storCENA: TFloatField
      FieldName = 'CENA'

    end
    object sqlRezerv_storCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sqlRezerv_storOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
    object sqlRezerv_storKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqlRezerv_storCENA_NA_SOBO: TFloatField
      FieldName = 'CENA_NA_SOBO'
    end
    object sqlRezerv_storCENA_DAN: TFloatField
      FieldName = 'CENA_DAN'
    end
  end
  object sqlRezerv_pop: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select REZERVACIJA_ID, '
      
        '        P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) ' +
        '+ (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust '
      'from ( '
      ' select REZERVACIJA_ID, '
      '        sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1, '
      '        sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2, '
      '        sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3, '
      '        sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4 '
      ' from ( '
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID, '
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA '
      '       from REZERV_POPUSTI,POPUST '
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID '
      '         and POPUST.VRSTA = '#39'R'#39' '
      '         and POPUST.STATUS = 3 '
      '       ) P'
      ' group by REZERVACIJA_ID'
      ') P'
      'where REZERVACIJA_ID = :Rez'
      '')
    Params.Data = {010001000352657A00030400000000000000}
    Left = 148
    Top = 170
    object sqlRezerv_popREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_popPOPUST: TFloatField
      FieldName = 'POPUST'
    end
  end
  object OpenDoc: TOpenDialog
    Filter = 'Word dokument|*.doc;*.docx;*.pdf'
    Options = [ofReadOnly, ofHideReadOnly]
    Left = 288
    Top = 96
  end
end
