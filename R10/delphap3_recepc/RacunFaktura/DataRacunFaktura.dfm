object dmRacFakt: TdmRacFakt
  OnCreate = dmRacFaktCreate
  Left = 200
  Top = 108
  Height = 306
  Width = 312
  object tblStrMesta: TFDTable
    ConnectionName = 'dbRecepc'
    TableName = 'STR_MESTO'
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
      Size = 9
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
    object tblStrMestaKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
    object tblStrMestaBPIZD_ID: TFloatField
      FieldName = 'BPIZD_ID'
    end
    object tblStrMestaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
  end
  object tblGosti: TFDTable
    ConnectionName = 'dbRecepc'
    TableName = 'GOST'
    Left = 88
    Top = 16
  end
  object tblPartner: TFDTable
    Active = True
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'NAZIV'
    TableName = 'PARTNER'
    Left = 160
    Top = 15
    object tblPartnerPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblPartnerOCE_PARTNER_ID: TFloatField
      FieldName = 'OCE_PARTNER_ID'
    end
    object tblPartnerTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
    object tblPartnerNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblPartnerNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblPartnerDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblPartnerOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblPartnerZZZS_OE_IZP: TStringField
      FieldName = 'ZZZS_OE_IZP'
      Size = 5
    end
    object tblPartnerTEL: TStringField
      FieldName = 'TEL'
      Size = 15
    end
    object tblPartnerFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object tblPartnerKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerZIRO: TStringField
      FieldName = 'ZIRO'
      Size = 22
    end
    object tblPartnerSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 22
    end
    object tblPartnerRABAT: TFloatField
      FieldName = 'RABAT'
    end
    object tblPartnerNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerKLAVZULA: TFloatField
      FieldName = 'KLAVZULA'
    end
    object tblPartnerKONTO_DOB: TStringField
      FieldName = 'KONTO_DOB'
      Size = 8
    end
    object tblPartnerKONTO_KUP: TStringField
      FieldName = 'KONTO_KUP'
      Size = 8
    end
    object tblPartnerVRS_PROMET_DOB: TFloatField
      FieldName = 'VRS_PROMET_DOB'
    end
    object tblPartnerVRS_PROMET_KUP: TFloatField
      FieldName = 'VRS_PROMET_KUP'
    end
    object tblPartnerDOB_ROK_PLA: TFloatField
      FieldName = 'DOB_ROK_PLA'
    end
    object tblPartnerKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object tblPartnerEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 30
    end
    object tblPartnerOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 80
    end
    object tblPartnerNAZIVMEMO: TStringField
      FieldName = 'NAZIVMEMO'
      Size = 240
    end
  end
  object tblTip_placil: TFDTable
    Active = True
    ConnectionName = 'dbRecepc'
    TableName = 'PLACILO'
    Left = 232
    Top = 15
    object tblTip_placilTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Required = True
    end
    object tblTip_placilTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
      Required = True
    end
    object tblTip_placilKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Required = True
      Size = 15
    end
    object tblTip_placilMETODA: TFloatField
      FieldName = 'METODA'
      Required = True
    end
    object tblTip_placilTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
  end
  object tblRacuni: TFDTable
    ConnectionName = 'dbRecepc'
    TableName = 'RACUNI'
    Left = 25
    Top = 79
    object tblRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object tblRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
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
    end
    object tblRacuniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object tblRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object tblRacuniPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object tblRacuniPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object tblRacuniVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object tblRacuniZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object tblRacuniPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object tblRacuniPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object tblRacuniVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object tblRacuniZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object tblRacuniPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object tblRacuniPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object tblRacuniVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object tblRacuniZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object tblRacuniPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object tblRacuniPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object tblRacuniVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object tblRacuniZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object tblRacuniVRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
    end
    object tblRacuniSTARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
    end
    object tblRacuniDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object tblRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
  end
  object tblRacuni_plac: TFDTable
    ConnectionName = 'dbRecepc'
    TableName = 'RACUNI_PLACILA'
    Left = 104
    Top = 79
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
      Lookup = True
      LookupDataSet = tblTip_placil
      LookupKeyFields = 'TIP_PLACILO_ID'
      LookupResultField = 'TIP_PLACILO'
      KeyFields = 'TIP_PLACILO_ID'
    end
    object tblRacuni_placNazivPartnerja: TStringField
      FieldName = 'NazivPartnerja'
      Lookup = True
      LookupDataSet = tblPartner
      LookupKeyFields = 'PARTNER_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'PARTNER_ID'
      Size = 30
    end
  end
  object wstblRacuni_plac: TwwTable
    Active = True
    Filtered = True
    OnCalcFields = wstblRacuni_placCalcFields
    OnFilterRecord = wstblRacuni_placFilterRecord
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'OBRAT_ID;DATUM_PLAC;TIP_PLACILO_ID;PARTNER_ID'
    TableName = 'RACUNI_PLACILA'
    ControlType.Strings = (
      'RACUN_ZAP;CustomEdit;'
      'STATUS;CustomEdit;wcmbStatus')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 25
    Top = 216
    object wstblRacuni_placRACUN_ID: TFloatField
      DisplayLabel = 'Raun'
      DisplayWidth = 8
      FieldName = 'RACUN_ID'
      Required = True
    end
    object wstblRacuni_placOpis_zapored: TStringField
      Calculated = True
      DisplayLabel = 'Zaporedni'
      DisplayWidth = 12
      FieldName = 'Opis_zapored'
      Size = 12
    end
    object wstblRacuni_placNazivPlacila: TStringField
      DisplayLabel = 'Plailo'
      DisplayWidth = 20
      FieldName = 'NazivPlacila'
      Lookup = True
      LookupDataSet = tblTip_placil
      LookupKeyFields = 'TIP_PLACILO_ID'
      LookupResultField = 'TIP_PLACILO'
      KeyFields = 'TIP_PLACILO_ID'
    end
    object wstblRacuni_placNazivPartnerja: TStringField
      DisplayLabel = 'Partner'
      DisplayWidth = 30
      FieldName = 'NazivPartnerja'
      Lookup = True
      LookupDataSet = tblPartner
      LookupKeyFields = 'PARTNER_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'PARTNER_ID'
      Size = 30
    end
    object wstblRacuni_placZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 10
      FieldName = 'ZNESEK'
    end
    object wstblRacuni_placRACUN_ZAP: TFloatField
      DisplayWidth = 10
      FieldName = 'RACUN_ZAP'
      Required = True
      Visible = False
    end
    object wstblRacuni_placTIP_PLACILO_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PLACILO_ID'
      Visible = False
    end
    object wstblRacuni_placPARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object wstblRacuni_placPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
      Required = True
      Visible = False
    end
    object wstblRacuni_placSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Visible = False
      Size = 30
    end
    object wstblRacuni_placNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      Visible = False
    end
    object wstblRacuni_placPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
      Visible = False
    end
    object wstblRacuni_placSTATUS: TFloatField
      FieldName = 'STATUS'
      Visible = False
    end
    object wstblRacuni_placDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
      Visible = False
    end
    object wstblRacuni_placOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object wstblRacuni_placOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object wstblRacuni_placREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Visible = False
    end
    object wstblRacuni_placDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      Visible = False
    end
    object wstblRacuni_placVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
  end
  object wstblRacFakt: TwwTable
    OnCalcFields = wstblRacFaktCalcFields
    ConnectionName = 'dbRecepc'
    TableName = 'RACUN_FAKTURA'
    ControlType.Strings = (
      'RACUN_ZAP;CustomEdit;wcmbZapored')
    SyncSQLByRange = False
    NarrowSearch = False
    ValidateWithMask = True
    Left = 113
    Top = 216
    object wstblRacFaktRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Raun'
      DisplayWidth = 8
      FieldName = 'RACUN_ID'
    end
    object wstblRacFaktOpis_zapored: TStringField
      Calculated = True
      DisplayLabel = 'Zaporedni'
      DisplayWidth = 12
      FieldName = 'Opis_zapored'
      Size = 12
    end
    object wstblRacFaktPARTNER_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Partner'
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
    end
    object wstblRacFaktNazivPartnerja: TStringField
      DisplayLabel = 'Naziv partnerja'
      DisplayWidth = 30
      FieldName = 'NazivPartnerja'
      Lookup = True
      LookupDataSet = tblPartner
      LookupKeyFields = 'PARTNER_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'PARTNER_ID'
      Size = 30
    end
    object wstblRacFaktZNESEK: TFloatField
      DisplayLabel = 'Znesek rauna'
      DisplayWidth = 10
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object wstblRacFaktRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Visible = False
    end
    object wstblRacFaktVRED_POPUST: TFloatField
      FieldName = 'VRED_POPUST'
      Visible = False
    end
    object wstblRacFaktSTATUS_PRENOS: TStringField
      FieldName = 'STATUS_PRENOS'
      Visible = False
      Size = 1
    end
    object wstblRacFaktSTATUS_FAKT: TStringField
      FieldName = 'STATUS_FAKT'
      Visible = False
      Size = 1
    end
    object wstblRacFaktOBRAT_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'OBRAT_ID'
    end
    object wstblRacFaktDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object wstblRacFaktPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
  end
  object ListaRacunov: TwwLookupDialog
    Selected.Strings = (
      'RACUN_ID'#9'8'#9'Raun'
      'Opis_zapored'#9'12'#9'Zaporedni'
      'NazivPlacila'#9'20'#9'Plailo'
      'NazivPartnerja'#9'30'#9'Partner'
      'ZNESEK'#9'10'#9'Znesek')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblRacuni_plac
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    OnInitDialog = ListaRacunovInitDialog
    Left = 24
    Top = 168
  end
  object ListaRacunFakture: TwwLookupDialog
    Selected.Strings = (
      'RACUN_ID'#9'8'#9'Raun'
      'Opis_zapored'#9'12'#9'Zaporedni'
      'PARTNER_ID'#9'10'#9'Partner'
      'NazivPartnerja'#9'30'#9'Naziv partnerja'
      'PROVIZIJA%'#9'10'#9'Provizija'
      'ZNESEK'#9'10'#9'Znesek rauna')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblRacFakt
    Caption = 'Pregled raunov za fakturiranje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    Left = 112
    Top = 168
  end
  object tblRacFakt: TFDTable
    ConnectionName = 'dbRecepc'
    TableName = 'RACUN_FAKTURA'
    Left = 192
    Top = 80
    object tblRacFaktRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Required = True
    end
    object tblRacFaktRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Required = True
    end
    object tblRacFaktZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object tblRacFaktVRED_POPUST: TFloatField
      FieldName = 'VRED_POPUST'
    end
    object tblRacFaktPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRacFaktPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblRacFaktSTATUS_PRENOS: TStringField
      FieldName = 'STATUS_PRENOS'
      Size = 1
    end
    object tblRacFaktSTATUS_FAKT: TStringField
      FieldName = 'STATUS_FAKT'
      Size = 1
    end
    object tblRacFaktOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacFaktDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
  end
end
