object dmOdjava: TdmOdjava
  OnCreate = DataModuleCreate
  Left = 516
  Top = 204
  Height = 496
  Width = 639
  object tblRacuni: TFDTable
    OnCalcFields = tblRacuniCalcFields
    OnNewRecord = tblRacuniNewRecord
    OnPostError = tblRacuniPostError
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'RACUN_ID;RACUN_ZAP'
    TableName = 'RACUNI'
    UpdateOptions.UpdateMode = upWhereKeyOnly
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
      DisplayFormat = '##0.00'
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
      DisplayFormat = '##0.00'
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
      DisplayFormat = '##0.00'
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
      DisplayFormat = '##0.00'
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
      Size = 50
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
    object tblRacuniOpisGosta: TStringField
      DisplayWidth = 90
      FieldName = 'OpisGosta'
      Size = 90
      Calculated = True
    end
    object tblRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRacuniImeSkupine: TStringField
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
    object tblRacuniOpombaGosta: TStringField
      FieldName = 'OpombaGosta'
      Size = 255
      Calculated = True
    end
    object tblRacuniDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblRacuniNAZIV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV_PARTNER'
      Size = 80
    end
    object tblRacuniNASLOV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NASLOV_PARTNER'
      Size = 80
    end
    object tblRacuniKRAJ_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'KRAJ_PARTNER'
      Size = 80
    end
    object tblRacuniNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object tblRacuniSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object tblRacuniTipGosta: TIntegerField
      FieldName = 'TipGosta'
      Calculated = True
    end
    object tblRacuniOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
    object tblRacuniDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object tblRacuniTipPrograma: TIntegerField
      FieldName = 'TipPrograma'
      Calculated = True
    end
    object tblRacuniDAVCNAST: TStringField
      FieldName = 'DAVCNAST'
      Size = 24
    end
    object tblRacuniNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object tblRacuniROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
    end
    object tblRacuniVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 1
    end
    object tblRacuniDATUM_DDV: TDateTimeField
      FieldName = 'DATUM_DDV'
    end
    object tblRacuniDATUM_OD_IZP: TDateTimeField
      FieldName = 'DATUM_OD_IZP'
    end
    object tblRacuniDATUM_DO_IZP: TDateTimeField
      FieldName = 'DATUM_DO_IZP'
    end
    object tblRacuniPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblRacuniCRM_ID: TStringField
      FieldName = 'CRM_ID'
      Size = 24
    end
    object tblRacuniVRSTA_PROMETA_ID: TFloatField
      DisplayLabel = 'Pavsal'
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object tblRacuniProdajniKanal: TIntegerField
      FieldName = 'ProdajniKanal'
      Calculated = True
    end
    object tblRacuniDrzava: TIntegerField
      FieldName = 'Drzava'
      Calculated = True
    end
    object tblRacuniJeCRM: TIntegerField
      FieldName = 'JeCRM'
      Calculated = True
    end
    object tblRacuniCrmRazred: TIntegerField
      FieldName = 'CrmRazred'
      Calculated = True
    end
    object tblRacuniJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
    end
    object tblRacuniF_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
    end
    object tblRacuniF_OZNAKA_DU: TStringField
      FieldName = 'F_OZNAKA_DU'
      Size = 40
    end
    object tblRacuniF_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
    end
    object tblRacuniF_PODPIS: TStringField
      FieldName = 'F_PODPIS'
      Size = 40
    end
    object tblRacuniF_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
    end
  end
  object dsRacuni_stor: TDataSource
    DataSet = tblRacuni_stor
    Left = 100
    Top = 60
  end
  object dsRacuni_plac: TDataSource
    DataSet = tblRacuni_plac
    Left = 200
    Top = 60
  end
  object wstblGosti: TwwTable
    OnCalcFields = wstblGostiCalcFields
    ConnectionName = 'dbRecepc'
    IndexFieldNames = 'NAZIV'
    TableName = 'GOST'
    UpdateOptions.UpdateMode = upWhereKeyOnly
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 336
    Top = 216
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
      Size = 3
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
      Size = 60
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
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Visible = False
      Size = 255
    end
  end
  object ListaRacunov: TwwLookupDialog
    Selected.Strings = (
      'RACUN_ID'#9'7'#9'Raun'#9'F'
      'Opis_zapored'#9'10'#9'Zaporedni'#9'F'
      'ImeGosta'#9'25'#9'Ime gosta'#9'F'
      'ImeSkupine'#9'20'#9'Skupina'#9'F'
      'PRIJAVA_ID'#9'7'#9'Prijava'#9'F'
      'Opis_status'#9'12'#9'Status'#9'F'
      'Opis_vrsta'#9'8'#9'Vrsta'#9'F'
      'DATUM_RACUNA'#9'15'#9'Datum rauna'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel, opGroupControls]
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wsqlRacuni
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnInitDialog = ListaRacunovInitDialog
    Left = 264
    Top = 168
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
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = wstblGosti
    Caption = 'Pregled gostov'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    OnUserButton1Click = ListaGostovUserButton1Click
    OnUserButton2Click = ListaGostovUserButton2Click
    OnInitDialog = ListaGostovInitDialog
    Left = 336
    Top = 168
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
    Top = 168
  end
  object dsRacuni: TDataSource
    AutoEdit = False
    DataSet = tblRacuni
    Left = 24
    Top = 64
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
      
        'select VRSTA_STORITVE,STORITEV_ID,KOLICINA,CENA_SIT,BON_ID,WLAN_' +
        'ID'
      'from RACUN_STORITVE'
      'where STATUS=:Stat and'
      '      VRSTA_STORITVE>=:VrsOd and'
      '      VRSTA_STORITVE<=:VrsDo and'
      '      RACUN_ID=:Rac and'
      '      RACUN_ZAP=:Zap      '
      '')
    Params.Data = {
      01000500045374617400030400000000000000055672734F6400030400000000
      00000005567273446F0003040000000000000003526163000304000000000000
      00035A617000030400000000000000}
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
    object sqlStorVRacunuBON_ID: TStringField
      FieldName = 'BON_ID'

      Size = 24
    end
    object sqlStorVRacunuWLAN_ID: TFloatField
      FieldName = 'WLAN_ID'

    end
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID,DAT_PRI, DAT_ODH'
      'from PRIJAVA'
      'where OBRAT_ID=:Obrat and'
      '      SKUPINA_ID=:Skup and'
      '      REZERVACIJA_ID=:Rez and'
      '      PRIJAVLJEN <> '#39'S'#39' and'
      '      GOST_ID <> 0')
    Params.Data = {
      01000300054F627261740003040000000000000004536B757000030400000000
      0000000352657A00030400000000000000}
    Left = 32
    Top = 272
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_skupiniDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'

    end
    object sqlPrijave_v_skupiniDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'

    end
  end
  object wsqlRacuni: TFDQuery
    OnCalcFields = wsqlRacuniCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, GOST_ID, PRIJAVA_ID,'
      '       DATUM_RACUNA, STATUS, HOTEL_PROST,PARTNER_ID,'
      '       NAZIV_GOST'
      'from RACUNI'
      'where OBRAT_ID = :Obrat'
      'order by RACUN_ID')
    Params.Data = {01000100054F6272617400030400010000000001}
    ValidateWithMask = True
    Left = 264
    Top = 220
    object wsqlRacuniRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Raun'
      DisplayWidth = 7
      FieldName = 'RACUN_ID'

    end
    object wsqlRacuniOpis_zapored: TStringField
      DisplayLabel = 'Zaporedni'
      DisplayWidth = 10
      FieldName = 'Opis_zapored'
      Size = 12
      Calculated = True
    end
    object wsqlRacuniImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 25
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object wsqlRacuniImeSkupine: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 20
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
    object wsqlRacuniPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijava'
      DisplayWidth = 7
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
      DisplayWidth = 8
      FieldName = 'Opis_vrsta'
      Size = 10
      Calculated = True
    end
    object wsqlRacuniDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Datum rauna'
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
    object wsqlRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'

      Visible = False
    end
    object wsqlRacuniNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'

      Visible = False
      Size = 50
    end
  end
  object sqlStorRacuna: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      
        '       cast(substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_cha' +
        'r(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_cha' +
        'r(STORITEV.VRSTA_STORITVE)))),1,2) as varchar(2)) POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST,'
      '       SkupVred.VREDNOST'
      'from RACUN_STORITVE,STORITEV,'
      
        '     (select substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_ch' +
        'ar(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_ch' +
        'ar(STORITEV.VRSTA_STORITVE)))),1,2) POPUST_VRSTA,'
      
        '             sum(decode(nvl(STORITEV.NI_POPUST,0),1, 0, RACUN_ST' +
        'ORITVE.KOLICINA) *'
      
        '      '#9'         (RACUN_STORITVE.CENA_SIT - nvl(RACUN_STORITVE.CE' +
        'NA_TAKSE,0))) Vrednost'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        '      group by substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_' +
        'char(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_' +
        'char(STORITEV.VRSTA_STORITVE)))),1,2)'
      '     ) SkupVred'
      'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      
        '      substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)))),1,2) = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D')
    Params.Data = {
      010004000352616300030400000000000000035A617000030400000000000000
      0352616300030400000000000000035A617000030400000000000000}
    Left = 340
    Top = 388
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
    object sqlStorRacunaPOPUST_VRSTA: TStringField
      FieldName = 'POPUST_VRSTA'

      Size = 2
    end
    object sqlStorRacunaNI_POPUST: TFloatField
      FieldName = 'NI_POPUST'
    end
    object sqlStorRacunaVREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
  end
  object sqlAutoOdjava: TFDQuery
    OnCalcFields = sqlAutoOdjavaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT distinct PRIJAVA.PRIJAVA_ID,RACUNI.RACUN_ID'
      'FROM PRIJAVA,RACUNI'
      'WHERE PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND'
      '      PRIJAVA.OBRAT_ID =:Obrat AND'
      '      PRIJAVA.DAT_ODH =:Datum AND'
      '      PRIJAVA.PRIJAVA_ID = RACUNI.PRIJAVA_ID AND'
      '      RACUNI.HOTEL_PROST = 0 AND'
      '      (RACUNI.STATUS BETWEEN 1 AND 2) AND'
      '      RACUNI.DATUM_DO =:Datum'
      'ORDER BY PRIJAVA.PRIJAVA_ID,RACUNI.RACUN_ID')
    Params.Data = {
      01000300054F6272617400030400130F2000000105446174756D000B08000000
      48C2EBB0CC42000105446174756D000B0800000048C2EBB0CC420001}
    Left = 32
    Top = 336
    object sqlAutoOdjavaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
    object sqlAutoOdjavaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'

    end
    object sqlAutoOdjavaDolg: TFloatField
      FieldName = 'Dolg'
      Calculated = True
    end
  end
  object sqlPrijava: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,PRIJAVLJEN,STATUS,NAC_OBR_STORITEV,'
      '       DAT_ZAC,DAT_KON,OBLIKA_STORITVE,'
      '       CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA'
      'from PREMESTITEV'
      'where PRIJAVLJEN <> '#39'S'#39' and'
      '      NAC_OBR_STORITEV = 0 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 204
    Top = 336
    object sqlPrijavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijavaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPrijavaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrijavaDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijavaDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijavaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrijavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijavaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'

    end
    object sqlPrijavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlPrijavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where HOTEL_PROST = 0 AND'
      '      (STATUS BETWEEN 1 AND 2) AND'
      '      PRIJAVA_ID = :Prijava')
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 276
    Top = 336
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
  end
  object wsqlGosti: TFDQuery
    OnCalcFields = wsqlGostiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.*,'
      '       DRZAVA.OZNAKA as OznakaDrzave,'
      '       PARTNER.NAZIV as SkupinaGosta,'
      '       PRIJAVA.OBRAT_ID,PRIJAVA.PRIJAVA_ID,PRIJAVA.PRIJAVLJEN'
      'from GOST,DRZAVA,PRIJAVA,PARTNER'
      'where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.GOST_ID=GOST.GOST_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID(+) AND'
      '      PRIJAVA.PRIJAVLJEN='#39'D'#39' AND'
      '      PRIJAVA.OBRAT_ID>=:OdObr and'
      '      PRIJAVA.OBRAT_ID<=:DoObr'
      'order by GOST.NAZIV')
    Params.Data = {
      01000200054F644F62720003040000000000000105446F4F627200030400FFE0
      F5050001}
    ValidateWithMask = True
    Left = 334
    Top = 266
    object wsqlGostiPrijavaGosta: TStringField
      DisplayLabel = 'Prijavljen'
      DisplayWidth = 10
      FieldName = 'PrijavaGosta'
      Calculated = True
    end
    object wsqlGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object wsqlGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object wsqlGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      Size = 3
    end
    object wsqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object wsqlGostiSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object wsqlGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object wsqlGostiEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object wsqlGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object wsqlGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object wsqlGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object wsqlGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object wsqlGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object wsqlGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object wsqlGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Size = 40
    end
    object wsqlGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object wsqlGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object wsqlGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
    end
    object wsqlGostiSTAN: TFloatField
      FieldName = 'STAN'
    end
    object wsqlGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object wsqlGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object wsqlGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object wsqlGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object wsqlGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object wsqlGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object wsqlGostiINTERES: TFloatField
      FieldName = 'INTERES'
    end
    object wsqlGostiOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object wsqlGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
    object wsqlGostiTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object wsqlGostiFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object wsqlGostiEMAIL: TStringField
      DisplayWidth = 50
      FieldName = 'EMAIL'
      Size = 50
    end
    object wsqlGostiOZNAKADRZAVE: TStringField
      FieldName = 'OZNAKADRZAVE'
      Size = 5
    end
    object wsqlGostiSKUPINAGOSTA: TStringField
      FieldName = 'SKUPINAGOSTA'
      Size = 80
    end
    object wsqlGostiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object wsqlGostiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object wsqlGostiPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object wsqlGostiObratGosta: TStringField
      FieldName = 'ObratGosta'
      Calculated = True
    end
  end
  object sqlAkontacija: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 340
    Top = 336
  end
  object sqlRezerv_popusti: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 428
    Top = 336
  end
  object sqlNePrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT * FROM'
      
        '(SELECT MAX(SUBSTR(GOST.NAZIV,1,35)) Naziv, MAX(SUBSTR(TO_CHAR(P' +
        'REMESTITEV.PROSTOR_ID),1,6)) Soba,'
      
        '        MAX(TRUNC(PRIJAVA.DAT_PRI)) Prihod, MAX(PRIJAVA.DAT_ODH)' +
        ' Odhod,'
      
        '        MAX(PRIJAVA.PRIJAVLJEN) Prijavlen, MAX(PRIJAVA.PRIJAVA_I' +
        'D) Prijava_ID, GOST.GOST_ID Gost_ID, COUNT(*) AS CNT'
      ' FROM PREMESTITEV,PRIJAVA, GOST'
      ' WHERE PREMESTITEV.OBRAT_ID=:Obrat'
      '   AND PREMESTITEV.VRSTA_STORITVE=3'
      '   AND (PREMESTITEV.PRIJAVLJEN='#39'D'#39' OR'
      '       (PREMESTITEV.PRIJAVLJEN='#39'N'#39' AND PRIJAVA.DAT_ODH>=:Danes))'
      '   AND PREMESTITEV.STATUS='#39'A'#39' AND PREMESTITEV.PROSTOR_ID=:Soba'
      '   AND PRIJAVA.OBRAT_ID=PREMESTITEV.OBRAT_ID'
      
        '   AND PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID AND GOST.GOST_I' +
        'D=PRIJAVA.GOST_ID'
      ' GROUP BY GOST.GOST_ID ) C'
      'WHERE C.CNT = 1 AND C.Prijavlen<>'#39'D'#39
      'ORDER BY NAZIV'
      '')
    Params.Data = {
      01000300054F62726174000304000000000000000544616E6573000B08000000
      2C845D40CB42000004536F626100030400000000000000}
    Left = 232
    Top = 272
    object sqlNePrijave_v_sobiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 35
    end
    object sqlNePrijave_v_sobiSOBA: TStringField
      FieldName = 'SOBA'
      Size = 6
    end
    object sqlNePrijave_v_sobiPRIHOD: TDateTimeField
      FieldName = 'PRIHOD'
    end
    object sqlNePrijave_v_sobiODHOD: TDateTimeField
      FieldName = 'ODHOD'
    end
    object sqlNePrijave_v_sobiPRIJAVLEN: TStringField
      FieldName = 'PRIJAVLEN'
      Size = 1
    end
    object sqlNePrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlNePrijave_v_sobiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlNePrijave_v_sobiCNT: TFloatField
      FieldName = 'CNT'
    end
  end
  object sqlAutoOdjAgenc: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, PRIJAVA.REZERVACIJA_ID, PRIJAVA.SKUPI' +
        'NA_ID,'
      
        '       REZERVACIJA.PLACILO_ID, REZERVACIJA.DOKUMENT, RACUNI.RACU' +
        'N_ID'
      'FROM PRIJAVA,REZERVACIJA,RACUNI'
      'WHERE PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND'
      '      PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID AND'
      '      PRIJAVA.OBRAT_ID =:Obrat AND'
      '      PRIJAVA.DAT_ODH =:Datum AND'
      '      PRIJAVA.PRIJAVA_ID = RACUNI.PRIJAVA_ID(+) AND'
      '      RACUNI.HOTEL_PROST(+) = 0 AND'
      '      (RACUNI.STATUS(+) BETWEEN 1 AND 2) AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <> 0 AND'
      '      nvl(REZERVACIJA.PLACILO_ID,0) <> 0 AND'
      '      nvl(REZERVACIJA.DOKUMENT,'#39' '#39') <> '#39' '#39
      'order by PRIJAVA.REZERVACIJA_ID, PRIJAVA.SKUPINA_ID,'
      '         RACUNI.RACUN_ID,PRIJAVA.PRIJAVA_ID'
      '')
    Params.Data = {
      01000200054F6272617400030400130F2000000105446174756D000B08000000
      48C2EBB0CC420001}
    Left = 108
    Top = 332
    object sqlAutoOdjAgencPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlAutoOdjAgencREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlAutoOdjAgencSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object sqlAutoOdjAgencPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
    end
    object sqlAutoOdjAgencDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      Size = 30
    end
    object sqlAutoOdjAgencRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
  end
  object wtblPopusti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POPUST.POPUST_ID,POPUST.NAZIV,POPUST.ODSTOTEK,'
      '       VRSTA_STORITVE.NAZIV as STATUS'
      'from POPUST,VRSTA_STORITVE'
      'where POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE'
      '  and POPUST.VRSTA='#39'R'#39
      'order by POPUST.NAZIV')
    ValidateWithMask = True
    Left = 418
    Top = 18
    object wtblPopustiNAZIV: TStringField
      DisplayLabel = 'Naziv popusta'
      DisplayWidth = 30
      FieldName = 'NAZIV'

      Size = 30
    end
    object wtblPopustiODSTOTEK: TFloatField
      DisplayLabel = '%'
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'

    end
    object wtblPopustiSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 10
      FieldName = 'STATUS'

      Size = 30
    end
    object wtblPopustiPOPUST_ID: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 10
      FieldName = 'POPUST_ID'

      Visible = False
    end
  end
  object tblP_tip: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POPUST.POPUST_ID,POPUST.NAZIV,'
      
        '       case nvl(TIP_GOST_POPUST.ODSTOTEK,0) when 0 then POPUST.O' +
        'DSTOTEK else TIP_GOST_POPUST.ODSTOTEK end as ODSTOTEK,'
      '       VRSTA_STORITVE.NAZIV as STATUS'
      'from TIP_GOST_POPUST,POPUST,VRSTA_STORITVE'
      'where POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE'
      '  and TIP_GOST_POPUST.POPUST_ID = POPUST.POPUST_ID'
      '  and TIP_GOST_POPUST.TIP_GOST_ID = :TipG'
      '  and (nvl(TIP_GOST_POPUST.OBRAT_ID,0) = 0 OR '
      '       TIP_GOST_POPUST.OBRAT_ID = :Obrat)')
    Params.Data = {01000200045469704700000000054F6272617400000000}
    ValidateWithMask = True
    Left = 472
    Top = 18
  end
  object sqlLomljenCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      
        'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA' +
        ') as CENA'
      'from CENIK,CENIK_SEST,CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = :Val'
      '  and CENIK_SEST.VRSTA_STORITVE < 5'
      '  and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID=:Obrat'
      '                           and POGODBA_ID=:Pog)'
      'group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      'union'
      
        'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,SUM(CENIK_SESTAV_VR.CENA' +
        ') as CENA'
      'from CENIK,CENIK_SEST,CENIK_SESTAV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = :Val'
      '  and CENIK_SEST.VRSTA_STORITVE < 5'
      '  and CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD < :Dat_do'
      'group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      ') C'
      'order by DAT_VELJ_OD')
    Params.Data = {
      01000F000356616C0003040000000000000003506F6700030400000000000000
      054F627261740003040000000000000005567273746100030400000000000000
      0453746F7200030400000000000000064461745F6F64000B080000002C845D40
      CB420000054F627261740003040000000000000003506F670003040000000000
      00000356616C0003040000000000000003506F6700030400000000000000054F
      6272617400030400000000000000055672737461000304000000000000000453
      746F7200030400000000000000064461745F6F64000B080000002C845D40CB42
      0000064461745F646F000B080000002C845D40CB420000}
    Left = 492
    Top = 284
    object sqlLomljenCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlLomljenCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object sqlLomljenCenikCENA: TFloatField
      FieldName = 'CENA'
    end
  end
  object tblRacuni_stor: TFDQuery
    OnCalcFields = tblRacuni_storCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      'order by'
      '  VRSTA_STORITVE,STORITEV_ID,CENA_SIT')
    Params.Data = {
      010002000352616300030400000000000000035A617000030400000000000000}
    Left = 100
    Top = 16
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
    object tblRacuni_storZnesekStor_VLT: TFloatField
      FieldName = 'ZnesekStor_VLT'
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
    object tblRacuni_storVEZA_ID: TFloatField
      FieldName = 'VEZA_ID'

    end
    object tblRacuni_storSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'

    end
    object tblRacuni_storStrMesto: TStringField
      FieldName = 'StrMesto'
      Size = 30
      Calculated = True
    end
    object tblRacuni_storBON_ID: TStringField
      FieldName = 'BON_ID'

      Size = 24
    end
    object tblRacuni_storCENA_ORG: TFloatField
      FieldName = 'CENA_ORG'

    end
    object tblRacuni_storDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'

    end
    object tblRacuni_storTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'

    end
    object tblRacuni_storTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'

    end
    object tblRacuni_storTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'

    end
    object tblRacuni_storVRED_CRM: TFloatField
      FieldName = 'VRED_CRM'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storCENA_CRM: TFloatField
      FieldName = 'CENA_CRM'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storKORISTI_CRM: TFloatField
      FieldName = 'KORISTI_CRM'

      DisplayFormat = '##,###,##0.00'
    end
  end
  object tblPrijave: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from PRIJAVA'
      'where OBRAT_ID=:Obrat'
      '  and PRIJAVA_ID=:Prij'
      ''
      ' ')
    Params.Data = {
      01000200054F6272617400030400000000000000045072696A00030400000000
      000000}
    Left = 32
    Top = 222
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
    object tblPrijaveDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'

    end
    object tblPrijaveDATUM_ODHODA: TDateTimeField
      FieldName = 'DATUM_ODHODA'

    end
    object tblPrijavePLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'

    end
  end
  object tblPrijave_gib: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from PREMESTITEV'
      'where PRIJAVA_ID=:Prij'
      'order by PRIJAVA_ID,PREMESTITEV_ID'
      '')
    Params.Data = {01000100045072696A00030400000000000000}
    Left = 96
    Top = 210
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
    object tblPrijave_gibOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
    object tblPrijave_gibOBROKI: TStringField
      FieldName = 'OBROKI'

      Size = 3
    end
    object tblPrijave_gibRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'

    end
  end
  object wtblTip_placil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select * from PLACILO where ZAVEZANEC in (0,1) order by TIP_PLAC' +
        'ILO_ID')
    ValidateWithMask = True
    Left = 472
    Top = 62
  end
  object wstblProstori: TFDQuery
    OnCalcFields = wstblProstoriCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PROSTOR'
      'where VRSTA_PROSTORA=0'
      '  and STATUS_PROSTOR=1'
      '  and OBRAT_ID=:Obr'
      'order by PROSTOR_ID')
    Params.Data = {01000100034F627200030400000000000000}
    ValidateWithMask = True
    Left = 416
    Top = 216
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
  object tblRacuni_plac: TFDQuery
    BeforeCancel = tblRacuni_placBeforeCancel
    BeforeDelete = tblRacuni_placBeforeDelete
    OnCalcFields = tblRacuni_placCalcFields
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM RACUNI_PLACILA'
      'WHERE RACUN_ID=:Rac AND RACUN_ZAP=:Zap'
      'ORDER BY TIP_PLACILO_ID,PARTNER_ID,POZICIJA')
    Params.Data = {
      010002000352616300030400000000000000035A617000030400000000000000}
    Left = 198
    Top = 12
    object tblRacuni_placRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'

    end
    object tblRacuni_placRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'

    end
    object tblRacuni_placPOZICIJA: TFloatField
      FieldName = 'POZICIJA'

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
      Alignment = taLeftJustify
      FieldName = 'REZERVACIJA_ID'

    end
    object tblRacuni_placDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'

      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placDEVIZNI_NETO_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_NETO_ZNESEK'

      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_placVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object tblRacuni_placDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'

    end
    object tblRacuni_placOznakaValute: TStringField
      DisplayWidth = 5
      FieldName = 'OznakaValute'
      Size = 5
      Calculated = True
    end
    object tblRacuni_placNazivPartnerja: TStringField
      DisplayWidth = 30
      FieldName = 'NazivPartnerja'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivPlacila: TStringField
      DisplayWidth = 20
      FieldName = 'NazivPlacila'
      Calculated = True
    end
    object tblRacuni_placPopust_id: TIntegerField
      FieldName = 'Popust_id'
      Calculated = True
    end
    object tblRacuni_placSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'

    end
    object tblRacuni_placDatumObroka: TDateField
      DisplayLabel = ' '
      FieldName = 'DatumObroka'
      Calculated = True
    end
    object tblRacuni_placPREJEMEK: TFloatField
      FieldName = 'PREJEMEK'

    end
    object tblRacuni_placTECAJ: TFloatField
      FieldName = 'TECAJ'

    end
    object tblRacuni_placRCP_PLACILO_ID: TFloatField
      FieldName = 'RCP_PLACILO_ID'

    end
    object tblRacuni_placVRSTA_REKLAME: TFloatField
      FieldName = 'VRSTA_REKLAME'

    end
    object tblRacuni_placSTR_MESTO: TFloatField
      FieldName = 'STR_MESTO'

    end
    object tblRacuni_placLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'

    end
    object tblRacuni_placSTAT_NALOG: TFloatField
      FieldName = 'STAT_NALOG'

    end
    object tblRacuni_placNazivVrstaReklame: TStringField
      FieldName = 'NazivVrstaReklame'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStrMesto: TStringField
      FieldName = 'NazivStrMesto'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivLikvidator: TStringField
      FieldName = 'NazivLikvidator'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStatNalog: TStringField
      FieldName = 'NazivStatNalog'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
  end
  object sqlTaksa: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK.STORITEV_ID, '
      
        '       STORITEV.PLANSKA_CENA as LETO_OD, STORITEV.MINIMALNACENA ' +
        'as LETO_DO,'
      '       STORITEV.MAX_POPUST as OPROSCEN,'
      '       CENIK_VR.CENA as CenaStoritve'
      'from CENIK, CENIK_VR, STORITEV'
      'where CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Valuta'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obr'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= Trunc(SysDate)'
      '                             and OBRAT_ID=:Obr'
      '                             and POGODBA_ID=:Pog)'
      'order by CENIK.STORITEV_ID')
    Params.Data = {
      010006000656616C7574610003040000000000000003506F6700030400000000
      000000034F627200030400000000000000055672737461000304000000000000
      00034F62720003040000000000000003506F6700030400000000000000}
    Left = 508
    Top = 150
    object sqlTaksaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlTaksaLETO_OD: TFloatField
      FieldName = 'LETO_OD'
    end
    object sqlTaksaLETO_DO: TFloatField
      FieldName = 'LETO_DO'
    end
    object sqlTaksaCENASTORITVE: TFloatField
      FieldName = 'CENASTORITVE'
    end
    object sqlTaksaOPROSCEN: TFloatField
      FieldName = 'OPROSCEN'
    end
  end
  object sqlSR_MsSql: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      '       SUBSTRING(ltrim('
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END ),1,2) POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST,'
      '       SkupVred.VREDNOST'
      'from RACUN_STORITVE, STORITEV,'
      '     (select SUBSTRING(ltrim('
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END ),1,2) POPUST_VRSTA,'
      
        '       sum(CASE ISNULL(STORITEV.NI_POPUST,0) WHEN 1  THEN  0  EL' +
        'SE  RACUN_STORITVE.KOLICINA END  *'
      
        '           (RACUN_STORITVE.CENA_SIT - ISNULL(RACUN_STORITVE.CENA' +
        '_TAKSE,0))) Vrednost'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '      group by SUBSTRING(ltrim('
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END ),1,2)'
      '     ) SkupVred'
      'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '      SUBSTRING(ltrim('
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END ),1,2) = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap')
    Params.Data = {
      010004000352616300030400000000000000035A617000030400000000000000
      0352616300030400000000000000035A617000030400000000000000}
    Left = 472
    Top = 386
  end
  object tblRacuni_pom: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      
        'select RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GOS' +
        'T_ID, OBRAT_ID,'
      '       OSEBA_ID, DATUM_OD, DATUM_DO, DATUM_RACUNA,'
      
        '       POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPU' +
        'ST_1,'
      
        '       POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPU' +
        'ST_2,'
      
        '       POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPU' +
        'ST_3,'
      
        '       POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPU' +
        'ST_4,'
      
        '       VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA, TIP' +
        '_PLACILO_ID,'
      
        '       PARTNER_ID, SKUPINA_ID, OPOMBA, DOKUMENT_ID, NOSILEC_ID, ' +
        'ROK_PLACILA'
      'from RACUNI'
      '')
    Left = 26
    Top = 110
    object tblRacuni_pomRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'

    end
    object tblRacuni_pomRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'

    end
    object tblRacuni_pomHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'

    end
    object tblRacuni_pomSTATUS: TFloatField
      FieldName = 'STATUS'

    end
    object tblRacuni_pomPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
    object tblRacuni_pomGOST_ID: TFloatField
      FieldName = 'GOST_ID'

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
    object tblRacuni_pomTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object tblRacuni_pomPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'

    end
    object tblRacuni_pomSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'

    end
    object tblRacuni_pomOPOMBA: TStringField
      FieldName = 'OPOMBA'

      Size = 150
    end
    object tblRacuni_pomDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'

    end
    object tblRacuni_pomNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'

    end
    object tblRacuni_pomROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'

    end
  end
  object tblP_obr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POPUST.POPUST_ID,POPUST.NAZIV,'
      
        '       decode(nvl(POPUST_OBRAT.ODSTOTEK,0),0,POPUST.ODSTOTEK,POP' +
        'UST_OBRAT.ODSTOTEK) as ODSTOTEK,'
      '       VRSTA_STORITVE.NAZIV as STATUS'
      'from POPUST,POPUST_OBRAT,VRSTA_STORITVE'
      'where POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE'
      '  and POPUST.VRSTA='#39'R'#39
      '  and POPUST.POPUST_ID=POPUST_OBRAT.POPUST_ID'
      '  and POPUST_OBRAT.OBRAT_ID=:Obrat'
      'order by POPUST.NAZIV'
      '')
    Params.Data = {01000100054F6272617400000000}
    ValidateWithMask = True
    Left = 532
    Top = 18
  end
  object sqlAutoPavsal: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select   POGODBA.POGODBA_ID, POGODBA.POG_PARTNER_ID PARTNER_ID,'
      
        '         PARTNER.NAZIV, POGODBA.DAT_VELJ_OD, POGODBA.DAT_VELJ_DO' +
        ','
      '         POGODBA.ZNESEK, POGODBA.NAC_OBR, POGODBA.INTERVAL_OBR,'
      '         ZAKUP.PROSTOR_ID'
      '    from POGODBA, PARTNER,'
      '         (select ZAKUP.POGODBA_ID, ZAKUP.PROSTOR_ID'
      '            from ZAKUP'
      '           where OBRAT_ID = :Obrat'
      '             and DATUM_OD <= :Datum'
      '             and DATUM_DO >= :Datum) ZAKUP'
      '   where POGODBA.POG_PARTNER_ID = PARTNER.PARTNER_ID'
      '     and POGODBA.POGODBA_ID = ZAKUP.POGODBA_ID'
      '     and POGODBA.DAT_VELJ_DO >= :Datum'
      '     and NVL( POGODBA.NAC_OBR, 0) = 0'
      '     and NVL (POGODBA.STATUS, '#39'P'#39') = :Stat'
      'order by POGODBA.POGODBA_ID')
    Params.Data = {
      01000500054F6272617400030400130F2000000105446174756D000B08000000
      48C2EBB0CC42000105446174756D000B0800000048C2EBB0CC42000105446174
      756D000B0800000048C2EBB0CC42000104537461740001020030000000}
    Left = 106
    Top = 376
    object sqlAutoPavsalPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlAutoPavsalPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlAutoPavsalNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlAutoPavsalDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object sqlAutoPavsalDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
    object sqlAutoPavsalZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sqlAutoPavsalNAC_OBR: TFloatField
      FieldName = 'NAC_OBR'
    end
    object sqlAutoPavsalINTERVAL_OBR: TFloatField
      FieldName = 'INTERVAL_OBR'
    end
    object sqlAutoPavsalPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object sqlPremest_obr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, PREM' +
        'ESTITEV.CENIK_AI,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.P' +
        'OPUST_ODS, PREMESTITEV.VALUTA_ID,'
      
        '       PREMESTITEV.KOLICINA, DATUM.DATUM as DAT_ZAC, DATUM.DATUM' +
        '+1 as DAT_KON,'
      '       PREMESTITEV.STATUS, PREMESTITEV.PRIJAVLJEN,'
      
        '       PREMESTITEV.OBLIKA_STORITVE, PREMESTITEV.IZPIS_DANE, PREM' +
        'ESTITEV.NAC_OBR_STORITEV,'
      
        '       PREMESTITEV.RACUN_ID_PLACILO, PREMESTITEV.RACUN_ZAP_PLACI' +
        'LO, PREMESTITEV.OSEBA_ID,'
      '       PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID'
      'from PREMESTITEV, DATUM'
      
        'where DATUM.DATUM between trunc(PREMESTITEV.DAT_ZAC) AND PREMEST' +
        'ITEV.DAT_KON-1'
      '  and PRIJAVA_ID=:Prij'
      '  and vrsta_storitve=3'
      'union all'
      'select PRIJAVA_ID, PREMESTITEV_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, CENIK_AI,'
      '       CENA_SIT, CENA_VLT, POPUST_ODS, VALUTA_ID,'
      '       KOLICINA, DAT_ZAC, DAT_KON, STATUS, PRIJAVLJEN,'
      
        '       OBLIKA_STORITVE, IZPIS_DANE, NAC_OBR_STORITEV, RACUN_ID_P' +
        'LACILO, RACUN_ZAP_PLACILO, OSEBA_ID,'
      '       PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID'
      'from PREMESTITEV'
      'where PRIJAVA_ID=:Prij'
      '  and VRSTA_STORITVE<>3'
      'order by PRIJAVA_ID,PREMESTITEV_ID'
      '')
    Params.Data = {
      01000200045072696A00030400000000000000045072696A0003040000000000
      0000}
    Left = 178
    Top = 208
    object sqlPremest_obrPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
    object sqlPremest_obrPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'

    end
    object sqlPremest_obrVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlPremest_obrSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlPremest_obrCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sqlPremest_obrCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'

    end
    object sqlPremest_obrCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'

    end
    object sqlPremest_obrPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'

    end
    object sqlPremest_obrVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlPremest_obrKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqlPremest_obrDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'

    end
    object sqlPremest_obrDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'

    end
    object sqlPremest_obrSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 1
    end
    object sqlPremest_obrPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'

      Size = 1
    end
    object sqlPremest_obrOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'

    end
    object sqlPremest_obrIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'

    end
    object sqlPremest_obrNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'

    end
    object sqlPremest_obrRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'

    end
    object sqlPremest_obrRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'

    end
    object sqlPremest_obrOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

    end
    object sqlPremest_obrPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPremest_obrRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
    end
  end
  object sql_Kor_CRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP, RACUN_' +
        'STORITVE.POZICIJA,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID' +
        ','
      
        '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.KOLICINA, RACUN_S' +
        'TORITVE.VREDNOST_POPUSTA,'
      
        '       RACUN_STORITVE.CENIK_AI, CENIK_VR.VALUTA_ID, CENIK_VR.CEN' +
        'A as CENA_CRM'
      'from RACUN_STORITVE, CENIK_VR'
      'where RACUN_STORITVE.CENIK_AI = CENIK_VR.SES_CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Valuta'
      '  and RACUN_STORITVE.VRSTA_STORITVE = 3'
      '  and RACUN_STORITVE.RACUN_ID = :R_id'
      '  and RACUN_STORITVE.RACUN_ZAP = :R_zap')
    Params.Data = {
      010003000656616C7574610003040000000000000004525F6964000304000000
      0000000005525F7A617000030400000000000000}
    Left = 314
    Top = 14
    object sql_Kor_CRMRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'

    end
    object sql_Kor_CRMRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'

    end
    object sql_Kor_CRMPOZICIJA: TFloatField
      FieldName = 'POZICIJA'

    end
    object sql_Kor_CRMVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sql_Kor_CRMSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sql_Kor_CRMCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'

    end
    object sql_Kor_CRMKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sql_Kor_CRMVREDNOST_POPUSTA: TFloatField
      FieldName = 'VREDNOST_POPUSTA'

    end
    object sql_Kor_CRMCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sql_Kor_CRMVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sql_Kor_CRMCENA_CRM: TFloatField
      FieldName = 'CENA_CRM'

    end
  end
  object sqlZdrPaket: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DAVE' +
        'K_PROC, sum(A.Vr_ZA_VPIS) as CENA'
      'from ('
      
        'select CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, STORITEV.TARIFA_' +
        'ID,'
      
        '       CENIK_SEST.KOLICINA, CS.CENA as CENA, SkupCena.CENA as C_' +
        'SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CS.CENA*CEN' +
        'IK_SEST.KOLICINA), :VrPaket * CENIK_SEST.KOLICINA / SkupCena.CNT' +
        '),'
      
        '                                (CS.CENA*CENIK_SEST.KOLICINA) * ' +
        ':VrPaket / SkupCena.CENA ) as Vr_ZA_VPIS'
      'from CENIK, STORITEV, CENIK_SEST, CENIK C, CENIK_VR CS,'
      '    (select CS.VALUTA_ID, sum(CENIK_SEST.KOLICINA) CNT,'
      '            sum(CS.CENA*CENIK_SEST.KOLICINA) as CENA'
      '     from CENIK, CENIK_SEST, CENIK C,CENIK_VR CS'
      '     where CS.SES_CENIK_AI = C.CENIK_AI'
      '       and C.POGODBA_ID = CENIK.POGODBA_ID'
      '       and C.OBRAT_ID = CENIK.OBRAT_ID'
      '       and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '       and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '       and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '       and CENIK.CENIK_AI = :C_AI'
      '     group by CS.VALUTA_ID'
      #9') SkupCena'
      'where CS.SES_CENIK_AI = C.CENIK_AI'
      '  and CS.CENA <> 0'
      '  and CS.VALUTA_ID = :Val_id'
      '  and CS.VALUTA_ID = SkupCena.VALUTA_ID'
      '  and C.POGODBA_ID = CENIK.POGODBA_ID'
      '  and C.OBRAT_ID = CENIK.OBRAT_ID'
      '  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      ')A, TARIFA'
      'where A.TARIFA_ID = TARIFA.TARIFA_ID'
      
        'group by A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DA' +
        'VEK_PROC'
      '')
    Params.Data = {
      0100060007567250616B6574000608000000000000000000000007567250616B
      6574000608000000000000000000000007567250616B65740006080000000000
      00000000000004435F4149000304000000000000000656616C5F696400030400
      00000000000004435F414900030400000000000000}
    Left = 316
    Top = 68
    object sqlZdrPaketVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlZdrPaketSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlZdrPaketTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sqlZdrPaketDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sqlZdrPaketCENA: TFloatField
      FieldName = 'CENA'
    end
  end
  object sqlZ_P_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DAVE' +
        'K_PROC, sum(A.Vr_ZA_VPIS) as CENA'
      'from ('
      
        'select CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, STORITEV.TARIFA_' +
        'ID,'
      
        '       CENIK_SEST.KOLICINA, CS.CENA as CENA, SkupCena.CENA as C_' +
        'SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CS.CENA*CEN' +
        'IK_SEST.KOLICINA), :VrPaket * CENIK_SEST.KOLICINA / SkupCena.CNT' +
        '),'
      
        '                                (CS.CENA*CENIK_SEST.KOLICINA) * ' +
        ':VrPaket / SkupCena.CENA ) as Vr_ZA_VPIS'
      'from CENIK, STORITEV, CENIK_SEST, CENIK C, CENIK_VR CS,'
      '    (select CS.VALUTA_ID, sum(CENIK_SEST.KOLICINA) CNT,'
      '            sum(CS.CENA*CENIK_SEST.KOLICINA) as CENA'
      '     from CENIK, CENIK_SEST, CENIK C,CENIK_VR CS'
      '     where CS.SES_CENIK_AI = C.CENIK_AI'
      '       and C.POGODBA_ID = CENIK.POGODBA_ID'
      '       and C.OBRAT_ID = CENIK.OBRAT_ID'
      '       and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '       and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '       and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      
        '       and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1' +
        ')'
      '       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '       and CENIK.CENIK_AI = :C_AI'
      '     group by CS.VALUTA_ID'
      #9') SkupCena'
      'where CS.SES_CENIK_AI = C.CENIK_AI'
      '  and CS.CENA <> 0'
      '  and CS.VALUTA_ID = :Val_id'
      '  and CS.VALUTA_ID = SkupCena.VALUTA_ID'
      '  and C.POGODBA_ID = CENIK.POGODBA_ID'
      '  and C.OBRAT_ID = CENIK.OBRAT_ID'
      '  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1)'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      ')A, TARIFA'
      'where A.TARIFA_ID = TARIFA.TARIFA_ID'
      
        'group by A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DA' +
        'VEK_PROC'
      '')
    Params.Data = {
      01000A0007567250616B6574000608000000000000000000000007567250616B
      6574000608000000000000000000000007567250616B65740006080000000000
      000000000000064F626C696B6100000000064F626C696B610000000004435F41
      49000304000000000000000656616C5F696400030400000000000000064F626C
      696B6100000000064F626C696B610000000004435F4149000304000000000000
      00}
    Left = 326
    Top = 112
  end
  object sqlD_P_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DAVE' +
        'K_PROC, sum(A.Vr_ZA_VPIS) as CENA'
      'from ('
      
        'select CENIK.VRSTA_STORITVE,CENIK.STORITEV_ID, STORITEV.TARIFA_I' +
        'D,'
      
        '       CENIK_SEST.KOLICINA, CENIK_SESTAV_VR.CENA as CENA, SkupCe' +
        'na.CENA as C_SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CENIK_SESTA' +
        'V_VR.CENA*CENIK_SEST.KOLICINA), :VrPaket * CENIK_SEST.KOLICINA /' +
        ' SkupCena.CNT),'
      
        '                                (CENIK_SESTAV_VR.CENA*CENIK_SEST' +
        '.KOLICINA) * :VrPaket / SkupCena.CENA ) as Vr_ZA_VPIS'
      'from CENIK, CENIK_SEST, CENIK_SESTAV_VR, STORITEV,'
      
        '    (select CENIK_SESTAV_VR.VALUTA_ID, sum(CENIK_SEST.KOLICINA) ' +
        'CNT,'
      
        '            sum(CENIK_SESTAV_VR.CENA*CENIK_SEST.KOLICINA) as CEN' +
        'A'
      '     from CENIK, CENIK_SEST, CENIK_SESTAV_VR, STORITEV'
      '     where CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '       and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '       and CENIK_SEST.SES_CENIK_AI =  CENIK_SESTAV_VR.SES_CENIK_' +
        'AI'
      
        '       and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1' +
        ')'
      '       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '       and CENIK.CENIK_AI = :C_AI'
      '     group by CENIK_SESTAV_VR.VALUTA_ID'
      '     ) SkupCena'
      'where CENIK_SESTAV_VR.VALUTA_ID = :Val_id'
      '  and CENIK_SESTAV_VR.VALUTA_ID = SkupCena.VALUTA_ID'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK_SEST.SES_CENIK_AI =  CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1)'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      ')A, TARIFA'
      'where A.TARIFA_ID = TARIFA.TARIFA_ID'
      
        'group by A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DA' +
        'VEK_PROC'
      '')
    Params.Data = {
      01000A0007567250616B6574000608000000000000000000000007567250616B
      6574000608000000000000000000000007567250616B65740006080000000000
      000000000000064F626C696B6100000000064F626C696B610000000004435F41
      49000304000000000000000656616C5F696400030400000000000000064F626C
      696B6100000000064F626C696B610000000004435F4149000304000000000000
      00}
    Left = 386
    Top = 110
  end
  object sqlSR_PaketBiv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      '       cast(substr(ltrim(decode(RACUN_STORITVE.IZPIS_DANE,1, 3,'
      
        #9'            decode(nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV.V' +
        'RSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV.V' +
        'RSTA_STORITVE))))), 1,2) as varchar(2)) POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST,'
      '       SkupVred.VREDNOST'
      'from RACUN_STORITVE,STORITEV,'
      '     (select substr(ltrim(decode(RACUN_STORITVE.IZPIS_DANE,1, 3,'
      
        #9#9'    decode(nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV.VRSTA_ST' +
        'ORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV.VRSTA_ST' +
        'ORITVE))))), 1,2) POPUST_VRSTA,'
      
        '             sum(decode(nvl(STORITEV.NI_POPUST,0),1, 0, RACUN_ST' +
        'ORITVE.KOLICINA) *'
      
        '      '#9'         (RACUN_STORITVE.CENA_SIT - nvl(RACUN_STORITVE.CE' +
        'NA_TAKSE,0))) Vrednost'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        '      group by substr(ltrim(decode(RACUN_STORITVE.IZPIS_DANE,1, ' +
        '3,'
      
        #9'              decode(nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV' +
        '.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STORITEV' +
        '.VRSTA_STORITVE))))), 1,2)'
      '     ) SkupVred'
      'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '      substr(ltrim(decode(RACUN_STORITVE.IZPIS_DANE,1, 3,'
      
        '                   decode(nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE))))), 1,2) = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D')
    Params.Data = {
      010004000352616300030400000000000000035A617000030400000000000000
      0352616300030400000000000000035A617000030400000000000000}
    Left = 406
    Top = 400
  end
  object sqlSR_MsS_PaketBiv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      '       SUBSTRING(ltrim('
      '         CASE RACUN_STORITVE.IZPIS_DANE WHEN 1 THEN 3 ELSE'
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END END),1,2) POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST,'
      '       SkupVred.VREDNOST'
      'from RACUN_STORITVE, STORITEV,'
      '     (select SUBSTRING(ltrim('
      '             CASE RACUN_STORITVE.IZPIS_DANE WHEN 1 THEN 3 ELSE'
      
        '             CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(4' +
        '0),STORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '             ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(4' +
        '0),STORITEV.VRSTA_STORITVE)) END END),1,2) POPUST_VRSTA,'
      
        '       sum(CASE ISNULL(STORITEV.NI_POPUST,0) WHEN 1  THEN  0  EL' +
        'SE  RACUN_STORITVE.KOLICINA END  *'
      
        '           (RACUN_STORITVE.CENA_SIT - ISNULL(RACUN_STORITVE.CENA' +
        '_TAKSE,0))) Vrednost'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '      group by SUBSTRING(ltrim('
      '         CASE RACUN_STORITVE.IZPIS_DANE WHEN 1 THEN 3 ELSE'
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END END),1,2)'
      '     ) SkupVred'
      'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '      SUBSTRING(ltrim('
      '         CASE RACUN_STORITVE.IZPIS_DANE WHEN 1 THEN 3 ELSE'
      
        '         CASE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) WHEN 7 THEN 6'
      
        '         ELSE ISNULL(STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(40),S' +
        'TORITEV.VRSTA_STORITVE)) END END),1,2) = SkupVred.POPUST_VRSTA a' +
        'nd'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      '')
    Params.Data = {
      010004000352616300030400000000000000035A617000030400000000000000
      0352616300030400000000000000035A617000030400000000000000}
    Left = 534
    Top = 400
  end
end
