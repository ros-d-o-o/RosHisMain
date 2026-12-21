object dmPlacilaRez: TdmPlacilaRez
  OnCreate = dmPlacilaRezCreate
  Height = 150
  Width = 293
  object sqlPlacila: TFDQuery
    BeforePost = sqlPlacilaBeforePost
    BeforeDelete = sqlPlacilaBeforeDelete
    OnCalcFields = sqlPlacilaCalcFields
    OnNewRecord = sqlPlacilaNewRecord
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;POZICIJA;TIP_PLACILO_ID'
    SQL.Strings = (
      'SELECT * FROM RACUNI_PLACILA'
      'WHERE REZERVACIJA_ID = :Rez'
      '')
    Left = 40
    Top = 32
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlPlacilaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlPlacilaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlPlacilaPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
    end
    object sqlPlacilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlPlacilaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlPlacilaSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Size = 30
    end
    object sqlPlacilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlPlacilaNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlPlacilaPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object sqlPlacilaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlPlacilaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object sqlPlacilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPlacilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlPlacilaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlPlacilaDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object sqlPlacilaDEVIZNI_NETO_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPlacilaDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object sqlPlacilaNazivOseba: TStringField
      DisplayLabel = 'Vpisnik'
      FieldKind = fkCalculated
      FieldName = 'NazivOseba'
      Calculated = True
    end
    object sqlPlacilaNaziv_placila: TStringField
      FieldKind = fkLookup
      FieldName = 'Naziv_placila'
      LookupDataSet = tblTipiPlacil
      LookupKeyFields = 'TIP_PLACILO_ID'
      LookupResultField = 'TIP_PLACILO'
      KeyFields = 'TIP_PLACILO_ID'
      Lookup = True
    end
    object sqlPlacilaNazivPlacila: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPlacila'
      Calculated = True
    end
    object sqlPlacilaValuta: TStringField
      FieldKind = fkLookup
      FieldName = 'Valuta'
      LookupDataSet = dmValutaIzbira.sqlValuta
      LookupKeyFields = 'VALUTA_ID'
      LookupResultField = 'OZNAKA'
      KeyFields = 'VALUTA_ID'
      Lookup = True
    end
    object sqlPlacilaPartner: TStringField
      FieldKind = fkCalculated
      FieldName = 'Partner'
      Calculated = True
    end
    object sqlPlacilaPREJEMEK: TFloatField
      FieldName = 'PREJEMEK'
    end
    object sqlPlacilaSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'
    end
    object sqlPlacilaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPlacilaLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'
    end
    object sqlPlacilaRACUN_AVANSI_ID: TFloatField
      FieldName = 'RACUN_AVANSI_ID'
    end
    object sqlPlacilaRCP_PLACILO_ID: TFloatField
      FieldName = 'RCP_PLACILO_ID'
    end
    object sqlPlacilaZNESEK_1: TFloatField
      FieldName = 'ZNESEK_1'
    end
  end
  object tblTipiPlacil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select TIP_PLACILO_ID, TIP_PLACILO, METODA, TIP_PARTNER, ZAVEZAN' +
        'EC, KNJ_SIFRA, coalesce(PLACILO.F_PLACILO,'#39'T'#39') as F_PLACILO'
      'from PLACILO'
      'where ZAVEZANEC in (0,1)'
      'order by TIP_PLACILO')
    Left = 196
    Top = 26
    object tblTipiPlacilTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblTipiPlacilTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object tblTipiPlacilMETODA: TFloatField
      FieldName = 'METODA'
    end
    object tblTipiPlacilTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
    object tblTipiPlacilZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'
    end
    object tblTipiPlacilKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Size = 15
    end
    object tblTipiPlacilF_PLACILO: TStringField
      FieldName = 'F_PLACILO'
      Size = 5
    end
  end
  object dsPlacila: TDataSource
    DataSet = sqlPlacila
    Left = 112
    Top = 32
  end
  object sqlRacuni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select *'
      'from RACUNI'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap')
    Left = 64
    Top = 94
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        Value = 3245
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        Value = 0
      end>
    object sqlRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacuniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRacuniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlRacuniOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlRacuniDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlRacuniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacuniPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object sqlRacuniPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object sqlRacuniVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacuniZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacuniPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object sqlRacuniPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object sqlRacuniVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacuniZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacuniPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object sqlRacuniPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object sqlRacuniVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacuniZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacuniPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object sqlRacuniPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object sqlRacuniVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacuniZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacuniVRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
    end
    object sqlRacuniSTARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
    end
    object sqlRacuniDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacuniTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRacuniNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object sqlRacuniDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
    end
    object sqlRacuniNAZIV_PARTNER: TStringField
      FieldName = 'NAZIV_PARTNER'
      Size = 80
    end
    object sqlRacuniNASLOV_PARTNER: TStringField
      FieldName = 'NASLOV_PARTNER'
      Size = 80
    end
    object sqlRacuniKRAJ_PARTNER: TStringField
      FieldName = 'KRAJ_PARTNER'
      Size = 80
    end
    object sqlRacuniF_STATUS: TStringField
      FieldName = 'F_STATUS'
      Size = 1
    end
    object sqlRacuniF_VEZA: TStringField
      FieldName = 'F_VEZA'
    end
    object sqlRacuniSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object sqlRacuniOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlRacuniDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object sqlRacuniDAVCNAST: TStringField
      FieldName = 'DAVCNAST'
      Size = 24
    end
    object sqlRacuniNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object sqlRacuniROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
    end
    object sqlRacuniVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 1
    end
    object sqlRacuniNazivPopusta_1: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_1'
      Size = 30
      Calculated = True
    end
    object sqlRacuniNazivPopusta_2: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_2'
      Size = 30
      Calculated = True
    end
    object sqlRacuniNazivPopusta_3: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_3'
      Size = 30
      Calculated = True
    end
    object sqlRacuniNazivPopusta_4: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_4'
      Size = 30
      Calculated = True
    end
    object sqlRacuniIme_gost: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ime_gost'
      Size = 50
      Calculated = True
    end
    object sqlRacuniNaziv_part: TStringField
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'Naziv_part'
      Size = 40
      Calculated = True
    end
    object sqlRacuniNaslov_part: TStringField
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'Naslov_part'
      Size = 40
      Calculated = True
    end
    object sqlRacuniKraj_part: TStringField
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'Kraj_part'
      Size = 40
      Calculated = True
    end
    object sqlRacuniIDST_part: TStringField
      FieldKind = fkCalculated
      FieldName = 'IDST_part'
      Calculated = True
    end
    object sqlRacuniDATUM_DDV: TDateTimeField
      FieldName = 'DATUM_DDV'
    end
    object sqlRacuniF_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
    end
    object sqlRacuniF_OZNAKA_DU: TStringField
      FieldName = 'F_OZNAKA_DU'
      Size = 40
    end
    object sqlRacuniF_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
    end
    object sqlRacuniF_PODPIS: TStringField
      FieldName = 'F_PODPIS'
      Size = 40
    end
    object sqlRacuniF_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
    end
    object sqlRacuniFISKALIZACIJA: TFloatField
      FieldName = 'FISKALIZACIJA'
    end
  end
end
