object dmOdjava: TdmOdjava
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 550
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
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 50
      Calculated = True
    end
    object tblRacuniSobaGosta: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object tblRacuniPlacano: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Placano'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniSkupajStoritve: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SkupajStoritve'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_1'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_2'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_3'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniVmesZn_Pop_4: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_4'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuniNazivPopusta_1: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_1'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_2: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_2'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_3: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_3'
      Size = 30
      Calculated = True
    end
    object tblRacuniNazivPopusta_4: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_4'
      Size = 30
      Calculated = True
    end
    object tblRacuniStatusPopusta_1: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_1'
      Calculated = True
    end
    object tblRacuniStatusPopusta_2: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_2'
      Calculated = True
    end
    object tblRacuniStatusPopusta_3: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_3'
      Calculated = True
    end
    object tblRacuniStatusPopusta_4: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_4'
      Calculated = True
    end
    object tblRacuniBivaOd: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'BivaOd'
      Calculated = True
    end
    object tblRacuniBivaDo: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'BivaDo'
      Calculated = True
    end
    object tblRacuniJezikovnaSkupina: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JezikovnaSkupina'
      Calculated = True
    end
    object tblRacuniValutaObracuna: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'ValutaObracuna'
      Calculated = True
    end
    object tblRacuniOpisRac_Dob: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisRac_Dob'
      Calculated = True
    end
    object tblRacuniOpisGosta: TStringField
      DisplayWidth = 90
      FieldKind = fkCalculated
      FieldName = 'OpisGosta'
      Size = 90
      Calculated = True
    end
    object tblRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRacuniImeSkupine: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
    object tblRacuniOpombaGosta: TStringField
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'ProdajniKanal'
      Calculated = True
    end
    object tblRacuniDrzava: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Drzava'
      Calculated = True
    end
    object tblRacuniJeCRM: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JeCRM'
      Calculated = True
    end
    object tblRacuniCrmRazred: TIntegerField
      FieldKind = fkCalculated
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
    object tblRacuniLYONESS_ID: TStringField
      FieldName = 'LYONESS_ID'
      Size = 30
    end
    object tblRacuniF_DATUMIZDAJE_VKR: TDateTimeField
      FieldName = 'F_DATUMIZDAJE_VKR'
    end
    object tblRacuniF_STEVILKA_VKR: TStringField
      FieldName = 'F_STEVILKA_VKR'
    end
    object tblRacuniF_SET_VKR: TStringField
      FieldName = 'F_SET_VKR'
      Size = 2
    end
    object tblRacuniF_SERIAL_VKR: TStringField
      FieldName = 'F_SERIAL_VKR'
      Size = 12
    end
    object tblRacuniFISKALIZACIJA: TFloatField
      FieldName = 'FISKALIZACIJA'
    end
    object tblRacuniSTORNO_RACUN_ID: TFloatField
      FieldName = 'STORNO_RACUN_ID'
    end
    object tblRacuniSTORNO_RACUN_ZAP: TFloatField
      FieldName = 'STORNO_RACUN_ZAP'
    end
    object tblRacuniCMP_TOCKE: TFloatField
      FieldName = 'CMP_TOCKE'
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
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 6
      FieldKind = fkCalculated
      FieldName = 'OznakaDrzave'
      Calculated = True
    end
    object wstblGostiPrijavaGosta: TStringField
      DisplayLabel = 'Prijavljen'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'PrijavaGosta'
      Size = 10
      Calculated = True
    end
    object wstblGostiSkupinaGosta: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'SkupinaGosta'
      Calculated = True
    end
    object wstblGostiObratGosta: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldKind = fkCalculated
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
      'RACUN_ID'#9'7'#9'Ra'#269'un'#9'F'
      'Opis_zapored'#9'10'#9'Zaporedni'#9'F'
      'ImeGosta'#9'25'#9'Ime gosta'#9'F'
      'ImeSkupine'#9'20'#9'Skupina'#9'F'
      'PRIJAVA_ID'#9'7'#9'Prijava'#9'F'
      'Opis_status'#9'12'#9'Status'#9'F'
      'Opis_vrsta'#9'8'#9'Vrsta'#9'F'
      'DATUM_RACUNA'#9'15'#9'Datum ra'#269'una'#9'F')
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
      'OznakaDrzave'#9'6'#9'Dr'#382'ava'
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
    Left = 338
    Top = 168
  end
  object ListaZasedenihSob: TwwLookupDialog
    Selected.Strings = (
      'PROSTOR_ID'#9'10'#9#352'tevilka'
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
    Left = 128
    Top = 272
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
      end>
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
    Left = 104
    Top = 108
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Stat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'VrsOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'VrsDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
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
    Left = 32
    Top = 272
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Skup'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
      end>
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
    ValidateWithMask = True
    Left = 264
    Top = 220
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1
      end>
    object wsqlRacuniRACUN_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ra'#269'un'
      DisplayWidth = 7
      FieldName = 'RACUN_ID'

    end
    object wsqlRacuniOpis_zapored: TStringField
      DisplayLabel = 'Zaporedni'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Size = 12
      Calculated = True
    end
    object wsqlRacuniImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object wsqlRacuniImeSkupine: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 20
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Opis_status'
      Size = 12
      Calculated = True
    end
    object wsqlRacuniOpis_vrsta: TStringField
      DisplayLabel = 'Vrsta'
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Size = 10
      Calculated = True
    end
    object wsqlRacuniDATUM_RACUNA: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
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
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST, '#39'D'#39' as INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, AllVred.VREDNOSTAll, SkupVred.VREDNOST' +
        ' as VREDNOSTSM5,'
      
        '       SkupVred.VREDNOST as VrednostSM5_ID, 0.0 PlacBU, 0.0 as P' +
        'op_BU, 0.0 PlacBU_All'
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
      '     ) SkupVred,'
      
        '     (select sum(decode(nvl(STORITEV.NI_POPUST,0),1, 0, RACUN_ST' +
        'ORITVE.KOLICINA) *'
      
        '                   (RACUN_STORITVE.CENA_SIT - nvl(RACUN_STORITVE' +
        '.CENA_TAKSE,0))) VrednostAll'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.VRSTA_STORITVE<>4 and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '     ) AllVred'
      'where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      
        '      substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)))),1,2) = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D')
    Left = 340
    Top = 390
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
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
    object sqlStorRacunaVREDNOSTALL: TFloatField
      FieldName = 'VREDNOSTALL'
    end
    object sqlStorRacunaVREDNOSTSM5: TFloatField
      FieldName = 'VREDNOSTSM5'
    end
    object sqlStorRacunaINTERNI_POPUST_L: TStringField
      FieldName = 'INTERNI_POPUST_L'
      FixedChar = True
      Size = 1
    end
    object sqlStorRacunaVREDNOSTSM5_ID: TFloatField
      FieldName = 'VREDNOSTSM5_ID'
    end
    object sqlStorRacunaPLACBU: TFloatField
      FieldName = 'PLACBU'
    end
    object sqlStorRacunaPOP_BU: TFloatField
      FieldName = 'POP_BU'
    end
    object sqlStorRacunaPLACBU_ALL: TFloatField
      FieldName = 'PLACBU_ALL'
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
    Left = 32
    Top = 336
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end>
    object sqlAutoOdjavaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

    end
    object sqlAutoOdjavaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'

    end
    object sqlAutoOdjavaDolg: TFloatField
      FieldKind = fkCalculated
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
    Left = 204
    Top = 336
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prijava'
        ParamType = ptUnknown
      end>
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
    Left = 276
    Top = 336
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prijava'
        ParamType = ptUnknown
      end>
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
    ValidateWithMask = True
    Left = 334
    Top = 266
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 99999999
      end>
    object wsqlGostiPrijavaGosta: TStringField
      DisplayLabel = 'Prijavljen'
      DisplayWidth = 10
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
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
    Left = 278
    Top = 276
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Danes'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
      end>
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
    Left = 108
    Top = 332
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end>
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
    ValidateWithMask = True
    Left = 472
    Top = 18
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'TipG'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Obrat'
        ParamType = ptUnknown
      end>
  end
  object sqlLomljenCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      '(select * from ('
      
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
      '  and CENIK.VRSTA_STORITVE = 3'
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
      '  and CENIK.VRSTA_STORITVE = 3'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD < :Dat_do'
      'group by CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      ') C'
      ')'
      'UNION ALL'
      '(select * from ('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA as CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.VRSTA_STORITVE <> 3'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID=:Obrat'
      '                           and POGODBA_ID=:Pog)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA as CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.VRSTA_STORITVE <> 3'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD < :Dat_do'
      ') C'
      ')'
      ') C'
      'order by DAT_VELJ_OD')
    Left = 492
    Top = 284
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end>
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
    Left = 100
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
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
      FieldKind = fkCalculated
      FieldName = 'NazivStoritve'
      Size = 60
      Calculated = True
    end
    object tblRacuni_storZnesekStoritve: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekStoritve'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
      Calculated = True
    end
    object tblRacuni_storZnesekStor_VLT: TFloatField
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'VRED_CRM'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storCENA_CRM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CENA_CRM'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storKORISTI_CRM: TFloatField
      FieldName = 'KORISTI_CRM'

      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_storWLAN_ID: TFloatField
      FieldName = 'WLAN_ID'

    end
    object tblRacuni_storPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'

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
    Left = 32
    Top = 222
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Prij'
        ParamType = ptUnknown
      end>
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
    Left = 96
    Top = 210
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prij'
        ParamType = ptUnknown
      end>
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
        'ILO')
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
    ValidateWithMask = True
    Left = 416
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end>
    object wstblProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'tevilka'
      DisplayWidth = 10
      FieldName = 'PROSTOR_ID'
    end
    object wstblProstoriNazivTipa: TStringField
      DisplayLabel = 'Tip sobe'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivTipa'
      Size = 30
      Calculated = True
    end
    object wstblProstoriStevGostov: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Gostov'
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'StevGostov'
      Calculated = True
    end
    object wstblProstoriImeGosta: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object wstblProstoriImeSkupine: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 30
      FieldKind = fkCalculated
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
    Left = 198
    Top = 12
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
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
      FieldKind = fkCalculated
      FieldName = 'OznakaValute'
      Size = 5
      Calculated = True
    end
    object tblRacuni_placNazivPartnerja: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivPartnerja'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivPlacila: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'NazivPlacila'
      Calculated = True
    end
    object tblRacuni_placPopust_id: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Popust_id'
      Calculated = True
    end
    object tblRacuni_placSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'

    end
    object tblRacuni_placDatumObroka: TDateField
      DisplayLabel = ' '
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'NazivVrstaReklame'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStrMesto: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivStrMesto'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivLikvidator: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivLikvidator'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStatNalog: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivStatNalog'
      Size = 30
      Calculated = True
    end
    object tblRacuni_placPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'

    end
    object tblRacuni_placZNESEK_1: TFloatField
      FieldName = 'ZNESEK_1'

    end
    object tblRacuni_placMetoda: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Metoda'
      Calculated = True
    end
    object tblRacuni_placCMP_GOST_ID: TFloatField
      FieldName = 'CMP_GOST_ID'

    end
    object tblRacuni_placRACUN_AVANSI_ID: TFloatField
      FieldName = 'RACUN_AVANSI_ID'

    end
    object tblRacuni_placF_PLAC: TStringField
      FieldKind = fkCalculated
      FieldName = 'F_PLAC'
      Size = 5
      Calculated = True
    end
    object tblRacuni_placNazivAkcije: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivAkcije'
      Calculated = True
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
    Left = 508
    Top = 150
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Valuta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end>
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
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST, '#39'D'#39' as INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, SkupVred.VREDNOST as VREDNOSTAll, Skup' +
        'Vred.VREDNOST as VREDNOSTSM5,'
      
        '       SkupVred.VREDNOST as VrednostSM5_ID, 0.0 PlacBU, 0.0 as P' +
        'op_BU, 0.0 PlacBU_All'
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
    Left = 472
    Top = 386
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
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
    Left = 22
    Top = 108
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
    ValidateWithMask = True
    Left = 532
    Top = 18
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Obrat'
        ParamType = ptUnknown
      end>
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
    Left = 106
    Top = 376
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 36642d
      end
      item
        DataType = ftString
        Name = 'Stat'
        ParamType = ptUnknown
      end>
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
    Left = 178
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Prij'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Prij'
        ParamType = ptUnknown
      end>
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
    Left = 314
    Top = 14
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Valuta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'R_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'R_zap'
        ParamType = ptUnknown
      end>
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
    Left = 316
    Top = 68
    ParamData = <
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end>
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
    Left = 326
    Top = 112
    ParamData = <
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end>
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
    Left = 386
    Top = 110
    ParamData = <
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VrPaket'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Oblika'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'C_AI'
        ParamType = ptUnknown
      end>
  end
  object sqlSR_PaketBiv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      '       CASE'
      '          WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '          THEN '#39'3'#39
      '          WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                         TO_CHAR (STORITEV.VRSTA_STORITVE)) = '#39'7' +
        #39
      '          THEN '#39'6'#39
      
        '          ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR (STORITEV' +
        '.VRSTA_STORITVE))'
      '       END POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,'
      
        '       COALESCE (CENIK_SEST.DOVOLJEN_POPUST, STORITEV.NI_POPUST)' +
        ' NI_POPUST, '
      '       '#39'D'#39' as INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, SkupVred.VREDNOST as VREDNOSTAll, Skup' +
        'Vred.VREDNOST as VREDNOSTSM5,'
      
        '       SkupVred.VREDNOST as VrednostSM5_ID, 0.0 PlacBU, 0.0 as P' +
        'op_BU, 0.0 PlacBU_All'
      'from RACUN_STORITVE'
      '       LEFT OUTER JOIN RACUN_STORITVE PAK'
      '          ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA'
      '             AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID'
      '             AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP'
      '             AND RACUN_STORITVE.IZPIS_DANE = 1'
      '       LEFT OUTER JOIN CENIK_SEST'
      '          ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI'
      
        '             AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITVE.VRST' +
        'A_STORITVE'
      
        '             AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.STORITE' +
        'V_ID'
      '       LEFT OUTER JOIN STORITEV'
      
        '          ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        '             AND RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_' +
        'ID'
      '     ,'
      '     (SELECT CASE'
      '                WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '                THEN '#39'3'#39
      '                WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                               TO_CHAR (STORITEV.VRSTA_STORITVE)' +
        ') = '#39'7'#39
      '                THEN '#39'6'#39
      
        '                ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR (ST' +
        'ORITEV.VRSTA_STORITVE))'
      '             END POPUST_VRSTA,'
      '             SUM ('
      '                CASE'
      
        '                   WHEN COALESCE (CENIK_SEST.DOVOLJEN_POPUST, ST' +
        'ORITEV.NI_POPUST) = 1'
      '                   THEN 0'
      
        '                   ELSE RACUN_STORITVE.KOLICINA * (  RACUN_STORI' +
        'TVE.CENA_SIT - COALESCE (RACUN_STORITVE.CENA_TAKSE, 0))'
      '                END) VREDNOST'
      '        FROM RACUN_STORITVE'
      '             LEFT OUTER JOIN RACUN_STORITVE PAK'
      '                ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA'
      '                   AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID'
      '                   AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP'
      '                   AND RACUN_STORITVE.IZPIS_DANE = 1'
      '             LEFT OUTER JOIN CENIK_SEST'
      '                ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI'
      
        '                   AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITV' +
        'E.VRSTA_STORITVE'
      
        '                   AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.S' +
        'TORITEV_ID'
      '             LEFT OUTER JOIN STORITEV'
      
        '                ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.' +
        'VRSTA_STORITVE'
      
        '                   AND RACUN_STORITVE.STORITEV_ID = STORITEV.STO' +
        'RITEV_ID'
      
        '       WHERE RACUN_STORITVE.RACUN_ID = :Rac AND RACUN_STORITVE.R' +
        'ACUN_ZAP = :Zap'
      '       GROUP BY CASE'
      '                   WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '                   THEN '#39'3'#39
      '                   WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                                  TO_CHAR (STORITEV.VRSTA_STORIT' +
        'VE)) = '#39'7'#39
      '                   THEN '#39'6'#39
      
        '                   ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR ' +
        '(STORITEV.VRSTA_STORITVE))'
      '                END              '
      '     ) SkupVred'
      'where CASE'
      '          WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '          THEN '#39'3'#39
      '          WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                         TO_CHAR (STORITEV.VRSTA_STORITVE)) = '#39'7' +
        #39
      '          THEN '#39'6'#39
      
        '          ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR (STORITEV' +
        '.VRSTA_STORITVE))'
      '       END = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D'
      '')
    Left = 406
    Top = 400
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
  end
  object sqlSR_MsS_PaketBiv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      '       CASE'
      '          WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '          THEN '#39'3'#39
      '          WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                         CONVERT(VARCHAR(40),STORITEV.VRSTA_STOR' +
        'ITVE)) = '#39'7'#39
      '          THEN '#39'6'#39
      
        '          ELSE COALESCE (STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(4' +
        '0),STORITEV.VRSTA_STORITVE))'
      '       END POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,'
      
        '       COALESCE (CENIK_SEST.DOVOLJEN_POPUST, STORITEV.NI_POPUST)' +
        ' NI_POPUST, '
      '       '#39'D'#39' as INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, SkupVred.VREDNOST as VREDNOSTAll, Skup' +
        'Vred.VREDNOST as VREDNOSTSM5,'
      
        '       SkupVred.VREDNOST as VrednostSM5_ID, 0.0 PlacBU, 0.0 as P' +
        'op_BU, 0.0 PlacBU_All'
      'from RACUN_STORITVE'
      '       LEFT OUTER JOIN RACUN_STORITVE PAK'
      '          ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA'
      '             AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID'
      '             AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP'
      '             AND RACUN_STORITVE.IZPIS_DANE = 1'
      '       LEFT OUTER JOIN CENIK_SEST'
      '          ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI'
      
        '             AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITVE.VRST' +
        'A_STORITVE'
      
        '             AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.STORITE' +
        'V_ID'
      '       LEFT OUTER JOIN STORITEV'
      
        '          ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_' +
        'STORITVE'
      
        '             AND RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_' +
        'ID'
      '     ,'
      '     (SELECT CASE'
      '                WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '                THEN '#39'3'#39
      '                WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                               CONVERT(VARCHAR(40),STORITEV.VRST' +
        'A_STORITVE)) = '#39'7'#39
      '                THEN '#39'6'#39
      
        '                ELSE COALESCE (STORITEV.POPUST_VRSTA,CONVERT(VAR' +
        'CHAR(40),STORITEV.VRSTA_STORITVE))'
      '             END POPUST_VRSTA,'
      '             SUM ('
      '                CASE'
      
        '                   WHEN COALESCE (CENIK_SEST.DOVOLJEN_POPUST, ST' +
        'ORITEV.NI_POPUST) = 1'
      '                   THEN 0'
      
        '                   ELSE RACUN_STORITVE.KOLICINA * (  RACUN_STORI' +
        'TVE.CENA_SIT - COALESCE (RACUN_STORITVE.CENA_TAKSE, 0))'
      '                END) VREDNOST'
      '        FROM RACUN_STORITVE'
      '             LEFT OUTER JOIN RACUN_STORITVE PAK'
      '                ON     RACUN_STORITVE.CENIK_AI = PAK.POZICIJA'
      '                   AND RACUN_STORITVE.RACUN_ID = PAK.RACUN_ID'
      '                   AND RACUN_STORITVE.RACUN_ZAP = PAK.RACUN_ZAP'
      '                   AND RACUN_STORITVE.IZPIS_DANE = 1'
      '             LEFT OUTER JOIN CENIK_SEST'
      '                ON     CENIK_SEST.CENIK_AI = PAK.CENIK_AI'
      
        '                   AND CENIK_SEST.VRSTA_STORITVE = RACUN_STORITV' +
        'E.VRSTA_STORITVE'
      
        '                   AND CENIK_SEST.STORITEV_ID = RACUN_STORITVE.S' +
        'TORITEV_ID'
      '             LEFT OUTER JOIN STORITEV'
      
        '                ON     RACUN_STORITVE.VRSTA_STORITVE = STORITEV.' +
        'VRSTA_STORITVE'
      
        '                   AND RACUN_STORITVE.STORITEV_ID = STORITEV.STO' +
        'RITEV_ID'
      
        '       WHERE RACUN_STORITVE.RACUN_ID = :Rac AND RACUN_STORITVE.R' +
        'ACUN_ZAP = :Zap'
      '       GROUP BY CASE'
      '                   WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '                   THEN '#39'3'#39
      '                   WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                                  CONVERT(VARCHAR(40),STORITEV.V' +
        'RSTA_STORITVE)) = '#39'7'#39
      '                   THEN '#39'6'#39
      
        '                   ELSE COALESCE (STORITEV.POPUST_VRSTA,CONVERT(' +
        'VARCHAR(40),STORITEV.VRSTA_STORITVE))'
      '                END              '
      '     ) SkupVred'
      'where CASE'
      '          WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '          THEN '#39'3'#39
      '          WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                         CONVERT(VARCHAR(40),STORITEV.VRSTA_STOR' +
        'ITVE)) = '#39'7'#39
      '          THEN '#39'6'#39
      
        '          ELSE COALESCE (STORITEV.POPUST_VRSTA,CONVERT(VARCHAR(4' +
        '0),STORITEV.VRSTA_STORITVE))'
      '       END = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D'
      '')
    Left = 534
    Top = 404
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
  end
  object sqlSR_SM5: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.POZICIJA,RACUN_STORITVE.VRSTA_STORITVE,RAC' +
        'UN_STORITVE.STORITEV_ID,'
      
        '       cast(substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_cha' +
        'r(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_cha' +
        'r(STORITEV.VRSTA_STORITVE)))),1,2) as varchar(2)) POPUST_VRSTA,'
      
        '       RACUN_STORITVE.KOLICINA,RACUN_STORITVE.CENA_SIT,RACUN_STO' +
        'RITVE.CENA_TAKSE,STORITEV.NI_POPUST, SM5.INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, AllVred.VREDNOSTAll, SM5Vred.VREDNOSTS' +
        'M5,'
      '       SM5_ID.VrednostSM5_ID, PlacBU.PlacBU,'
      
        '       (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) * PlacB' +
        'U.PlacBU / SM5_ID.VrednostSM5_ID Pop_BU,'
      '       PlacBU_All.PlacBU_All'
      'from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ SK, SM5,'
      
        '     (select substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_ch' +
        'ar(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_ch' +
        'ar(STORITEV.VRSTA_STORITVE)))),1,2) POPUST_VRSTA,'
      
        '             sum(decode(nvl(STORITEV.NI_POPUST,0),1, 0, RACUN_ST' +
        'ORITVE.KOLICINA) *'
      
        '                   (RACUN_STORITVE.CENA_SIT - nvl(RACUN_STORITVE' +
        '.CENA_TAKSE,0))) Vrednost'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        '      group by substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_' +
        'char(STORITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_' +
        'char(STORITEV.VRSTA_STORITVE)))),1,2)'
      '     ) SkupVred,'
      
        '     (select sum(decode(nvl(STORITEV.NI_POPUST,0),1, 0, RACUN_ST' +
        'ORITVE.KOLICINA) *'
      
        '                   (RACUN_STORITVE.CENA_SIT - nvl(RACUN_STORITVE' +
        '.CENA_TAKSE,0))) VrednostAll'
      '      from RACUN_STORITVE,STORITEV'
      
        '      where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            RACUN_STORITVE.VRSTA_STORITVE<>4 and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '     ) AllVred,'
      
        '     (select sum(RACUN_STORITVE.KOLICINA * (RACUN_STORITVE.CENA_' +
        'SIT - nvl(RACUN_STORITVE.CENA_TAKSE,0))) VrednostSM5'
      '      from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ SK, SM5'
      '      where NVL(SK.SM5_ID,0) = SM5.ID(+) and'
      '            NVL(SK.SKUPINA_ID,1) = 1 and'
      
        '            (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RACUN_STORITVE.' +
        'OBRAT_ID) and'
      '            STORITEV.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) and'
      
        '            RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            SM5.INTERNI_POPUST_L='#39'D'#39' and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '     ) SM5Vred,'
      '     (select SM5.ID,'
      
        '             sum(RACUN_STORITVE.KOLICINA * (RACUN_STORITVE.CENA_' +
        'SIT - nvl(RACUN_STORITVE.CENA_TAKSE,0))) VrednostSM5_ID'
      '      from RACUN_STORITVE, STORITEV, STORITEV_KRITERIJ SK, SM5'
      '      where NVL(SK.SM5_ID,0) = SM5.ID(+) and'
      '            NVL(SK.SKUPINA_ID,1) = 1 and'
      
        '            (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RACUN_STORITVE.' +
        'OBRAT_ID) and'
      '            STORITEV.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) and'
      
        '            RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITV' +
        'E and'
      '            RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      '            SM5.INTERNI_POPUST_L='#39'D'#39' and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '      group by SM5.ID'
      '     ) SM5_ID,'
      '     (select SM5.ID, sum(RACUNI_PLACILA.ZNESEK_1) PlacBU'
      '      from RACUNI_PLACILA, SM5'
      '      where RACUNI_PLACILA.PRIZE_ID = SM5.PRIZE_ID(+) and'
      '            SM5.INTERNI_POPUST_L='#39'D'#39' and'
      '            RACUNI_PLACILA.RACUN_ID=:Rac and'
      '            RACUNI_PLACILA.RACUN_ZAP=:Zap'
      '     group by SM5.ID'
      '     ) PlacBU,'
      '     (select sum(RACUNI_PLACILA.ZNESEK_1) PlacBU_All'
      '      from RACUNI_PLACILA, SM5'
      '      where RACUNI_PLACILA.PRIZE_ID = SM5.PRIZE_ID(+) and'
      '            SM5.INTERNI_POPUST_L='#39'D'#39' and'
      '            RACUNI_PLACILA.RACUN_ID=:Rac and'
      '            RACUNI_PLACILA.RACUN_ZAP=:Zap'
      '     ) PlacBU_All'
      'where NVL(SK.SM5_ID,0) = SM5.ID(+) and'
      '      NVL(SK.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RACUN_STORITVE.OBRAT_' +
        'ID) and'
      '      STORITEV.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+) and'
      '      RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE and'
      '      RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID and'
      
        '      substr(ltrim(decode(nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)),7,6,nvl(STORITEV.POPUST_VRSTA,to_char(STOR' +
        'ITEV.VRSTA_STORITVE)))),1,2) = SkupVred.POPUST_VRSTA and'
      '      SK.SM5_ID = SM5_ID.ID(+) and'
      '      SK.SM5_ID = PlacBU.ID(+) and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D')
    Left = 344
    Top = 434
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
  end
  object sqlSlikaGosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select slika_osebe'
      'from V_SLIKA_OSEBE'
      'where id_oseba = :G_id')
    Left = 26
    Top = 428
    ParamData = <
      item
        DataType = ftFloat
        Name = 'G_id'
        ParamType = ptUnknown
        Value = '10000000089879'
      end>
    object sqlSlikaGostaSLIKA_OSEBE: TBlobField
      FieldName = 'SLIKA_OSEBE'

      BlobType = ftOraBlob
      Size = 1
    end
  end
  object dsSlikaGosta: TDataSource
    DataSet = sqlSlikaGosta
    Left = 100
    Top = 430
  end
  object sqlTockeSM5_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select ID, PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L,'
      
        '       case when :Zaokrozi_gor = 1 then VR_R_gor else VR_R_dol e' +
        'nd VR_R,'
      
        '       case when :Zaokrozi_gor = 1 then Round(PRIZE_REDEEM_POINT' +
        'S * VR_R_gor) else Round(PRIZE_REDEEM_POINTS * VR_R_dol) end VR_' +
        'TOCK_R,'
      
        '       case when :Zaokrozi_gor = 1 then VR_PS_gor else VR_PS_dol' +
        ' end VR_PS,'
      
        '       case when :Zaokrozi_gor = 1 then Round(PRIZE_REDEEM_POINT' +
        'S * VR_PS_gor) else Round(PRIZE_REDEEM_POINTS * VR_PS_dol) end V' +
        'R_TOCK_PS,'
      
        '       case when :Zaokrozi_gor = 1 then VR_S_gor else VR_S_dol e' +
        'nd VR_S,'
      
        '       case when :Zaokrozi_gor = 1 then Round(PRIZE_REDEEM_POINT' +
        'S * VR_S_gor) else Round(PRIZE_REDEEM_POINTS * VR_S_dol) end VR_' +
        'TOCK_S'
      'from ('
      '  select distinct'
      
        '        ZADNJI, ID, PRIZE_ID, PRIZE_NAZIV, INTERNI_POPUST_L, PRI' +
        'ZE_REDEEM_POINTS,'
      
        '        VR_R_gor + case when zadnji=1 then sum(VR_R) over (parti' +
        'tion by 1) - sum(VR_R_gor) over (partition by 1) else 0 end VR_R' +
        '_gor,'
      
        '        VR_R_dol + case when zadnji=1 then sum(VR_R) over (parti' +
        'tion by 1) - sum(VR_R_dol) over (partition by 1) else 0 end VR_R' +
        '_dol,'
      
        '        VR_PS_gor + case when zadnji=1 then sum(VR_PS) over (par' +
        'tition by 1) - sum(VR_PS_gor) over (partition by 1) else 0 end V' +
        'R_PS_gor,'
      
        '        VR_PS_dol + case when zadnji=1 then sum(VR_PS) over (par' +
        'tition by 1) - sum(VR_PS_dol) over (partition by 1) else 0 end V' +
        'R_PS_dol,'
      
        '        VR_S_gor + case when zadnji=1 then sum(VR_S) over (parti' +
        'tion by 1) - sum(VR_S_gor) over (partition by 1) else 0 end VR_S' +
        '_gor,'
      
        '        VR_S_dol + case when zadnji=1 then sum(VR_S) over (parti' +
        'tion by 1) - sum(VR_S_dol) over (partition by 1) else 0 end VR_S' +
        '_dol'
      '  from ('
      
        '  select case when count(1) over (partition by 1) = count(SM5.ID' +
        ') over (partition by 1 order by SM5.PRIZE_REDEEM_POINTS desc,SM5' +
        '.ID)'
      '              then 1'
      '              else 0'
      '              end zadnji,'
      
        '        SM5.ID, SM5.PRIZE_ID, Upper(SM5.PRIZE_NAZIV) as PRIZE_NA' +
        'ZIV, SM5.PLACEVANJE_S_TOCKAMI_L, SM5.INTERNI_POPUST_L,'
      
        '        case when SM5.PLACEVANJE_S_TOCKAMI_L='#39'D'#39' then SM5.PRIZE_' +
        'REDEEM_POINTS else 0 end PRIZE_REDEEM_POINTS,'
      
        '        sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUST' +
        'A,0)) VR_R,'
      
        '        ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_P' +
        'OPUSTA,0)) *100) / 100 VR_R_gor,'
      
        '        trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_' +
        'POPUSTA,0)),2) VR_R_dol,'
      
        '        sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUST' +
        'A,0)) * :VR_dolg / :VR_racuna VR_PS,'
      
        '        ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_P' +
        'OPUSTA,0)) * :VR_dolg / :VR_racuna * 100) / 100 VR_PS_gor,'
      
        '        trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_' +
        'POPUSTA,0)) * :VR_dolg / :VR_racuna,2) VR_PS_dol,'
      
        '        sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUST' +
        'A,0)) * :VR_plac / :VR_racuna VR_S,'
      
        '        ceil(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_P' +
        'OPUSTA,0)) * :VR_plac / :VR_racuna * 100) / 100 VR_S_gor,'
      
        '        trunc(sum((RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_' +
        'POPUSTA,0)) * :VR_plac / :VR_racuna,2) VR_S_dol'
      '  from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5'
      '  where NVL(SK.SM5_ID,0) = SM5.ID(+)'
      '   and NVL(SK.SKUPINA_ID,1) = 1'
      '   and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID)'
      '   and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+)'
      '   and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+)'
      '   and RS.STORITEV_ID = S.STORITEV_ID(+)'
      '   and RS.RACUN_ID = :Rac_id'
      '   and RS.RACUN_ZAP = :Rac_zap'
      
        '  group by SM5.ID, SM5.PRIZE_ID, SM5.PRIZE_NAZIV, SM5.PLACEVANJE' +
        '_S_TOCKAMI_L, SM5.INTERNI_POPUST_L, SM5.PRIZE_REDEEM_POINTS'
      '  order by SM5.PRIZE_REDEEM_POINTS desc'
      '  )'
      ' )'
      'order by ID')
    Left = 254
    Top = 430
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Zaokrozi_gor'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_dolg'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_dolg'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_dolg'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_plac'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_plac'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_plac'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'VR_racuna'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Rac_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Rac_zap'
        ParamType = ptUnknown
      end>
  end
  object sqlTockeSM5: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      '')
    Left = 204
    Top = 406
  end
  object sqlPrijave_v_sobi_ZaOdjavo: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PR.PRIJAVA_ID'
      '  FROM PREMESTITEV PR, PRIJAVA P'
      ' WHERE P.PRIJAVLJEN = '#39'D'#39
      '   AND PR.PRIJAVA_ID = P.PRIJAVA_ID'
      '   AND PR.VRSTA_STORITVE = 3'
      '   AND PR.STATUS = '#39'A'#39
      '   AND PR.OBRAT_ID = :Obrat'
      '   AND PR.PROSTOR_ID = :Soba'
      '')
    Left = 188
    Top = 288
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
      end>
  end
  object sqlStor_prize_osn: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RS.RACUN_ID, RS.RACUN_ZAP, RS.POZICIJA, '
      '       RS.VRSTA_STORITVE, RS.STORITEV_ID,'
      
        '       (RS.CENA_SIT * RS.KOLICINA) - nvl(RS.VREDNOST_POPUSTA,0) ' +
        'VR_S,'
      '       nvl(RS.VREDNOST_POPUSTA,0) VR_P,'
      '       SM5.PRIZE_REDEEM_POINTS,SM5.INTERNI_POPUST_L'
      'from RACUN_STORITVE RS, STORITEV S, STORITEV_KRITERIJ SK, SM5'
      'where NVL(SK.SM5_ID,0) = SM5.ID(+)'
      ' and NVL(SK.SKUPINA_ID,1) = 1'
      ' and (NVL(SK.OBRAT_ID,0)=0 OR SK.OBRAT_ID=RS.OBRAT_ID)'
      ' and S.KRITERIJ_ID_1 = SK.KRITERIJ_ID(+)'
      ' and RS.VRSTA_STORITVE = S.VRSTA_STORITVE(+)'
      ' and RS.STORITEV_ID = S.STORITEV_ID(+)'
      ' and RS.RACUN_ID = :Rac_id'
      ' and RS.RACUN_ZAP = :Rac_zap')
    Left = 264
    Top = 486
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Rac_id'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Rac_zap'
        ParamType = ptUnknown
      end>
  end
  object sqlStor_prize: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 188
    Top = 468
  end
  object tblRacuni_: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from RACUNI'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap')
    Left = 26
    Top = 156
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rac'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Zap'
        ParamType = ptUnknown
      end>
    object tblRacuni_RACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuni_RACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuni_STATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblRacuni_HOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object tblRacuni_PRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblRacuni_GOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblRacuni_OBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblRacuni_OSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblRacuni_DATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuni_DATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuni_DATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
      EditMask = '!99/99/00;1;_'
    end
    object tblRacuni_POPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object tblRacuni_PROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
      DisplayFormat = '##0.00'
    end
    object tblRacuni_VR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_ZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_POPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object tblRacuni_PROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
      DisplayFormat = '##0.00'
    end
    object tblRacuni_VR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_ZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_POPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object tblRacuni_PROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
      DisplayFormat = '##0.00'
    end
    object tblRacuni_VR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_ZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_POPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object tblRacuni_PROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
      DisplayFormat = '##0.00'
    end
    object tblRacuni_VR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_ZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_VRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
    end
    object tblRacuni_STARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_DOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_ZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_TIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblRacuni_ImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 50
      Calculated = True
    end
    object tblRacuni_SobaGosta: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object tblRacuni_Placano: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Placano'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_SkupajStoritve: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SkupajStoritve'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_VmesZn_Pop_1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_1'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_VmesZn_Pop_2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_2'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_VmesZn_Pop_3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_3'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_VmesZn_Pop_4: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VmesZn_Pop_4'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_NazivPopusta_1: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_1'
      Size = 30
      Calculated = True
    end
    object tblRacuni_NazivPopusta_2: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_2'
      Size = 30
      Calculated = True
    end
    object tblRacuni_NazivPopusta_3: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_3'
      Size = 30
      Calculated = True
    end
    object tblRacuni_NazivPopusta_4: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_4'
      Size = 30
      Calculated = True
    end
    object tblRacuni_StatusPopusta_1: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_1'
      Calculated = True
    end
    object tblRacuni_StatusPopusta_2: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_2'
      Calculated = True
    end
    object tblRacuni_StatusPopusta_3: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_3'
      Calculated = True
    end
    object tblRacuni_StatusPopusta_4: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusPopusta_4'
      Calculated = True
    end
    object tblRacuni_BivaOd: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'BivaOd'
      Calculated = True
    end
    object tblRacuni_BivaDo: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'BivaDo'
      Calculated = True
    end
    object tblRacuni_JezikovnaSkupina: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JezikovnaSkupina'
      Calculated = True
    end
    object tblRacuni_ValutaObracuna: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'ValutaObracuna'
      Calculated = True
    end
    object tblRacuni_OpisRac_Dob: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisRac_Dob'
      Calculated = True
    end
    object tblRacuni_OpisGosta: TStringField
      DisplayWidth = 90
      FieldKind = fkCalculated
      FieldName = 'OpisGosta'
      Size = 90
      Calculated = True
    end
    object tblRacuni_PARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblRacuni_ImeSkupine: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
    object tblRacuni_OpombaGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpombaGosta'
      Size = 255
      Calculated = True
    end
    object tblRacuni_DAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object tblRacuni_NAZIV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV_PARTNER'
      Size = 80
    end
    object tblRacuni_NASLOV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NASLOV_PARTNER'
      Size = 80
    end
    object tblRacuni_KRAJ_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'KRAJ_PARTNER'
      Size = 80
    end
    object tblRacuni_NAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object tblRacuni_SKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object tblRacuni_TipGosta: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'TipGosta'
      Calculated = True
    end
    object tblRacuni_OPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
    object tblRacuni_DOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object tblRacuni_TipPrograma: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'TipPrograma'
      Calculated = True
    end
    object tblRacuni_DAVCNAST: TStringField
      FieldName = 'DAVCNAST'
      Size = 24
    end
    object tblRacuni_NOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object tblRacuni_ROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
    end
    object tblRacuni_VRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 1
    end
    object tblRacuni_DATUM_DDV: TDateTimeField
      FieldName = 'DATUM_DDV'
    end
    object tblRacuni_DATUM_OD_IZP: TDateTimeField
      FieldName = 'DATUM_OD_IZP'
    end
    object tblRacuni_DATUM_DO_IZP: TDateTimeField
      FieldName = 'DATUM_DO_IZP'
    end
    object tblRacuni_PROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblRacuni_CRM_ID: TStringField
      FieldName = 'CRM_ID'
      Size = 24
    end
    object tblRacuni_VRSTA_PROMETA_ID: TFloatField
      DisplayLabel = 'Pavsal'
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object tblRacuni_ProdajniKanal: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'ProdajniKanal'
      Calculated = True
    end
    object tblRacuni_Drzava: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Drzava'
      Calculated = True
    end
    object tblRacuni_JeCRM: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JeCRM'
      Calculated = True
    end
    object tblRacuni_CrmRazred: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'CrmRazred'
      Calculated = True
    end
    object tblRacuni_JEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
    end
    object tblRacuni_F_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
    end
    object tblRacuni_F_OZNAKA_DU: TStringField
      FieldName = 'F_OZNAKA_DU'
      Size = 40
    end
    object tblRacuni_F_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
    end
    object tblRacuni_F_PODPIS: TStringField
      FieldName = 'F_PODPIS'
      Size = 40
    end
    object tblRacuni_F_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
    end
    object tblRacuni_LYONESS_ID: TStringField
      FieldName = 'LYONESS_ID'
      Size = 30
    end
    object tblRacuni_F_DATUMIZDAJE_VKR: TDateTimeField
      FieldName = 'F_DATUMIZDAJE_VKR'
    end
    object tblRacuni_F_STEVILKA_VKR: TStringField
      FieldName = 'F_STEVILKA_VKR'
    end
    object tblRacuni_F_SET_VKR: TStringField
      FieldName = 'F_SET_VKR'
      Size = 2
    end
    object tblRacuni_F_SERIAL_VKR: TStringField
      FieldName = 'F_SERIAL_VKR'
      Size = 12
    end
    object tblRacuni_FISKALIZACIJA: TFloatField
      FieldName = 'FISKALIZACIJA'
    end
    object tblRacuni_STORNO_RACUN_ID: TFloatField
      FieldName = 'STORNO_RACUN_ID'
    end
    object tblRacuni_STORNO_RACUN_ZAP: TFloatField
      FieldName = 'STORNO_RACUN_ZAP'
    end
    object tblRacuni_CMP_TOCKE: TFloatField
      FieldName = 'CMP_TOCKE'
    end
  end
end
