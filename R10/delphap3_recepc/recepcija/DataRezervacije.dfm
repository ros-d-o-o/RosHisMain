object dmGlaveRezervacij: TdmGlaveRezervacij
  OnCreate = dmGlaveRezervacijCreate
  Height = 539
  Width = 499
  object tblGlaveRezervacij: TFDQuery
    BeforeOpen = tblGlaveRezervacijBeforeOpen
    AfterOpen = tblGlaveRezervacijAfterOpen
    BeforeInsert = tblGlaveRezervacijBeforeInsert
    BeforeEdit = tblGlaveRezervacijBeforeEdit
    BeforePost = tblGlaveRezervacijBeforePost
    AfterPost = tblGlaveRezervacijAfterPost
    BeforeCancel = tblGlaveRezervacijBeforeCancel
    BeforeDelete = tblGlaveRezervacijBeforeDelete
    AfterDelete = tblGlaveRezervacijAfterDelete
    OnCalcFields = tblGlaveRezervacijCalcFields
    OnNewRecord = tblGlaveRezervacijNewRecord
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'REZERVACIJA_ID'
    SQL.Strings = (
      'SELECT * FROM REZERVACIJA WHERE REZERVACIJA_ID=:TekocaRez')
    Left = 40
    Top = 26
    ParamData = <
      item
        Name = 'TekocaRez'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblGlaveRezervacijREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object tblGlaveRezervacijOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijSTATUS: TStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijDAT_REZERVACIJA: TDateTimeField
      FieldName = 'DAT_REZERVACIJA'
      ProviderFlags = [pfInUpdate]
      EditMask = '!99/99/0000;1; '
    end
    object tblGlaveRezervacijDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'
      ProviderFlags = [pfInUpdate]
      EditMask = '!99/99/0000;1; '
    end
    object tblGlaveRezervacijPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      ProviderFlags = [pfInUpdate]
      OnChange = tblGlaveRezervacijPARTNER_IDChange
    end
    object tblGlaveRezervacijPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblGlaveRezervacijPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      ProviderFlags = [pfInUpdate]
      OnChange = tblGlaveRezervacijPOSTA_IDChange
      Size = 9
    end
    object tblGlaveRezervacijNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblGlaveRezervacijSPOL: TStringField
      FieldName = 'SPOL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijNAC_OBRAC_PRO: TStringField
      FieldName = 'NAC_OBRAC_PRO'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object tblGlaveRezervacijZNE_PROVIZIJA1: TFloatField
      FieldName = 'ZNE_PROVIZIJA1'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijTEL: TStringField
      FieldName = 'TEL'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijFAX: TStringField
      FieldName = 'FAX'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijEMAIL: TStringField
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object tblGlaveRezervacijZZZS_ZDRAV: TStringField
      FieldName = 'ZZZS_ZDRAV'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijSTAT_ZDRAV: TStringField
      FieldName = 'STAT_ZDRAV'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijOPIS_ZDRAV: TStringField
      FieldName = 'OPIS_ZDRAV'
      ProviderFlags = [pfInUpdate]
      Size = 12
    end
    object tblGlaveRezervacijPARTICIPAC: TStringField
      FieldName = 'PARTICIPAC'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijSTEVILO_DNI: TStringField
      FieldName = 'STEVILO_DNI'
      ProviderFlags = [pfInUpdate]
      Size = 15
    end
    object tblGlaveRezervacijDEL_FAKT_1: TStringField
      FieldName = 'DEL_FAKT_1'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijDEL_FAKT_2: TStringField
      FieldName = 'DEL_FAKT_2'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijDEL_FAKT_3: TStringField
      FieldName = 'DEL_FAKT_3'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijKONC_FAKT: TStringField
      FieldName = 'KONC_FAKT'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblGlaveRezervacijPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijNAS_ZNAK: TStringField
      FieldName = 'NAS_ZNAK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijPROC_AVANS: TFloatField
      FieldName = 'PROC_AVANS'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijDAVCNASTEVILKA: TStringField
      FieldName = 'DAVCNASTEVILKA'
      ProviderFlags = [pfInUpdate]
      Size = 24
    end
    object tblGlaveRezervacijDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijZNES_AVANS: TFloatField
      FieldName = 'ZNES_AVANS'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijBARVA: TFloatField
      FieldName = 'BARVA'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijAMBULANTA: TStringField
      FieldName = 'AMBULANTA'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object tblGlaveRezervacijTUJA_SIFRA: TStringField
      FieldName = 'TUJA_SIFRA'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object tblGlaveRezervacijPOT_DOKUMENT_1: TStringField
      FieldName = 'POT_DOKUMENT_1'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_2: TStringField
      FieldName = 'POT_DOKUMENT_2'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_3: TStringField
      FieldName = 'POT_DOKUMENT_3'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijKK_1: TStringField
      FieldName = 'KK_1'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object tblGlaveRezervacijKK_2: TStringField
      FieldName = 'KK_2'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijKK_VELJ: TStringField
      FieldName = 'KK_VELJ'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblGlaveRezervacijVABILO: TStringField
      FieldName = 'VABILO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblGlaveRezervacijSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object tblGlaveRezervacijAGENT_ID: TFloatField
      FieldName = 'AGENT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblGlaveRezervacijPOT_DOKUMENT_4: TStringField
      FieldName = 'POT_DOKUMENT_4'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_5: TStringField
      FieldName = 'POT_DOKUMENT_5'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijPOT_DOKUMENT_6: TStringField
      FieldName = 'POT_DOKUMENT_6'
      ProviderFlags = [pfInUpdate]
      Size = 250
    end
    object tblGlaveRezervacijSkrbnik: TStringField
      DisplayWidth = 50
      FieldKind = fkCalculated
      FieldName = 'Skrbnik'
      ProviderFlags = [pfInUpdate]
      Size = 50
      Calculated = True
    end
    object tblGlaveRezervacijPREVOZ: TFloatField
      FieldName = 'PREVOZ'
      Origin = 'PREVOZ'
    end
    object tblGlaveRezervacijRELACIJA: TStringField
      FieldName = 'RELACIJA'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object tblGlaveRezervacijOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 4000
    end
    object tblGlaveRezervacijPODATKI: TStringField
      FieldName = 'PODATKI'
      Origin = 'PODATKI'
      ProviderFlags = [pfInUpdate]
      Size = 500
    end
    object tblGlaveRezervacijOpombaPog: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpombaPog'
      Size = 1000
      Calculated = True
    end
    object tblGlaveRezervacijOpisPog: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisPog'
      Size = 80
      Calculated = True
    end
    object tblGlaveRezervacijRCG_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RCG_ID'
      Origin = 'RCG_ID'
    end
    object tblGlaveRezervacijPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object tblGlaveRezervacijPROSTOR_AUTOCREATE: TFloatField
      FieldName = 'PROSTOR_AUTOCREATE'
      Origin = 'PROSTOR_AUTOCREATE'
      Required = True
    end
    object tblGlaveRezervacijRGUID: TStringField
      FieldName = 'RGUID'
      Origin = 'RGUID'
      Size = 50
    end
    object tblGlaveRezervacijAVANS_PARTNER_ID: TFloatField
      FieldName = 'AVANS_PARTNER_ID'
      Origin = 'AVANS_PARTNER_ID'
    end
    object tblGlaveRezervacijPRTLJAGA: TFloatField
      FieldName = 'PRTLJAGA'
      Origin = 'PRTLJAGA'
    end
  end
  object dsGlaveRezervacij: TwwDataSource
    DataSet = tblGlaveRezervacij
    Left = 146
    Top = 26
  end
  object sqlGlaveRezervacij: TFDQuery
    OnCalcFields = sqlGlaveRezervacijCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with'
      '  REZERV_STOR as ('
      '    SELECT REZERVACIJA_ID,'
      '           DOLOCILO_ID,'
      '           DATUM,'
      '           POGODBA_ID,'
      '           VRSTA_STORITVE,'
      '           STORITEV_ID,'
      '           CENA'
      '      FROM REZERV_STORITVE_DNEVNI'
      '     WHERE VRSTA_STORITVE = 3'
      '        AND ID_PROFIL=1'
      '  ),'
      '  REZERV_SOBA as ('
      '      SELECT REZERVACIJA_ID,'
      '               DOLOCILO_ID,'
      '               MIN (PROSTOR_ID) PROSTOR_ID'
      '          FROM REZERV_PROSTORI'
      '      GROUP BY REZERVACIJA_ID, DOLOCILO_ID'
      '  )'
      '  SELECT REZERV_DOLOCILA.REZERVACIJA_ID,'
      '         REZERV_DOLOCILA.DOLOCILO_ID,'
      '         REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.DATUM_KON,'
      '         REZERVACIJA.DAT_OPCIJA,'
      '         REZERVACIJA.NAS_ZNAK,'
      '         REZERVACIJA.STATUS AS STATUS_R,'
      '         REZERVACIJA.DAT_REZERVACIJA,'
      '         REZERVACIJA.POGODBA_ID,'
      '         POGODBA.KON_OSEBA as OpisPogodbe,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         STR_MESTO.NAZIV as OBRAT,'
      '         REZERV_DOLOCILA.KOLIKO_SOB,'
      '         REZERV_DOLOCILA.KOLIKO_OSEB,'
      '         REZERV_DOLOCILA.KORISTI_OSEB,'
      '           coalesce(REZERV_DOLOCILA.KOLIKO_OTROK, 0)'
      '         + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1, 0)'
      '         + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2, 0)'
      '            AS KOLIKO_OTROK,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK, 0) AS KOLIKO_OTR' +
        'OK_1,'
      '         REZERV_DOLOCILA.POPUST_PROC AS POPUST_PROC_1,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1, 0) AS KOLIKO_O' +
        'TROK_2,'
      '         REZERV_DOLOCILA.POPUST_PROC_1 AS POPUST_PROC_2,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2, 0) AS KOLIKO_O' +
        'TROK_3,'
      '         REZERV_DOLOCILA.POPUST_PROC_2 AS POPUST_PROC_3,'
      
        '         coalesce(REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODB' +
        'A_ID) AS POGODBA_CEN,'
      
        '         coalesce(VRSTA_CENIKA.NAZIV, case when coalesce(REZERVA' +
        'CIJA.POGODBA_ID,0)<>0 then cast(REZERVACIJA.POGODBA_ID as varcha' +
        'r2(10))  || '#39' '#39' || POGODBA.KON_OSEBA end) as NAZIV_CENIKA,'
      '         STORITEV.NAZIV as NAZIV_STORITVE,'
      '         REZERV_STOR.CENA,'
      '         REZERV_DOLOCILA.TIP_OBROK_P,'
      '         REZERV_DOLOCILA.TIP_OBROK_O,'
      '         REZERV_DOLOCILA.OBROKI,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         TIP_GOST.NAZIV AS Naziv_TG,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         TIP_PROGRAM.NAZIV AS Naziv_TP,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         TIP_PRODKANAL.NAZIV AS Naziv_PK,'
      '         REZERV_DOLOCILA.STATUS,'
      '         REZERVACIJA.PARTNER_ID,'
      '         PARTNER.NAZIV,'
      '         REZERVACIJA.NAR_PARTNER_ID,'
      '         PLACNIK.NAZIV as PLACNIK,'
      '         REZERV_DOLOCILA.TIP_PROSTORA,'
      '         TIP_PROSTOR.NAZIV as NAZIVTIPA,'
      '         REZERV_SOBA.PROSTOR_ID as FizicnaSoba,'
      '         REZERV_DOLOCILA.OSEBA_ID,'
      '         OSEBA_D.NAZIV as Zadnja_sprememba,'
      '         REZERV_DOLOCILA.DATUM_UPDATE,'
      '         REZERVACIJA.OSEBA_ID AS OSEBA_ID_R,'
      '         OSEBA_R.NAZIV as PrviVpis,'
      '         REZERVACIJA.NOSILEC_ID,'
      
        '         coalesce(POGODBA.OSEBA_ID,REZERVACIJA.NOSILEC_ID) as NO' +
        'SILEC_ID_pog,'
      '         OSEBA_NR.NAZIV as NosilecIzRez,'
      '         OSEBA_NP.NAZIV as NosilecIzPog,'
      '         REZERV_DOLOCILA.OPOMBA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      '         GOST.CRM,'
      '         CRMRAZRED.OPIS as CRMstatus,'
      '         TIP_STALNOSTI.NAZIV as Pomembnost,'
      '         REZERV_DOLOCILA.AKONTACIJA,'
      '         REZERVACIJA.NAZIV_OSEBA AS IME_GOSTA,'
      '         REZERVACIJA.NAS_ULICA AS NASLOV,'
      
        '         REZERVACIJA.POSTA_ID || '#39' '#39' || REZERVACIJA.NAS_POSTA AS' +
        ' KRAJ,'
      '         REZERVACIJA.EMAIL,'
      '         REZERVACIJA.VABILO,'
      '         DRZAVA.OZNAKA AS DRZAVA,'
      '         JEZIKOVNA_SKUPINA.NAZIV AS JEZIKOVNA_SKUPINA,'
      '         REZERVACIJA.TUJA_SIFRA,'
      '         REZERVACIJA.RCG_ID,'
      '         REZERVACIJA.TEL,'
      '         REZERVACIJA.TEL_GSM,'
      '         REZERVACIJA.FAX,'
      '         REZERVACIJA.SPOROCILA,'
      '         REZERVACIJA.SPOROCILA_PREK,'
      '         AVANS.ZNESEK, AVANS.ZNESEK_O,'
      '         REZERVACIJA.PREVOZ,'
      '         REZERV_DOLOCILA.PROMO_KODA,'
      '         REZERVACIJA.PROSTOR_ID,'
      '         REZERVACIJA.PROSTOR_AUTOCREATE,'
      '         REZERVACIJA.AVANS_PARTNER_ID'
      '    FROM REZERV_DOLOCILA'
      
        '           LEFT OUTER JOIN REZERV_STOR ON REZERV_DOLOCILA.REZERV' +
        'ACIJA_ID = REZERV_STOR.REZERVACIJA_ID'
      
        '                                      AND REZERV_DOLOCILA.DOLOCI' +
        'LO_ID = REZERV_STOR.DOLOCILO_ID'
      
        '                                      AND REZERV_DOLOCILA.DATUM_' +
        'ZAC = REZERV_STOR.DATUM'
      
        '           LEFT OUTER JOIN STORITEV ON STORITEV.VRSTA_STORITVE =' +
        ' REZERV_STOR.VRSTA_STORITVE'
      
        '                                   AND STORITEV.STORITEV_ID = RE' +
        'ZERV_STOR.STORITEV_ID'
      
        '           LEFT OUTER JOIN REZERV_SOBA ON REZERV_DOLOCILA.REZERV' +
        'ACIJA_ID = REZERV_SOBA.REZERVACIJA_ID'
      
        '                                      AND REZERV_DOLOCILA.DOLOCI' +
        'LO_ID = REZERV_SOBA.DOLOCILO_ID'
      
        '           LEFT OUTER JOIN TIP_PROSTOR on REZERV_DOLOCILA.VRSTA_' +
        'PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                                      and REZERV_DOLOCILA.TIP_PR' +
        'OSTORA = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '           LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_' +
        'ID = TIP_GOST.TIP_GOST_ID'
      
        '           LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DOLOCILA.TIP_PR' +
        'OGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '           LEFT OUTER JOIN TIP_PRODKANAL ON REZERV_DOLOCILA.TIP_' +
        'PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        '           LEFT OUTER JOIN STR_MESTO on REZERV_DOLOCILA.OBRAT_ID' +
        ' = STR_MESTO.STR_MESTO_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_D on REZERV_DOLOCILA.OSE' +
        'BA_ID = OSEBA_D.OSEBA_ID'
      
        '           LEFT OUTER JOIN GOST on REZERV_DOLOCILA.GOST_ID = GOS' +
        'T.GOST_ID'
      
        '           LEFT OUTER JOIN CRMRAZRED on GOST.NIVO_CLANSTVA = CRM' +
        'RAZRED.CRM_RAZRED_ID AND GOST.CRM = 1'
      
        '           LEFT OUTER JOIN TIP_STALNOSTI on TIP_STALNOSTI.TIP_ST' +
        'ALNOSTI_ID = GOST.TIP_STALNOSTI_ID'
      
        '           INNER JOIN REZERVACIJA on REZERVACIJA.REZERVACIJA_ID ' +
        '= REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '           LEFT OUTER JOIN DRZAVA ON REZERVACIJA.DRZAVA_ID = DRZ' +
        'AVA.DRZAVA_ID'
      
        '           LEFT OUTER JOIN JEZIKOVNA_SKUPINA ON REZERVACIJA.JEZI' +
        'K_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA'
      
        '           LEFT OUTER JOIN PARTNER ON REZERVACIJA.PARTNER_ID = P' +
        'ARTNER.PARTNER_ID'
      
        '           LEFT OUTER JOIN PARTNER PLACNIK ON PLACNIK.PARTNER_ID' +
        ' = coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTN' +
        'ER_ID)'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_R on REZERVACIJA.OSEBA_I' +
        'D = OSEBA_R.OSEBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NR on REZERVACIJA.NOSILE' +
        'C_ID = OSEBA_NR.OSEBA_ID'
      
        '           LEFT OUTER JOIN POGODBA on REZERVACIJA.POGODBA_ID = P' +
        'OGODBA.POGODBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NP on POGODBA.OSEBA_ID =' +
        ' OSEBA_NP.OSEBA_ID'
      
        '           LEFT OUTER JOIN VRSTA_CENIKA on VRSTA_CENIKA.CENIK_ID' +
        ' = coalesce(REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODBA_ID)'
      
        '                                       AND VRSTA_CENIKA.REC_ZDR ' +
        '= 1'
      
        '           LEFT OUTER JOIN (select REZERVACIJA_ID, sum(ZNESEK) Z' +
        'NESEK, sum(case when RACUN_ID=0 then ZNESEK else 0 end) ZNESEK_O'
      
        '                            from RACUNI_PLACILA where STATUS <> ' +
        '3 and coalesce(REZERVACIJA_ID,0)<>0'
      
        '                            group by REZERVACIJA_ID) AVANS on AV' +
        'ANS.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      'WHERE'
      '  REZERV_DOLOCILA."OBRAT_ID" = :TEKOCI'
      
        'ORDER BY REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DOLOCIL' +
        'O_ID')
    Left = 48
    Top = 92
    ParamData = <
      item
        Name = 'TEKOCI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object sqlGlaveRezervacijREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 8
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlGlaveRezervacijDOLOCILO_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dolocilo'
      DisplayWidth = 4
      FieldName = 'DOLOCILO_ID'
    end
    object sqlGlaveRezervacijStat_Rez: TStringField
      FieldKind = fkCalculated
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
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlGlaveRezervacijDAT_OPCIJA: TDateTimeField
      DisplayLabel = 'Datum_opcije'
      FieldName = 'DAT_OPCIJA'
    end
    object sqlGlaveRezervacijDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Za'#269'etek'
      FieldName = 'DATUM_ZAC'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlGlaveRezervacijDATUM_KON: TDateTimeField
      DisplayLabel = 'Konec'
      FieldName = 'DATUM_KON'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlGlaveRezervacijStNocitev: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. no'#269'itev'
      FieldKind = fkCalculated
      FieldName = 'StNocitev'
      Calculated = True
    end
    object sqlGlaveRezervacijStNoci: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. no'#269'i'
      FieldKind = fkCalculated
      FieldName = 'StNoci'
      Calculated = True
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
    end
    object sqlGlaveRezervacijObrat: TStringField
      FieldName = 'Obrat'
    end
    object sqlGlaveRezervacijTIP_PROSTORA: TFloatField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTORA'
    end
    object sqlGlaveRezervacijNAZIVTIPA: TStringField
      DisplayLabel = 'Naziv tipa'
      FieldName = 'NAZIVTIPA'
      Origin = 'NAZIVTIPA'
      Size = 30
    end
    object sqlGlaveRezervacijFIZICNASOBA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'FIZICNASOBA'
      Origin = 'FIZICNASOBA'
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
      FieldKind = fkCalculated
      FieldName = 'SteviloOseb'
      Visible = False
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
    end
    object sqlGlaveRezervacijPlacnik: TStringField
      FieldName = 'Placnik'
    end
    object sqlGlaveRezervacijZadnjasprememba: TStringField
      DisplayLabel = 'Zadnja sprememba'
      FieldName = 'Zadnja_sprememba'
      Size = 30
    end
    object sqlGlaveRezervacijDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum spremembe'
      FieldName = 'DATUM_UPDATE'
    end
    object sqlGlaveRezervacijPrviVpis: TStringField
      DisplayLabel = 'Prvi Vpis'
      FieldName = 'PrviVpis'
    end
    object sqlGlaveRezervacijNosilecPogodbe: TStringField
      DisplayLabel = 'Nosilec Pogodbe'
      FieldKind = fkCalculated
      FieldName = 'NosilecPogodbe'
      Calculated = True
    end
    object sqlGlaveRezervacijOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Visible = False
      Size = 255
    end
    object sqlGlaveRezervacijNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlGlaveRezervacijNAZIV_TP: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlGlaveRezervacijNAZIV_PK: TStringField
      DisplayLabel = 'Prodajni kanal'
      FieldName = 'NAZIV_PK'
      Size = 30
    end
    object sqlGlaveRezervacijCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      Origin = 'CENA'
      DisplayFormat = '##,###,##0.00'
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
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'ZnesekAk'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlGlaveRezervacijRacunAk: TStringField
      FieldKind = fkCalculated
      FieldName = 'RacunAk'
      Visible = False
      Calculated = True
    end
    object sqlGlaveRezervacijDatumAk: TDateField
      FieldKind = fkCalculated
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
      DisplayLabel = 'Kori'#353#269'enje'
      FieldName = 'KORISTI_OSEB'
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
      FieldKind = fkCalculated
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
    end
    object sqlGlaveRezervacijNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'NAZIV_STORITVE'
      Origin = 'NAZIV_STORITVE'
      Size = 45
    end
    object sqlGlaveRezervacijGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlGlaveRezervacijCRM: TFloatField
      FieldName = 'CRM'
      Origin = 'CRM'
      Visible = False
    end
    object sqlGlaveRezervacijJeCRM: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JeCRM'
      Calculated = True
    end
    object sqlGlaveRezervacijCRMstatus: TStringField
      DisplayLabel = 'PZ status'
      FieldName = 'CRMstatus'
    end
    object sqlGlaveRezervacijPOMEMBNOST: TStringField
      DisplayLabel = 'Pomembnost'
      FieldName = 'POMEMBNOST'
      Origin = 'POMEMBNOST'
      Size = 30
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
    object sqlGlaveRezervacijEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlGlaveRezervacijVABILO: TStringField
      FieldName = 'VABILO'
      Size = 1
    end
    object sqlGlaveRezervacijDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlGlaveRezervacijJEZIKOVNA_SKUPINA: TStringField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Size = 30
    end
    object sqlGlaveRezervacijTUJA_SIFRA: TStringField
      DisplayLabel = 'Referenca'
      DisplayWidth = 15
      FieldName = 'TUJA_SIFRA'
      Size = 40
    end
    object sqlGlaveRezervacijAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object sqlGlaveRezervacijTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object sqlGlaveRezervacijTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 50
    end
    object sqlGlaveRezervacijFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object sqlGlaveRezervacijTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object sqlGlaveRezervacijSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Origin = 'SPOROCILA'
      Size = 1
    end
    object sqlGlaveRezervacijSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Origin = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlGlaveRezervacijNOSILECIZREZ: TStringField
      FieldName = 'NOSILECIZREZ'
      Origin = 'NOSILECIZREZ'
      Size = 50
    end
    object sqlGlaveRezervacijNOSILECIZPOG: TStringField
      FieldName = 'NOSILECIZPOG'
      Origin = 'NOSILECIZPOG'
      Size = 50
    end
    object sqlGlaveRezervacijRCG_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'RCG Id'
      FieldName = 'RCG_ID'
      Origin = 'RCG_ID'
    end
    object sqlGlaveRezervacijNOSILEC_ID_POG: TFloatField
      FieldName = 'NOSILEC_ID_POG'
      Origin = 'NOSILEC_ID_POG'
    end
    object sqlGlaveRezervacijZNESEK: TFloatField
      DisplayLabel = 'Vr. Avansa'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGlaveRezervacijZNESEK_O: TFloatField
      DisplayLabel = 'Odprta vr. avansa'
      FieldName = 'ZNESEK_O'
      Origin = 'ZNESEK_O'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGlaveRezervacijPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlGlaveRezervacijPROSTOR_AUTOCREATE: TFloatField
      FieldName = 'PROSTOR_AUTOCREATE'
      Origin = 'PROSTOR_AUTOCREATE'
      Required = True
    end
    object sqlGlaveRezervacijPREVOZ: TFloatField
      FieldName = 'PREVOZ'
      Origin = 'PREVOZ'
    end
    object sqlGlaveRezervacijAVANS_PARTNER_ID: TFloatField
      FieldName = 'AVANS_PARTNER_ID'
      Origin = 'AVANS_PARTNER_ID'
    end
    object sqlGlaveRezervacijPROMO_KODA: TStringField
      DisplayLabel = 'Promo koda'
      FieldName = 'PROMO_KODA'
      Origin = 'PROMO_KODA'
      Size = 30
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
    Left = 46
    Top = 168
    ParamData = <
      item
        Name = 'Rezervacija'
        DataType = ftInteger
      end
      item
        Name = 'Dolocilo'
        DataType = ftInteger
      end>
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
    Left = 228
    Top = 170
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlRezerv_popREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_popPOPUST: TFloatField
      FieldName = 'POPUST'
    end
  end
  object OpenDoc: TOpenDialog
    Filter = 'Vsi dokumenti|*.*'
    Options = [ofReadOnly, ofHideReadOnly]
    Left = 360
    Top = 16
  end
  object sqlRez_osnova: TFDQuery
    OnCalcFields = sqlGlaveRezervacijCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with'
      '  REZERV_STOR as ('
      '    SELECT REZERVACIJA_ID,'
      '           DOLOCILO_ID,'
      '           DATUM,'
      '           POGODBA_ID,'
      '           VRSTA_STORITVE,'
      '           STORITEV_ID,'
      '           CENA'
      '      FROM REZERV_STORITVE_DNEVNI'
      '     WHERE VRSTA_STORITVE = 3'
      '        AND ID_PROFIL=1'
      '  ),'
      '  REZERV_SOBA as ('
      '      SELECT REZERVACIJA_ID,'
      '               DOLOCILO_ID,'
      '               MIN (PROSTOR_ID) PROSTOR_ID'
      '          FROM REZERV_PROSTORI'
      '      GROUP BY REZERVACIJA_ID, DOLOCILO_ID'
      '  )'
      '  SELECT REZERV_DOLOCILA.REZERVACIJA_ID,'
      '         REZERV_DOLOCILA.DOLOCILO_ID,'
      '         REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.DATUM_KON,'
      '         REZERVACIJA.DAT_OPCIJA,'
      '         REZERVACIJA.NAS_ZNAK,'
      '         REZERVACIJA.STATUS AS STATUS_R,'
      '         REZERVACIJA.DAT_REZERVACIJA,'
      '         REZERVACIJA.POGODBA_ID,'
      '         POGODBA.KON_OSEBA as OpisPogodbe,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         STR_MESTO.NAZIV as OBRAT,'
      '         REZERV_DOLOCILA.KOLIKO_SOB,'
      '         REZERV_DOLOCILA.KOLIKO_OSEB,'
      '         REZERV_DOLOCILA.KORISTI_OSEB,'
      '           coalesce(REZERV_DOLOCILA.KOLIKO_OTROK, 0)'
      '         + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1, 0)'
      '         + coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2, 0)'
      '            AS KOLIKO_OTROK,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK, 0) AS KOLIKO_OTR' +
        'OK_1,'
      '         REZERV_DOLOCILA.POPUST_PROC AS POPUST_PROC_1,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1, 0) AS KOLIKO_O' +
        'TROK_2,'
      '         REZERV_DOLOCILA.POPUST_PROC_1 AS POPUST_PROC_2,'
      
        '         coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2, 0) AS KOLIKO_O' +
        'TROK_3,'
      '         REZERV_DOLOCILA.POPUST_PROC_2 AS POPUST_PROC_3,'
      
        '         coalesce(REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODB' +
        'A_ID) AS POGODBA_CEN,'
      
        '         coalesce(VRSTA_CENIKA.NAZIV, case when coalesce(REZERVA' +
        'CIJA.POGODBA_ID,0)<>0 then cast(REZERVACIJA.POGODBA_ID as varcha' +
        'r2(10))  || '#39' '#39' || POGODBA.KON_OSEBA end) as NAZIV_CENIKA,'
      '         STORITEV.NAZIV as NAZIV_STORITVE,'
      '         REZERV_STOR.CENA,'
      '         REZERV_DOLOCILA.TIP_OBROK_P,'
      '         REZERV_DOLOCILA.TIP_OBROK_O,'
      '         REZERV_DOLOCILA.OBROKI,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         TIP_GOST.NAZIV AS Naziv_TG,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         TIP_PROGRAM.NAZIV AS Naziv_TP,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         TIP_PRODKANAL.NAZIV AS Naziv_PK,'
      '         REZERV_DOLOCILA.STATUS,'
      '         REZERVACIJA.PARTNER_ID,'
      '         PARTNER.NAZIV,'
      '         REZERVACIJA.NAR_PARTNER_ID,'
      '         PLACNIK.NAZIV as PLACNIK,'
      '         REZERV_DOLOCILA.TIP_PROSTORA,'
      '         TIP_PROSTOR.NAZIV as NAZIVTIPA,'
      '         REZERV_SOBA.PROSTOR_ID as FizicnaSoba,'
      '         REZERV_DOLOCILA.OSEBA_ID,'
      '         OSEBA_D.NAZIV as Zadnja_sprememba,'
      '         REZERV_DOLOCILA.DATUM_UPDATE,'
      '         REZERVACIJA.OSEBA_ID AS OSEBA_ID_R,'
      '         OSEBA_R.NAZIV as PrviVpis,'
      '         REZERVACIJA.NOSILEC_ID,'
      
        '         coalesce(POGODBA.OSEBA_ID,REZERVACIJA.NOSILEC_ID) as NO' +
        'SILEC_ID_pog,'
      '         OSEBA_NR.NAZIV as NosilecIzRez,'
      '         OSEBA_NP.NAZIV as NosilecIzPog,'
      '         REZERV_DOLOCILA.OPOMBA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      '         GOST.CRM,'
      '         CRMRAZRED.OPIS as CRMstatus,'
      '         TIP_STALNOSTI.NAZIV as Pomembnost,'
      '         REZERV_DOLOCILA.AKONTACIJA,'
      '         REZERVACIJA.NAZIV_OSEBA AS IME_GOSTA,'
      '         REZERVACIJA.NAS_ULICA AS NASLOV,'
      
        '         REZERVACIJA.POSTA_ID || '#39' '#39' || REZERVACIJA.NAS_POSTA AS' +
        ' KRAJ,'
      '         REZERVACIJA.EMAIL,'
      '         REZERVACIJA.VABILO,'
      '         DRZAVA.OZNAKA AS DRZAVA,'
      '         JEZIKOVNA_SKUPINA.NAZIV AS JEZIKOVNA_SKUPINA,'
      '         REZERVACIJA.TUJA_SIFRA,'
      '         REZERVACIJA.RCG_ID,'
      '         REZERVACIJA.TEL,'
      '         REZERVACIJA.TEL_GSM,'
      '         REZERVACIJA.FAX,'
      '         REZERVACIJA.SPOROCILA,'
      '         REZERVACIJA.SPOROCILA_PREK,'
      '         AVANS.ZNESEK, AVANS.ZNESEK_O,'
      '         REZERVACIJA.PREVOZ,'
      '         REZERV_DOLOCILA.PROMO_KODA,'
      '         REZERVACIJA.PROSTOR_ID,'
      '         REZERVACIJA.PROSTOR_AUTOCREATE,'
      '         REZERVACIJA.AVANS_PARTNER_ID'
      '    FROM REZERV_DOLOCILA'
      
        '           LEFT OUTER JOIN REZERV_STOR ON REZERV_DOLOCILA.REZERV' +
        'ACIJA_ID = REZERV_STOR.REZERVACIJA_ID'
      
        '                                      AND REZERV_DOLOCILA.DOLOCI' +
        'LO_ID = REZERV_STOR.DOLOCILO_ID'
      
        '                                      AND REZERV_DOLOCILA.DATUM_' +
        'ZAC = REZERV_STOR.DATUM'
      
        '           LEFT OUTER JOIN STORITEV ON STORITEV.VRSTA_STORITVE =' +
        ' REZERV_STOR.VRSTA_STORITVE'
      
        '                                   AND STORITEV.STORITEV_ID = RE' +
        'ZERV_STOR.STORITEV_ID'
      
        '           LEFT OUTER JOIN REZERV_SOBA ON REZERV_DOLOCILA.REZERV' +
        'ACIJA_ID = REZERV_SOBA.REZERVACIJA_ID'
      
        '                                      AND REZERV_DOLOCILA.DOLOCI' +
        'LO_ID = REZERV_SOBA.DOLOCILO_ID'
      
        '           LEFT OUTER JOIN TIP_PROSTOR on REZERV_DOLOCILA.VRSTA_' +
        'PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                                      and REZERV_DOLOCILA.TIP_PR' +
        'OSTORA = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '           LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_' +
        'ID = TIP_GOST.TIP_GOST_ID'
      
        '           LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DOLOCILA.TIP_PR' +
        'OGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '           LEFT OUTER JOIN TIP_PRODKANAL ON REZERV_DOLOCILA.TIP_' +
        'PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        '           LEFT OUTER JOIN STR_MESTO on REZERV_DOLOCILA.OBRAT_ID' +
        ' = STR_MESTO.STR_MESTO_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_D on REZERV_DOLOCILA.OSE' +
        'BA_ID = OSEBA_D.OSEBA_ID'
      
        '           LEFT OUTER JOIN GOST on REZERV_DOLOCILA.GOST_ID = GOS' +
        'T.GOST_ID'
      
        '           LEFT OUTER JOIN CRMRAZRED on GOST.NIVO_CLANSTVA = CRM' +
        'RAZRED.CRM_RAZRED_ID AND GOST.CRM = 1'
      
        '           LEFT OUTER JOIN TIP_STALNOSTI on TIP_STALNOSTI.TIP_ST' +
        'ALNOSTI_ID = GOST.TIP_STALNOSTI_ID'
      
        '           INNER JOIN REZERVACIJA on REZERVACIJA.REZERVACIJA_ID ' +
        '= REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '           LEFT OUTER JOIN DRZAVA ON REZERVACIJA.DRZAVA_ID = DRZ' +
        'AVA.DRZAVA_ID'
      
        '           LEFT OUTER JOIN JEZIKOVNA_SKUPINA ON REZERVACIJA.JEZI' +
        'K_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA'
      
        '           LEFT OUTER JOIN PARTNER ON REZERVACIJA.PARTNER_ID = P' +
        'ARTNER.PARTNER_ID'
      
        '           LEFT OUTER JOIN PARTNER PLACNIK ON PLACNIK.PARTNER_ID' +
        ' = coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTN' +
        'ER_ID)'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_R on REZERVACIJA.OSEBA_I' +
        'D = OSEBA_R.OSEBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NR on REZERVACIJA.NOSILE' +
        'C_ID = OSEBA_NR.OSEBA_ID'
      
        '           LEFT OUTER JOIN POGODBA on REZERVACIJA.POGODBA_ID = P' +
        'OGODBA.POGODBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NP on POGODBA.OSEBA_ID =' +
        ' OSEBA_NP.OSEBA_ID'
      
        '           LEFT OUTER JOIN VRSTA_CENIKA on VRSTA_CENIKA.CENIK_ID' +
        ' = coalesce(REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODBA_ID)'
      
        '                                       AND VRSTA_CENIKA.REC_ZDR ' +
        '= 1'
      
        '           LEFT OUTER JOIN (select REZERVACIJA_ID, sum(ZNESEK) Z' +
        'NESEK, sum(case when RACUN_ID=0 then ZNESEK else 0 end) ZNESEK_O'
      
        '                            from RACUNI_PLACILA where STATUS <> ' +
        '3 and coalesce(REZERVACIJA_ID,0)<>0'
      
        '                            group by REZERVACIJA_ID) AVANS on AV' +
        'ANS.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID')
    Left = 272
    Top = 92
  end
  object sqlRezerv_alarmi: TFDQuery
    OnCalcFields = sqlRezerv_alarmiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select ALARM_AI, REZERVACIJA_ID, DATUM, DATUM_ALARM, OSEBA_ID, P' +
        'REJEMNIK, OBVESTILO, STATUS, POSLAN'
      'from ALARM'
      'where coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERVACIJA_ID = :REZERVACIJA_ID')
    Left = 46
    Top = 248
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRezerv_alarmiREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
    end
    object sqlRezerv_alarmiDATUM: TDateTimeField
      DisplayLabel = 'Datum vpisa'
      FieldName = 'DATUM'
      Origin = 'DATUM'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = 'dd.mm.yyyy hh:mm'
    end
    object sqlRezerv_alarmiOSEBA_ID: TFloatField
      DisplayLabel = 'Id vpisnik '
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object sqlRezerv_alarmiDATUM_ALARM: TDateTimeField
      DisplayLabel = 'Datum alarma'
      FieldName = 'DATUM_ALARM'
      Origin = 'DATUM_ALARM'
      DisplayFormat = 'dd.mm.yyyy hh:mm'
    end
    object sqlRezerv_alarmiVpisnik: TStringField
      FieldKind = fkCalculated
      FieldName = 'Vpisnik'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object sqlRezerv_alarmiPREJEMNIK: TStringField
      DisplayLabel = 'Prejemniki'
      FieldName = 'PREJEMNIK'
      Origin = 'PREJEMNIK'
      ProviderFlags = [pfInUpdate]
      Size = 500
    end
    object sqlRezerv_alarmiOBVESTILO: TStringField
      DisplayLabel = 'Obvestilo'
      FieldName = 'OBVESTILO'
      Origin = 'OBVESTILO'
      ProviderFlags = [pfInUpdate]
      Size = 2000
    end
    object sqlRezerv_alarmiSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlRezerv_alarmiPOSLAN: TFloatField
      FieldName = 'POSLAN'
      Origin = 'POSLAN'
      ProviderFlags = [pfInUpdate]
    end
    object sqlRezerv_alarmiALARM_AI: TFloatField
      FieldName = 'ALARM_AI'
      Origin = 'ALARM_AI'
      Required = True
    end
  end
  object dsRezerv_alarmi: TDataSource
    DataSet = sqlRezerv_alarmi
    Left = 152
    Top = 248
  end
  object sqlRez_osnova_old: TFDQuery
    OnCalcFields = sqlGlaveRezervacijCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      '  SELECT REZERV_DOLOCILA.REZERVACIJA_ID,'
      '         REZERV_DOLOCILA.DOLOCILO_ID,'
      '         REZERV_DOLOCILA.DATUM_ZAC,'
      '         REZERV_DOLOCILA.DATUM_KON,'
      '         REZERVACIJA.DAT_OPCIJA,'
      '         REZERVACIJA.NAS_ZNAK,'
      '         REZERVACIJA.STATUS AS STATUS_R,'
      '         REZERVACIJA.DAT_REZERVACIJA,'
      '         REZERVACIJA.POGODBA_ID,'
      '         POGODBA.KON_OSEBA as OpisPogodbe,'
      '         REZERV_DOLOCILA.NAZIV_OSEBA,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      '         STR_MESTO.NAZIV as OBRAT,'
      '         REZERV_DOLOCILA.KOLIKO_SOB,'
      '         REZERV_DOLOCILA.KOLIKO_OSEB,'
      '         REZERV_DOLOCILA.KORISTI_OSEB,'
      '           NVL (REZERV_DOLOCILA.KOLIKO_OTROK, 0)'
      '         + NVL (REZERV_DOLOCILA.KOLIKO_OTROK_1, 0)'
      '         + NVL (REZERV_DOLOCILA.KOLIKO_OTROK_2, 0)'
      '            AS KOLIKO_OTROK,'
      
        '         NVL (REZERV_DOLOCILA.KOLIKO_OTROK, 0) AS KOLIKO_OTROK_1' +
        ','
      '         POPUST_PROC AS POPUST_PROC_1,'
      
        '         NVL (REZERV_DOLOCILA.KOLIKO_OTROK_1, 0) AS KOLIKO_OTROK' +
        '_2,'
      '         POPUST_PROC_1 AS POPUST_PROC_2,'
      
        '         NVL (REZERV_DOLOCILA.KOLIKO_OTROK_2, 0) AS KOLIKO_OTROK' +
        '_3,'
      '         POPUST_PROC_2 AS POPUST_PROC_3,'
      '         REZERV_DOLOCILA.TIP_OBROK_P,'
      '         REZERV_DOLOCILA.TIP_OBROK_O,'
      '         REZERV_DOLOCILA.OBROKI,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         TIP_GOST.NAZIV AS Naziv_TG,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         TIP_PROGRAM.NAZIV AS Naziv_TP,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         TIP_PRODKANAL.NAZIV AS Naziv_PK,'
      '         REZERV_DOLOCILA.STATUS,'
      '         REZERVACIJA.PARTNER_ID,'
      '         PARTNER.NAZIV,'
      '         REZERVACIJA.NAR_PARTNER_ID,'
      '         PLACNIK.NAZIV as PLACNIK,'
      '         REZERV_DOLOCILA.TIP_PROSTORA,'
      '         TIP_PROSTOR.NAZIV as NAZIVTIPA,'
      '         REZERV_SOBA.PROSTOR_ID as FizicnaSoba,'
      '         REZERV_DOLOCILA.OSEBA_ID,'
      '         OSEBA_D.NAZIV as Zadnja_sprememba,'
      '         REZERV_DOLOCILA.DATUM_UPDATE,'
      '         REZERVACIJA.OSEBA_ID AS OSEBA_ID_R,'
      '         OSEBA_R.NAZIV as PrviVpis,'
      '         REZERVACIJA.NOSILEC_ID,'
      '         OSEBA_NR.NAZIV as NosilecIzRez,'
      '         OSEBA_NP.NAZIV as NosilecIzPog,'
      '         REZERV_DOLOCILA.OPOMBA,'
      
        '         NVL (REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODBA_ID' +
        ') AS POGODBA_CEN,'
      
        '         NVL (VRSTA_CENIKA.NAZIV, case when nvl(REZERVACIJA.POGO' +
        'DBA_ID,0)<>0 then cast(REZERVACIJA.POGODBA_ID as varchar2(10))  ' +
        '|| '#39' '#39' || POGODBA.KON_OSEBA end) as NAZIV_CENIKA,'
      '         REZERV_DOLOCILA.GOST_ID,'
      '         GOST.CRM,'
      '         CRMRAZRED.OPIS as CRMstatus,'
      '         REZERV_DOLOCILA.AKONTACIJA,'
      '         REZERVACIJA.NAZIV_OSEBA AS IME_GOSTA,'
      '         REZERVACIJA.NAS_ULICA AS NASLOV,'
      
        '         REZERVACIJA.POSTA_ID || '#39' '#39' || REZERVACIJA.NAS_POSTA AS' +
        ' KRAJ,'
      '         REZERVACIJA.EMAIL,'
      '         REZERVACIJA.VABILO,'
      '         DRZAVA.OZNAKA AS DRZAVA,'
      '         JEZIKOVNA_SKUPINA.NAZIV AS JEZIKOVNA_SKUPINA,'
      '         REZERVACIJA.TUJA_SIFRA,'
      '         REZERVACIJA.TEL,'
      '         REZERVACIJA.TEL_GSM,'
      '         REZERVACIJA.FAX,'
      '         REZERVACIJA.SPOROCILA,'
      '         REZERVACIJA.SPOROCILA_PREK'
      '    FROM REZERV_DOLOCILA '
      '           LEFT OUTER JOIN'
      '                     (  SELECT REZERVACIJA_ID,'
      '                               DOLOCILO_ID,'
      '                               MIN (POGODBA_ID) POGODBA_ID'
      '                          FROM REZERV_STORITVE'
      '                         WHERE VRSTA_STORITVE = 3'
      
        '                      GROUP BY REZERVACIJA_ID, DOLOCILO_ID) REZE' +
        'RV_STOR ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STOR.REZERVAC' +
        'IJA_ID'
      
        '                                                                ' +
        '       AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STOR.DOLOCILO_ID'
      '           LEFT OUTER JOIN'
      '                     (  SELECT REZERVACIJA_ID,'
      '                               DOLOCILO_ID,'
      '                               MIN (PROSTOR_ID) PROSTOR_ID'
      '                          FROM REZERV_PROSTORI'
      
        '                      GROUP BY REZERVACIJA_ID, DOLOCILO_ID) REZE' +
        'RV_SOBA ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_SOBA.REZERVAC' +
        'IJA_ID'
      
        '                                                                ' +
        '       AND REZERV_DOLOCILA.DOLOCILO_ID = REZERV_SOBA.DOLOCILO_ID' +
        '                                                                ' +
        '       '
      
        '           LEFT OUTER JOIN TIP_PROSTOR on nvl(REZERV_DOLOCILA.VR' +
        'STA_PROSTORA,0) = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                                      and REZERV_DOLOCILA.TIP_PR' +
        'OSTORA = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '           LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOCILA.TIP_GOST_' +
        'ID = TIP_GOST.TIP_GOST_ID'
      
        '           LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DOLOCILA.TIP_PR' +
        'OGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '           LEFT OUTER JOIN TIP_PRODKANAL ON REZERV_DOLOCILA.TIP_' +
        'PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        '           LEFT OUTER JOIN STR_MESTO on REZERV_DOLOCILA.OBRAT_ID' +
        ' = STR_MESTO.STR_MESTO_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_D on REZERV_DOLOCILA.OSE' +
        'BA_ID = OSEBA_D.OSEBA_ID'
      
        '           LEFT OUTER JOIN GOST on REZERV_DOLOCILA.GOST_ID = GOS' +
        'T.GOST_ID'
      
        '           LEFT OUTER JOIN CRMRAZRED on GOST.NIVO_CLANSTVA = CRM' +
        'RAZRED.CRM_RAZRED_ID AND GOST.CRM = 1'
      
        '           INNER JOIN REZERVACIJA on REZERVACIJA.REZERVACIJA_ID ' +
        '= REZERV_DOLOCILA.REZERVACIJA_ID'
      
        '           LEFT OUTER JOIN DRZAVA ON REZERVACIJA.DRZAVA_ID = DRZ' +
        'AVA.DRZAVA_ID'
      
        '           LEFT OUTER JOIN JEZIKOVNA_SKUPINA ON REZERVACIJA.JEZI' +
        'K_SK = JEZIKOVNA_SKUPINA.JEZIKOVNA_SKUPINA'
      
        '           LEFT OUTER JOIN PARTNER ON REZERVACIJA.PARTNER_ID = P' +
        'ARTNER.PARTNER_ID'
      
        '           LEFT OUTER JOIN PARTNER PLACNIK ON REZERVACIJA.NAR_PA' +
        'RTNER_ID = PLACNIK.PARTNER_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_R on REZERVACIJA.OSEBA_I' +
        'D = OSEBA_R.OSEBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NR on REZERVACIJA.NOSILE' +
        'C_ID = OSEBA_NR.OSEBA_ID'
      
        '           LEFT OUTER JOIN POGODBA on REZERVACIJA.POGODBA_ID = P' +
        'OGODBA.POGODBA_ID'
      
        '           LEFT OUTER JOIN OSEBJE OSEBA_NP on POGODBA.OSEBA_ID =' +
        ' OSEBA_NP.OSEBA_ID'
      
        '           LEFT OUTER JOIN VRSTA_CENIKA on VRSTA_CENIKA.CENIK_ID' +
        ' = NVL (REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODBA_ID)'
      
        '                                       AND VRSTA_CENIKA.REC_ZDR ' +
        '= 1')
    Left = 336
    Top = 108
  end
  object sqlRezerv_gosti: TFDQuery
    BeforePost = sqlRezerv_gostiBeforePost
    OnCalcFields = sqlRezerv_gostiCalcFields
    OnNewRecord = sqlRezerv_gostiNewRecord
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'REZERV_GOSTI_AI'
    SQL.Strings = (
      'select *'
      'from REZERV_GOSTI'
      'where REZERVACIJA_ID = :REZERVACIJA_ID')
    Left = 46
    Top = 320
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRezerv_gostiREZERV_GOSTI_AI: TFloatField
      FieldName = 'REZERV_GOSTI_AI'
      Origin = 'REZERV_GOSTI_AI'
      Required = True
      Visible = False
    end
    object sqlRezerv_gostiREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      Required = True
      Visible = False
    end
    object sqlRezerv_gostiDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Visible = False
    end
    object sqlRezerv_gostiGOST_ID: TFloatField
      DisplayLabel = 'ID gosta'
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      Visible = False
    end
    object sqlRezerv_gostiPRIIMEK: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Origin = 'PRIIMEK'
      Size = 50
    end
    object sqlRezerv_gostiIME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Origin = 'IME'
      Size = 50
    end
    object sqlRezerv_gostiSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Origin = 'SPOL'
      Size = 1
    end
    object sqlRezerv_gostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum roj.'
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
    end
    object sqlRezerv_gostiDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'DRZAVA_ID'
      Origin = 'DRZAVA_ID'
    end
    object sqlRezerv_gostiTIP_OS_DOK: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'TIP_OS_DOK'
      Origin = 'TIP_OS_DOK'
      Size = 2
    end
    object sqlRezerv_gostiID_OS_DOK: TStringField
      DisplayLabel = #352't. dokumenta'
      FieldName = 'ID_OS_DOK'
      Origin = 'ID_OS_DOK'
      Size = 25
    end
    object sqlRezerv_gostiOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      Visible = False
    end
    object sqlRezerv_gostiREZERV_PROSTORI_AI: TFloatField
      FieldName = 'REZERV_PROSTORI_AI'
      Origin = 'REZERV_PROSTORI_AI'
      Visible = False
    end
    object sqlRezerv_gostiProstor_id: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldKind = fkCalculated
      FieldName = 'Prostor_id'
      Calculated = True
    end
    object sqlRezerv_gostiDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
      Origin = 'DATUM_VPISA'
    end
    object sqlRezerv_gostiKART_AI: TFloatField
      FieldName = 'KART_AI'
      Origin = 'KART_AI'
    end
  end
  object dsRezerv_gosti: TDataSource
    DataSet = sqlRezerv_gosti
    Left = 152
    Top = 320
  end
  object sqlRezerv_rooming: TFDQuery
    OnNewRecord = sqlRezerv_gostiNewRecord
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    FetchOptions.Items = [fiBlobs, fiDetails]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select RP.PROSTOR_ID,'
      
        '       coalesce(RP.TIP_PROSTOR_ID,RD.TIP_PROSTORA) as TIP_PROSTO' +
        'R_ID,'
      '       TP.NAZIV as TIP_PROSTORA,'
      '       coalesce(RP.NAZIV_OSEBA,RD.NAZIV_OSEBA) as NAZIV_OSEBA,'
      '       RD.DATUM_ZAC, RD.DATUM_KON,'
      '       RD.KOLIKO_SOB,'
      '       RP_C.SOB,'
      '       RD.KOLIKO_OSEB,'
      '       RP_C.OSEB,'
      '       RP.KOLIKO_OSEB as ST_OSEB_SOBE,'
      '       RG_C.OSEB as ST_GOSTOV_SOBE,'
      '       RP.FIKSIRANA,'
      '       RP.REZERV_PROSTORI_AI,'
      '       RD.DOLOCILO_ID'
      'from REZERV_DOLOCILA RD'
      
        '     left outer join REZERV_PROSTORI RP on RP.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID and RP.DOLOCILO_ID = RD.DOLOCILO_ID'
      
        '     inner join TIP_PROSTOR TP on TP.TIP_PROSTOR_ID = coalesce(R' +
        'P.TIP_PROSTOR_ID,RD.TIP_PROSTORA)'
      
        '                              and TP.VRSTA_PROSTORA = coalesce(R' +
        'P.VRSTA_PROSTORA,RD.VRSTA_PROSTORA)'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, count(' +
        '1) SOB, sum(KOLIKO_OSEB) OSEB'
      '                        from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP_C' +
        ' on RP_C.REZERVACIJA_ID = RD.REZERVACIJA_ID and RP_C.DOLOCILO_ID' +
        ' = RD.DOLOCILO_ID'
      
        '     left outer join (select REZERVACIJA_ID, REZERV_PROSTORI_AI,' +
        ' count(1) OSEB'
      '                        from REZERV_GOSTI'
      
        '                      group by REZERVACIJA_ID, REZERV_PROSTORI_A' +
        'I) RG_C on RG_C.REZERVACIJA_ID = RP.REZERVACIJA_ID and RG_C.REZE' +
        'RV_PROSTORI_AI = RP.REZERV_PROSTORI_AI'
      'where RD.REZERVACIJA_ID = :REZERVACIJA_ID'
      '  and RD.VRSTA_PROSTORA = 0'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'order by RP.PROSTOR_ID'
      '')
    Left = 46
    Top = 376
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRezerv_roomingPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlRezerv_roomingTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlRezerv_roomingTIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTORA'
      Origin = 'TIP_PROSTORA'
      Required = True
      Size = 30
    end
    object sqlRezerv_roomingNAZIV_OSEBA: TStringField
      DisplayLabel = 'Gost'
      FieldName = 'NAZIV_OSEBA'
      Origin = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezerv_roomingDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
      Origin = 'DATUM_ZAC'
    end
    object sqlRezerv_roomingDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
      Origin = 'DATUM_KON'
    end
    object sqlRezerv_roomingKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
      Origin = 'KOLIKO_SOB'
      Visible = False
    end
    object sqlRezerv_roomingSOB: TFloatField
      FieldName = 'SOB'
      Origin = 'SOB'
      Visible = False
    end
    object sqlRezerv_roomingKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
      Origin = 'KOLIKO_OSEB'
      Visible = False
    end
    object sqlRezerv_roomingOSEB: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
      Visible = False
    end
    object sqlRezerv_roomingST_OSEB_SOBE: TFloatField
      FieldName = 'ST_OSEB_SOBE'
      Origin = 'ST_OSEB_SOBE'
      Visible = False
    end
    object sqlRezerv_roomingST_GOSTOV_SOBE: TFloatField
      FieldName = 'ST_GOSTOV_SOBE'
      Origin = 'ST_GOSTOV_SOBE'
      Visible = False
    end
    object sqlRezerv_roomingFIKSIRANA: TFloatField
      DisplayLabel = 'Fiks.'
      FieldName = 'FIKSIRANA'
      Origin = 'FIKSIRANA'
    end
    object sqlRezerv_roomingREZERV_PROSTORI_AI: TFloatField
      FieldName = 'REZERV_PROSTORI_AI'
      Origin = 'REZERV_PROSTORI_AI'
      Visible = False
    end
    object sqlRezerv_roomingDOLOCILO_ID: TFloatField
      DisplayLabel = 'Dol.'
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Required = True
    end
  end
  object dsRezerv_rooming: TDataSource
    DataSet = sqlRezerv_rooming
    Left = 152
    Top = 376
  end
  object sqlRezervGostiProstorUpdate: TFDQuery
    OnNewRecord = sqlRezerv_gostiNewRecord
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.KeyFields = 'REZERV_GOSTI_AI'
    SQL.Strings = (
      'UPDATE REZERV_GOSTI '
      'SET REZERV_PROSTORI_AI = :REZERV_PROSTORI_AI'
      'WHERE REZERV_GOSTI_AI = :REZERV_GOSTI_AI')
    Left = 314
    Top = 320
    ParamData = <
      item
        Name = 'REZERV_PROSTORI_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REZERV_GOSTI_AI'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object memSpol: TdxMemData
    Active = True
    Indexes = <>
    Persistent.Data = {
      5665728FC2F5285C8FFE3F0200000001000000010007004F7A6E616B61000A00
      00000100050053706F6C0001010000004D01050000004D6F9A6B690101000000
      5A01060000008E656E736B69}
    SortOptions = []
    Left = 344
    Top = 394
    object memSpolOznaka: TStringField
      FieldName = 'Oznaka'
      Size = 1
    end
    object memSpolSpol: TStringField
      FieldName = 'Spol'
      Size = 10
    end
  end
  object dsMemSpol: TDataSource
    DataSet = memSpol
    Left = 408
    Top = 393
  end
end
