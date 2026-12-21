object dmOdjava: TdmOdjava
  OnCreate = DataModuleCreate
  Left = 90
  Top = 118
  Height = 392
  Width = 590
  object tblRacuni: TFDTable
    OnCalcFields = tblRacuniCalcFields
    OnNewRecord = tblRacuniNewRecord
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP'
    TableName = 'RACUNI'
    Left = 25
    Top = 15
    object tblRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object tblRacuniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblRacuniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacuniOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRacuniDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
      EditMask = '!99/99/00;1;_'
    end
    object tblRacuniPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object tblRacuniPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object tblRacuniVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object tblRacuniPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object tblRacuniVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object tblRacuniPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object tblRacuniVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object tblRacuniPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object tblRacuniVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniVRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
    end
    object tblRacuniSTARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblRacuniImeGosta: TStringField
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object tblRacuniSobaGosta: TFloatField
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object tblRacuniPlacano: TFloatField
      FieldName = 'Placano'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniSkupajStoritve: TFloatField
      FieldName = 'SkupajStoritve'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_1: TFloatField
      FieldName = 'VmesZn_Pop_1'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_2: TFloatField
      FieldName = 'VmesZn_Pop_2'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_3: TFloatField
      FieldName = 'VmesZn_Pop_3'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_4: TFloatField
      FieldName = 'VmesZn_Pop_4'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniNazivPopusta_1: TStringField
      FieldName = 'NazivPopusta_1'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_2: TStringField
      FieldName = 'NazivPopusta_2'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_3: TStringField
      FieldName = 'NazivPopusta_3'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_4: TStringField
      FieldName = 'NazivPopusta_4'
      Size = 30
      Calculated = True
    end
    object tblRacuniStatusPopusta_1: TIntegerField
      FieldName = 'StatusPopusta_1'
      Calculated = True
    end
    object tblRacuniStatusPopusta_2: TIntegerField
      FieldName = 'StatusPopusta_2'
      Calculated = True
    end
    object tblRacuniStatusPopusta_3: TIntegerField
      FieldName = 'StatusPopusta_3'
      Calculated = True
    end
    object tblRacuniStatusPopusta_4: TIntegerField
      FieldName = 'StatusPopusta_4'
      Calculated = True
    end
    object tblRacuniBivaOd: TDateTimeField
      FieldName = 'BivaOd'
      Calculated = True
    end
    object tblRacuniBivaDo: TDateTimeField
      FieldName = 'BivaDo'
      Calculated = True
    end
    object tblRacuniJezikovnaSkupina: TIntegerField
      FieldName = 'JezikovnaSkupina'
      Calculated = True
    end
    object tblRacuniValutaObracuna: TIntegerField
      FieldName = 'ValutaObracuna'
      Calculated = True
    end
    object tblRacuniOpisRac_Dob: TStringField
      FieldName = 'OpisRac_Dob'
      Calculated = True
    end
  end
  object tblRacuni_stor: TFDTable
    OnCalcFields = tblRacuni_storCalcFields
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;CENA_SIT'
    MasterFields = 'RACUN_ID;RACUN_ZAP'
    MasterSource = dsRacuni
    TableName = 'RACUN_STORITVE'
    Left = 98
    Top = 15
    object tblRacuni_storRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuni_storRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuni_storSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblRacuni_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblRacuni_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblRacuni_storCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_storCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_storKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object tblRacuni_storVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblRacuni_storCENA_TAKSE: TFloatField
      FieldName = 'CENA_TAKSE'
    end
    object tblRacuni_storOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacuni_storPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
    end
    object tblRacuni_storTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblRacuni_storNazivStoritve: TStringField
      FieldName = 'NazivStoritve'
      Size = 30
      Calculated = True
    end
    object tblRacuni_storZnesekStoritve: TFloatField
      FieldName = 'ZnesekStoritve'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
      Calculated = True
    end
    object tblRacuni_storTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object tblRacuni_storDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object tblRacuni_storVREDNOST_POPUSTA: TFloatField
      FieldName = 'VREDNOST_POPUSTA'
    end
    object tblRacuni_storCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object tblRacuni_storDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
  end
  object dsRacuni_stor: TDataSource
    DataSet = tblRacuni_stor
    Left = 100
    Top = 60
  end
  object tblRacuni_pom: TFDTable
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP'
    TableName = 'RACUNI'
    Left = 25
    Top = 107
    object tblRacuni_pomRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuni_pomRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuni_pomSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblRacuni_pomHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object tblRacuni_pomPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblRacuni_pomOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacuni_pomOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRacuni_pomDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object tblRacuni_pomDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object tblRacuni_pomDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object tblRacuni_pomPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object tblRacuni_pomPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object tblRacuni_pomVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object tblRacuni_pomZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object tblRacuni_pomPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object tblRacuni_pomPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object tblRacuni_pomVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object tblRacuni_pomZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object tblRacuni_pomPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object tblRacuni_pomPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object tblRacuni_pomVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object tblRacuni_pomZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object tblRacuni_pomPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object tblRacuni_pomPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object tblRacuni_pomVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object tblRacuni_pomZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object tblRacuni_pomVRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
    end
    object tblRacuni_pomSTARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
    end
    object tblRacuni_pomDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object tblRacuni_pomZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object tblRacuni_pomGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblRacuni_pomTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
  end
  object tblRacuni_plac: TFDTable
    OnCalcFields = tblRacuni_placCalcFields
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP;TIP_PLACILO_ID;PARTNER_ID'
    TableName = 'RACUNI_PLACILA'
    Left = 256
    Top = 15
    object tblRacuni_placRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Required = True
    end
    object tblRacuni_placRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Required = True
    end
    object tblRacuni_placPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
      Required = True
    end
    object tblRacuni_placTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblRacuni_placPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRacuni_placSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Size = 30
    end
    object tblRacuni_placZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblRacuni_placSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblRacuni_placDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object tblRacuni_placOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacuni_placOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRacuni_placREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblRacuni_placDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblRacuni_placNazivPlacila: TStringField
      FieldName = 'NazivPlacila'
      Calculated = True
    end
    object tblRacuni_placNazivPartnerja: TStringField
      FieldName = 'NazivPartnerja'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placOznakaValute: TStringField
      FieldName = 'OznakaValute'
      Size = 5
      Calculated = True
    end
  end
  object dsRacuni_plac: TDataSource
    DataSet = tblRacuni_plac
    Left = 256
    Top = 60
  end
  object tblPrijave: TFDTable
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;PRIJAVA_ID'
    TableName = 'PRIJAVA'
    Left = 32
    Top = 216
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
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'PRIJAVA_ID;PREMESTITEV_ID'
    TableName = 'PREMESTITEV'
    Left = 128
    Top = 216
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
  object wstblGosti: TwwTable
    OnCalcFields = wstblGostiCalcFields
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'NAZIV'
    TableName = 'GOST'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 336
    Top = 256
    object wstblGostiNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Required = True
      Size = 50
    end
    object wstblGostiOznakaDrzave: TStringField
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 6
      FieldName = 'OznakaDrzave'
      Calculated = True
    end
    object wstblGostiPrijavaGosta: TStringField
      DisplayLabel = 'Prijavljen'
      DisplayWidth = 10
      FieldName = 'PrijavaGosta'
      Size = 10
      Calculated = True
    end
    object wstblGostiSkupinaGosta: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 20
      FieldName = 'SkupinaGosta'
      Calculated = True
    end
    object wstblGostiObratGosta: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'ObratGosta'
      Calculated = True
    end
    object wstblGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
      Visible = False
    end
    object wstblGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Required = True
      Visible = False
      Size = 1
    end
    object wstblGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      Required = True
      Visible = False
      Size = 1
    end
    object wstblGostiSPOL: TStringField
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object wstblGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      Visible = False
    end
    object wstblGostiEMSO: TStringField
      FieldName = 'EMSO'
      Visible = False
      Size = 13
    end
    object wstblGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Visible = False
      Size = 30
    end
    object wstblGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Visible = False
      Size = 30
    end
    object wstblGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object wstblGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Visible = False
      Size = 30
    end
    object wstblGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      Visible = False
    end
    object wstblGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object wstblGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Visible = False
      Size = 40
    end
    object wstblGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Visible = False
      Size = 2
    end
    object wstblGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Visible = False
      Size = 10
    end
    object wstblGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
      Visible = False
    end
    object wstblGostiSTAN: TFloatField
      FieldName = 'STAN'
      Visible = False
    end
    object wstblGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Visible = False
      Size = 2
    end
    object wstblGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Visible = False
      Size = 15
    end
    object wstblGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Visible = False
      Size = 25
    end
    object wstblGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
      Visible = False
    end
    object wstblGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
      Visible = False
    end
    object wstblGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Visible = False
      Size = 1
    end
    object wstblGostiINTERES: TFloatField
      FieldName = 'INTERES'
      Visible = False
    end
    object wstblGostiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Visible = False
      Size = 30
    end
  end
  object wstblProstori: TwwTable
    OnCalcFields = wstblProstoriCalcFields
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;STATUS_PROSTOR;PROSTOR_ID'
    TableName = 'PROSTOR'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 416
    Top = 256
    object wstblProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`tevilka'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object wstblProstoriNazivTipa: TStringField
      DisplayLabel = 'Tip sobe'
      DisplayWidth = 30
      FieldName = 'NazivTipa'
      Size = 30
      Calculated = True
    end
    object wstblProstoriStevGostov: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Gostov'
      DisplayWidth = 8
      FieldName = 'StevGostov'
      Calculated = True
    end
    object wstblProstoriImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object wstblProstoriImeSkupine: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 30
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
    object wstblProstoriSTATUS_PROSTOR: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Status'
      DisplayWidth = 10
      FieldName = 'STATUS_PROSTOR'
      Visible = False
    end
    object wstblProstoriTIP_PROSTOR_ID: TFloatField
      DisplayLabel = 'Tip sobe'
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object wstblProstoriOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object wstblProstoriVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object wstblProstoriNADSTROPJE: TFloatField
      FieldName = 'NADSTROPJE'
      Visible = False
    end
    object wstblProstoriOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Visible = False
      Size = 30
    end
    object wstblProstoriOPREMA: TStringField
      FieldName = 'OPREMA'
      Visible = False
      Size = 30
    end
    object wstblProstoriBIVANJE: TFloatField
      FieldName = 'BIVANJE'
      Visible = False
    end
    object wstblProstoriTEL: TFloatField
      FieldName = 'TEL'
      Visible = False
    end
    object wstblProstoriKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Visible = False
    end
  end
  object wstblPartner: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'NAZIV'
    TableName = 'PARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 496
    Top = 256
    object wstblPartnerNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Required = True
      Size = 40
    end
    object wstblPartnerPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
      DisplayWidth = 8
      FieldName = 'PARTNER_ID'
      Required = True
    end
    object wstblPartnerZIRO: TStringField
      DisplayLabel = '}iro'
      DisplayWidth = 20
      FieldName = 'ZIRO'
      Size = 22
    end
    object wstblPartnerNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 25
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object wstblPartnerNAZIVPOSTA: TStringField
      DisplayLabel = 'Kraj'
      DisplayWidth = 20
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object wstblPartnerPROVIZIJA: TFloatField
      DisplayLabel = 'Provizija'
      DisplayWidth = 6
      FieldName = 'PROVIZIJA'
    end
    object wstblPartnerRABAT: TFloatField
      DisplayLabel = 'Provizija'
      DisplayWidth = 6
      FieldName = 'RABAT'
      Visible = False
    end
    object wstblPartnerTIP_PARTNER: TFloatField
      DisplayLabel = 'Tip'
      DisplayWidth = 10
      FieldName = 'TIP_PARTNER'
      Required = True
      Visible = False
    end
    object wstblPartnerOCE_PARTNER_ID: TFloatField
      FieldName = 'OCE_PARTNER_ID'
      Visible = False
    end
    object wstblPartnerPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Visible = False
      Size = 9
    end
    object wstblPartnerDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
      Visible = False
    end
    object wstblPartnerDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object wstblPartnerOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
      Visible = False
    end
    object wstblPartnerZZZS_OE_IZP: TStringField
      FieldName = 'ZZZS_OE_IZP'
      Visible = False
      Size = 5
    end
    object wstblPartnerTEL: TStringField
      FieldName = 'TEL'
      Visible = False
      Size = 15
    end
    object wstblPartnerFAX: TStringField
      FieldName = 'FAX'
      Visible = False
      Size = 15
    end
    object wstblPartnerKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Visible = False
      Size = 40
    end
    object wstblPartnerSKLIC: TStringField
      FieldName = 'SKLIC'
      Visible = False
      Size = 22
    end
    object wstblPartnerNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
      Visible = False
    end
    object wstblPartnerKLAVZULA: TFloatField
      FieldName = 'KLAVZULA'
      Visible = False
    end
    object wstblPartnerKONTO_DOB: TStringField
      FieldName = 'KONTO_DOB'
      Visible = False
      Size = 8
    end
    object wstblPartnerKONTO_KUP: TStringField
      FieldName = 'KONTO_KUP'
      Visible = False
      Size = 8
    end
    object wstblPartnerVRS_PROMET_DOB: TFloatField
      FieldName = 'VRS_PROMET_DOB'
      Visible = False
    end
    object wstblPartnerVRS_PROMET_KUP: TFloatField
      FieldName = 'VRS_PROMET_KUP'
      Visible = False
    end
    object wstblPartnerDOB_ROK_PLA: TFloatField
      FieldName = 'DOB_ROK_PLA'
      Visible = False
    end
    object wstblPartnerKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object wstblPartnerEMAIL: TStringField
      FieldName = 'EMAIL'
      Visible = False
      Size = 30
    end
    object wstblPartnerOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Visible = False
      Size = 80
    end
    object wstblPartnerNAZIVMEMO: TStringField
      FieldName = 'NAZIVMEMO'
      Visible = False
      Size = 240
    end
  end
  object ListaRacunov: TwwLookupDialog
    Selected.Strings = (
      'RACUN_ID'#9'8'#9'Raun'
      'Opis_zapored'#9'12'#9'Zaporedni'
      'ImeGosta'#9'30'#9'Ime gosta'
      'PRIJAVA_ID'#9'8'#9'Prijava'
      'Opis_status'#9'12'#9'Status'
      'Opis_vrsta'#9'10'#9'Vrsta'
      'DATUM_RACUNA'#9'15'#9'Darum rauna')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wsqlRacuni
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    OnInitDialog = ListaRacunovInitDialog
    Left = 264
    Top = 208
  end
  object ListaGostov: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'Ime gosta'
      'OznakaDrzave'#9'6'#9'Dr~ava'
      'PrijavaGosta'#9'10'#9'Prijavljen'
      'SkupinaGosta'#9'20'#9'Skupina'
      'ObratGosta'#9'20'#9'Obrat')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblGosti
    Caption = 'Pregled gostov'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnUserButton1Click = ListaGostovUserButton1Click
    OnUserButton2Click = ListaGostovUserButton2Click
    OnInitDialog = ListaGostovInitDialog
    Left = 336
    Top = 208
  end
  object ListaZasedenihSob: TwwLookupDialog
    Selected.Strings = (
      'PROSTOR_ID'#9'10'#9'`tevilka'
      'NazivTipa'#9'30'#9'Tip sobe'
      'StevGostov'#9'8'#9'Gostov'
      'ImeGosta'#9'30'#9'Ime gosta'
      'ImeSkupine'#9'30'#9'Skupina')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblProstori
    Caption = 'Pregled zasedeh sob'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    OnInitDialog = ListaZasedenihSobInitDialog
    Left = 416
    Top = 208
  end
  object ListaPartner: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'Naziv'
      'PARTNER_ID'#9'8'#9'`ifra'
      'ZIRO'#9'20'#9'}iro'
      'NAS_ULICA'#9'25'#9'Naslov'
      'NAZIVPOSTA'#9'20'#9'Kraj'
      'PROVIZIJA'#9'6'#9'Provizija')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblPartner
    Caption = 'Pregled partnerjev'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnInitDialog = ListaPartnerInitDialog
    Left = 496
    Top = 208
  end
  object wtblPopusti: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'POPUST_ID'
    TableName = 'POPUST'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 456
    Top = 16
  end
  object dsRacuni: TDataSource
    AutoEdit = False
    DataSet = tblRacuni
    Left = 24
    Top = 64
  end
  object wtblTip_placil: TwwTable
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'TIP_PLACILO_ID'
    TableName = 'PLACILO'
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 384
    Top = 16
  end
  object sqlPovezane_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 200
    Top = 120
  end
  object sqlPrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID'
      'from PREMESTITEV'
      'where OBRAT_ID = :Obrat AND'
      '      VRSTA_STORITVE = 3 AND'
      '      PRIJAVLJEN = '#39'D'#39' AND'
      '      STATUS = '#39'A'#39' AND'
      '      PROSTOR_ID = :Soba')
    Params.Data = {
      01000200054F627261740003040000000000000004536F626100030400000000
      000000}
    Left = 128
    Top = 272
    object sqlPrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
  end
  object sqlStorVRacunu: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,STORITEV_ID,KOLICINA,CENA_SIT'
      'from RACUN_STORITVE'
      'where STATUS=:Stat and'
      '      VRSTA_STORITVE>=:Vrs and'
      '      RACUN_ID=:Rac and'
      '      RACUN_ZAP=:Zap      '
      '')
    Params.Data = {
      0100040004537461740003040000000000000003567273000304000000000000
      000352616300030400000000000000035A617000030400000000000000}
    Left = 104
    Top = 108
    object sqlStorVRacunuVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStorVRacunuSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStorVRacunuKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStorVRacunuCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID'
      'from PRIJAVA'
      'where OBRAT_ID=:Obrat and'
      '      SKUPINA_ID=:Skup and'
      '      REZERVACIJA_ID=:Rez and'
      '      PRIJAVLJEN <> '#39'S'#39)
    Params.Data = {
      01000300054F627261740003040000000000000004536B757000030400000000
      0000000352657A00030400000000000000}
    Left = 32
    Top = 272
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
  end
  object dsPartner: TwwDataSource
    DataSet = wstblPartner
    Left = 496
    Top = 304
  end
  object wsqlRacuni: TFDQuery
    OnCalcFields = wsqlRacuniCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID,'
      '       DATUM_RACUNA, STATUS, HOTEL_PROST'
      'from RACUNI'
      'where OBRAT_ID = :Obrat'
      'order by RACUN_ID')
    Params.Data = {01000100054F6272617400030400010000000001}
    ValidateWithMask = True
    Left = 264
    Top = 260
    object wsqlRacuniRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Raun'
      DisplayWidth = 8
      FieldName = 'RACUN_ID'

    end
    object wsqlRacuniOpis_zapored: TStringField
      DisplayLabel = 'Zaporedni'
      DisplayWidth = 12
      FieldName = 'Opis_zapored'
      Size = 12
      Calculated = True
    end
    object wsqlRacuniImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object wsqlRacuniPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijava'
      DisplayWidth = 8
      FieldName = 'PRIJAVA_ID'

    end
    object wsqlRacuniOpis_status: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 12
      FieldName = 'Opis_status'
      Size = 12
      Calculated = True
    end
    object wsqlRacuniOpis_vrsta: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 10
      FieldName = 'Opis_vrsta'
      Size = 10
      Calculated = True
    end
    object wsqlRacuniDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Darum rauna'
      DisplayWidth = 15
      FieldName = 'DATUM_RACUNA'

    end
    object wsqlRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'

      Visible = False
    end
    object wsqlRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'

      Visible = False
    end
    object wsqlRacuniSTATUS: TFloatField
      FieldName = 'STATUS'

      Visible = False
    end
    object wsqlRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'

      Visible = False
    end
  end
  object sqlStorRacuna: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select POZICIJA,VRSTA_STORITVE,STORITEV_ID,KOLICINA,CENA_SIT,CEN' +
        'A_TAKSE'
      'from RACUN_STORITVE'
      'where RACUN_ID=:Rac and'
      '      RACUN_ZAP=:Zap'
      '')
    Params.Data = {
      010002000352616300030400000000000000035A617000030400000000000000}
    Left = 104
    Top = 152
    object sqlStorRacunaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlStorRacunaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlStorRacunaKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqlStorRacunaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'

    end
    object sqlStorRacunaCENA_TAKSE: TFloatField
      FieldName = 'CENA_TAKSE'

    end
    object sqlStorRacunaPOZICIJA: TFloatField
      FieldName = 'POZICIJA'

    end
  end
end
