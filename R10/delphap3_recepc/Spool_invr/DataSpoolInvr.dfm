object dmSpoolInvr: TdmSpoolInvr
  OnCreate = dmSpoolInvrCreate
  Left = 344
  Top = 86
  Height = 358
  Width = 373
  object tblStrMesta: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'STR_MESTO_ID'
    TableName = 'STR_MESTO'
    Left = 33
    Top = 23
  end
  object tblInvr_polni: TFDTable
    OnPostError = tblInvr_polniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'KLJUCNO_POLJE'
    TableName = 'INVERTI'
    Left = 120
    Top = 24
    object tblInvr_polniKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
      Required = True
    end
    object tblInvr_polniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Required = True
    end
    object tblInvr_polniTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblInvr_polniPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Required = True
    end
    object tblInvr_polniDATUM: TDateTimeField
      FieldName = 'DATUM'
      Required = True
    end
    object tblInvr_polniKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object tblInvr_polniZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object tblInvr_polniKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
    end
    object tblInvr_polniZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object tblInvr_polniZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
    object tblInvr_polniREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
    end
    object tblInvr_polniREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'
    end
    object tblInvr_polniREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'
    end
    object tblInvr_polniPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
    object tblInvr_polniPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'
    end
    object tblInvr_polniPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'
    end
  end
  object tblPrijave: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;PRIJAVA_ID'
    TableName = 'PRIJAVA'
    Left = 32
    Top = 88
    object tblPrijaveOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijaveGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblPrijaveSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object tblPrijaveTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblPrijaveREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblPrijavePOSTAVKA_ID: TFloatField
      FieldName = 'POSTAVKA_ID'
    end
    object tblPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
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
  object tblPrijave_gib: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;VRSTA_STORITVE;PRIJAVLJEN;STATUS;PROSTOR_ID'
    TableName = 'PREMESTITEV'
    Left = 120
    Top = 88
    object tblPrijave_gibPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijave_gibPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object tblPrijave_gibOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPrijave_gibVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblPrijave_gibTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblPrijave_gibPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblPrijave_gibSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblPrijave_gibDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object tblPrijave_gibDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object tblPrijave_gibVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblPrijave_gibSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblPrijave_gibCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object tblPrijave_gibCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object tblPrijave_gibCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object tblPrijave_gibJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object tblPrijave_gibVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblPrijave_gibPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblPrijave_gibPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
    end
    object tblPrijave_gibAG_POPUST_ID: TFloatField
      FieldName = 'AG_POPUST_ID'
    end
    object tblPrijave_gibAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
    end
    object tblPrijave_gibDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
    end
    object tblPrijave_gibPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object tblPrijave_gibKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object tblPrijave_gibIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object tblPrijave_gibNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object tblPrijave_gibRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
    end
    object tblPrijave_gibRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
    end
    object tblPrijave_gibPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblPrijave_gibOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
  end
  object tblRezerv_doloc: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;DATUM_ZAC;NAZIV_OSEBA'
    TableName = 'REZERV_DOLOCILA'
    Left = 120
    Top = 144
    object tblRezerv_dolocREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblRezerv_dolocDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object tblRezerv_dolocOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRezerv_dolocDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object tblRezerv_dolocDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object tblRezerv_dolocPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRezerv_dolocPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblRezerv_dolocGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblRezerv_dolocNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object tblRezerv_dolocALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object tblRezerv_dolocVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblRezerv_dolocTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object tblRezerv_dolocKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object tblRezerv_dolocKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object tblRezerv_dolocKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object tblRezerv_dolocTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object tblRezerv_dolocTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object tblRezerv_dolocTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object tblRezerv_dolocPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblRezerv_dolocPOPUST_PROC: TFloatField
      FieldName = 'POPUST_PROC'
    end
    object tblRezerv_dolocPOPUST_ZNES: TFloatField
      FieldName = 'POPUST_ZNES'
    end
    object tblRezerv_dolocPOP_VALUTA_ID: TFloatField
      FieldName = 'POP_VALUTA_ID'
    end
    object tblRezerv_dolocAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object tblRezerv_dolocAKONT_VALUTA_ID: TFloatField
      FieldName = 'AKONT_VALUTA_ID'
    end
    object tblRezerv_dolocDATUM_AKONT: TDateTimeField
      FieldName = 'DATUM_AKONT'
    end
    object tblRezerv_dolocTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblRezerv_dolocOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRezerv_dolocSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblRezerv_dolocOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblRezerv_dolocSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblRezerv_dolocDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
  end
  object tblGosti: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'GOST_ID'
    TableName = 'GOST'
    Left = 200
    Top = 88
    object tblGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
    end
    object tblGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Required = True
      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      Required = True
      Size = 1
    end
    object tblGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object tblGostiSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object tblGostiEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 30
    end
    object tblGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
    end
    object tblGostiSTAN: TFloatField
      FieldName = 'STAN'
    end
    object tblGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object tblGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object tblGostiINTERES: TFloatField
      FieldName = 'INTERES'
    end
    object tblGostiOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
  end
  object Rezerv_prostor: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 
      'REZERVACIJA_ID;DOLOCILO_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR' +
      '_ID'
    TableName = 'REZERV_PROSTORI'
    Left = 208
    Top = 144
    object Rezerv_prostorREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Required = True
    end
    object Rezerv_prostorDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Required = True
    end
    object Rezerv_prostorVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object Rezerv_prostorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object Rezerv_prostorPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object Rezerv_prostorKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object Rezerv_prostorKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object Rezerv_prostorDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
  end
  object tblRezerv_glava: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'REZERVACIJA_ID'
    TableName = 'REZERVACIJA'
    Left = 32
    Top = 144
    object tblRezerv_glavaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Required = True
    end
    object tblRezerv_glavaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRezerv_glavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object tblRezerv_glavaDAT_REZERVACIJA: TDateTimeField
      FieldName = 'DAT_REZERVACIJA'
    end
    object tblRezerv_glavaDAT_OPCIJA: TDateTimeField
      FieldName = 'DAT_OPCIJA'
    end
    object tblRezerv_glavaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRezerv_glavaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object tblRezerv_glavaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object tblRezerv_glavaNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblRezerv_glavaPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblRezerv_glavaNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object tblRezerv_glavaSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblRezerv_glavaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRezerv_glavaNAC_OBRAC_PRO: TStringField
      FieldName = 'NAC_OBRAC_PRO'
      Size = 3
    end
    object tblRezerv_glavaZNE_PROVIZIJA1: TFloatField
      FieldName = 'ZNE_PROVIZIJA1'
    end
    object tblRezerv_glavaZNE_PROVIZIJA2: TFloatField
      FieldName = 'ZNE_PROVIZIJA2'
    end
    object tblRezerv_glavaDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
    end
    object tblRezerv_glavaOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      BlobType = ftMemo
      Size = 500
    end
  end
  object sqlInverti_obrat: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DISTINCT TIP_PROSTOR_ID, PROSTOR_ID'
      'FROM INVERTI'
      'WHERE OBRAT_ID=:Obrat'
      '  AND DATUM>=:Dan'
      '  AND PROSTOR_ID=0')
    Params.Data = {01000200054F62726174000304000000000000000344616E00000000}
    Left = 200
    Top = 16
    object sqlInverti_obratTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlInverti_obratPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlInvr_sobatip: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DATUM,KAPACITETA,KAPACITETA_L FROM INVERTI'
      'WHERE  DATUM= (SELECT MAX(DATUM) FROM INVERTI'
      '               WHERE OBRAT_ID=:Obrat AND'
      '                     TIP_PROSTOR_ID=:Tip AND'
      '                     PROSTOR_ID=:Soba)       AND'
      '       OBRAT_ID=:Obrat AND'
      '       TIP_PROSTOR_ID=:Tip AND'
      '       PROSTOR_ID=:Soba')
    Params.Data = {
      01000600054F6272617400030400000000000000035469700003040000000000
      000004536F626100030400000000000000054F62726174000304000000000000
      00035469700003040000000000000004536F626100030400000000000000}
    Left = 288
    Top = 16
  end
  object sqlInvr_insert: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'insert into INVERTI'
      '  (KLJUCNO_POLJE,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,DATUM,'
      '   KAPACITETA,ZASEDENO,KAPACITETA_L,ZASEDENO_M,ZASEDENO_Z,'
      '   REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,'
      '   POTRJENO,POTRJENO_M,POTRJENO_Z)'
      'values'
      '  (:KLJUCNO_POLJE,:OBRAT_ID,:TIP_PROSTOR_ID,:PROSTOR_ID,:DATUM,'
      '   :KAPACITETA,0,:KAPACITETA_L,0,0,0,0,0,0,0,0)'
      '')
    Params.Data = {
      010007000D4B4C4A55434E4F5F504F4C4A450006080000000000000000000000
      084F425241545F4944000304000000000000000E5449505F50524F53544F525F
      4944000304000000000000000A50524F53544F525F4944000304000000000000
      0005444154554D000B080000002C845D40CB4200000A4B415041434954455441
      000304000000000000000C4B4150414349544554415F4C000304000000000000
      00}
    Left = 296
    Top = 80
  end
  object sqlInvr_update: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 296
    Top = 136
  end
  object tblProstor: TFDTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID'
    TableName = 'PROSTOR'
    Left = 136
    Top = 200
    object tblProstorOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Required = True
    end
    object tblProstorVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Required = True
    end
    object tblProstorPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Required = True
    end
    object tblProstorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblProstorSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object tblProstorNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
    end
    object tblProstorOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblProstorOPREMA: TStringField
      FieldName = 'OPREMA'
      Size = 30
    end
    object tblProstorBIVANJE: TFloatField
      FieldName = 'BIVANJE'
    end
    object tblProstorTEL: TFloatField
      FieldName = 'TEL'
    end
    object tblProstorKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
  end
  object sqlTipi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT TIP_PROSTOR_ID,KAPACITETA_L'
      'FROM INVERTI'
      'WHERE OBRAT_ID = :Obrat'
      '  and DATUM = :Dan'
      '  and PROSTOR_ID=0'
      '  and TIP_PROSTOR_ID<50'
      'order by TIP_PROSTOR_ID')
    Params.Data = {
      01000200054F62726174000304000000000000000344616E000B080000002C84
      5D40CB420000}
    Left = 232
    Top = 208
    object sqlTipiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlTipiKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'

    end
  end
  object sqlPrijave_gib: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 30
    Top = 208
  end
  object sqlNeuporabne: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OBRAT_ID, TIP_PROSTOR_ID, PROSTOR_ID,  '
      '       STATUS_PROSTOR, STATUS_Z, STATUS_N,'
      '       DAT_NEUPORAB_OD, DAT_NEUPORAB_DO'
      'from PROSTOR'
      'where VRSTA_PROSTORA = 0'
      '  and STATUS_N = 3'
      '  and OBRAT_ID = :Obrat'
      '  and DAT_NEUPORAB_DO > :Datum'
      '')
    Params.Data = {
      01000200054F627261740003040000000000000005446174756D000904005A95
      0A000000}
    Left = 34
    Top = 266
    object sqlNeuporabneOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'

    end
    object sqlNeuporabneTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlNeuporabnePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlNeuporabneSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'

    end
    object sqlNeuporabneSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'

    end
    object sqlNeuporabneSTATUS_N: TFloatField
      FieldName = 'STATUS_N'

    end
    object sqlNeuporabneDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'

    end
    object sqlNeuporabneDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'

    end
  end
end
