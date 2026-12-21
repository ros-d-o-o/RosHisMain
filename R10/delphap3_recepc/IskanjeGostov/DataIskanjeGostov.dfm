object dmIskanjeGostov: TdmIskanjeGostov
  OnCreate = DataModuleCreate
  Height = 101
  Width = 296
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'GOST_ID'
    SQL.Strings = (
      '--{Polnjeno v FormIskanjeGostov - tu je samo referenca}'
      
        'select case when STATUS_GOSTA.STATUS='#39'2'#39' then STATUS_GOSTA.STATU' +
        'S else '#39#39' end POZOR,'
      '       GOST.*'
      'from GOST'
      
        '     LEFT OUTER JOIN STATUS_GOSTA ON GOST.STALNOST=STATUS_GOSTA.' +
        'STATUS_GOSTA_ID')
    Left = 12
    Top = 14
    object sqlGostiGOST_ID: TFloatField
      DisplayLabel = 'Gost ID'
      FieldName = 'GOST_ID'
    end
    object sqlGostiPZ: TStringField
      FieldName = 'PZ'
      Size = 10
    end
    object sqlGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 8
    end
    object sqlGostiTIP_GOST: TStringField
      DisplayLabel = 'Tip Gosta'
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object sqlGostiSTALNOST: TStringField
      DisplayLabel = 'Stalnost'
      FieldName = 'STALNOST'
      Size = 3
    end
    object opeeopeorpoperopeorpere: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlGostiSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum Rojstva'
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlGostiEMSO: TStringField
      DisplayLabel = 'EM'#352'O'
      FieldName = 'EMSO'
      Size = 13
    end
    object sqlGostiKRAJ_ROJSTVA: TStringField
      DisplayLabel = 'Kraj Rojstva'
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlGostiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov Ulica'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      DisplayLabel = 'Naslov Po'#353'ta'
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Naslov Kraj'
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlGostiOBCINA_ID: TFloatField
      DisplayLabel = 'Ob'#269'ina ID'
      FieldName = 'OBCINA_ID'
    end
    object sqlGostiDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr'#382'ava ID'
      FieldName = 'DRZAVA_ID'
    end
    object sqlGostiPODJETJE: TStringField
      DisplayLabel = 'Podjetje'
      FieldName = 'PODJETJE'
      Size = 40
    end
    object sqlGostiPOKLIC_ID: TStringField
      DisplayLabel = 'Poklic ID'
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object sqlGostiDEJAVNOST_ID: TStringField
      DisplayLabel = 'Dejavnost ID'
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object sqlGostiSTOPNJA_IZOB: TFloatField
      DisplayLabel = 'Stopnja Izobrazbe'
      FieldName = 'STOPNJA_IZOB'
    end
    object sqlGostiSTAN: TFloatField
      DisplayLabel = 'Stan'
      FieldName = 'STAN'
    end
    object sqlGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object sqlGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object sqlGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object sqlGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object sqlGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object sqlGostiSPOROCILA: TStringField
      DisplayLabel = 'Sporo'#269'ila'
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object sqlGostiINTERES: TFloatField
      DisplayLabel = 'Interes'
      FieldName = 'INTERES'
    end
    object sqlGostiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlGostiSTEVILO_BIVANJ: TFloatField
      DisplayLabel = #352't. Bivanj'
      FieldName = 'STEVILO_BIVANJ'
    end
    object sqlGostiTEL: TStringField
      DisplayLabel = 'Tel. '#352't'
      FieldName = 'TEL'
      Size = 50
    end
    object sqlGostiFAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Size = 50
    end
    object sqlGostiEMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlGostiZZZSSTEV: TStringField
      DisplayLabel = 'ZZZS '#352't.'
      FieldName = 'ZZZSSTEV'
      Size = 9
    end
    object sqlGostiTITULA: TStringField
      DisplayLabel = 'Titula'
      FieldName = 'TITULA'
    end
    object sqlGostiKREDIT_KARD: TStringField
      DisplayLabel = 'Kredit Kart.'
      FieldName = 'KREDIT_KARD'
      Size = 150
    end
    object sqlGostiPRIPADNOST: TStringField
      DisplayLabel = 'Pripadnost'
      FieldName = 'PRIPADNOST'
    end
    object sqlGostiPOPUST_ID: TFloatField
      DisplayLabel = 'Popust ID'
      FieldName = 'POPUST_ID'
    end
    object sqlGostiODSTOTEK: TFloatField
      DisplayLabel = 'Odstotek'
      FieldName = 'ODSTOTEK'
    end
    object sqlGostiPRIIMEK: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlGostiIME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Size = 40
    end
    object sqlGostiBONUS: TFloatField
      DisplayLabel = 'Bonus'
      FieldName = 'BONUS'
    end
    object sqlGostiDRZAVLJAN_ID: TFloatField
      DisplayLabel = 'Dr'#382'avljan ID'
      FieldName = 'DRZAVLJAN_ID'
    end
    object sqlGostiNASLOV_PODJETJE: TStringField
      DisplayLabel = 'Naslov Podjetja'
      FieldName = 'NASLOV_PODJETJE'
      Size = 40
    end
    object sqlGostiKRAJ_PODJETJE: TStringField
      DisplayLabel = 'Kraj Podjetje'
      FieldName = 'KRAJ_PODJETJE'
      Size = 40
    end
    object sqlGostiDAVCNAST_PODJETJE: TStringField
      DisplayLabel = 'Dav'#269'na '#352't. Podjetja'
      FieldName = 'DAVCNAST_PODJETJE'
      Size = 24
    end
    object sqlGostiCRM_ID: TStringField
      DisplayLabel = 'CRM ID'
      FieldName = 'CRM_ID'
      Size = 24
    end
    object sqlGostiOSEBA_ID_STAT: TFloatField
      DisplayLabel = 'Oseba ID Stat.'
      FieldName = 'OSEBA_ID_STAT'
    end
    object sqlGostiCRM_RAZRED_ID: TFloatField
      DisplayLabel = 'CRM Razred ID'
      FieldName = 'CRM_RAZRED_ID'
    end
    object sqlGostiDATUM_SPREMEMBE: TDateTimeField
      DisplayLabel = 'Datum Spremembe'
      FieldName = 'DATUM_SPREMEMBE'
    end
    object sqlGostiSPREJET_OBRAZEC: TStringField
      DisplayLabel = 'Sprejet Obrazec'
      FieldName = 'SPREJET_OBRAZEC'
      Size = 1
    end
    object sqlGostiDATUM_OBRAZEC: TDateTimeField
      DisplayLabel = 'Datum Obrazca'
      FieldName = 'DATUM_OBRAZEC'
    end
    object sqlGostiJEZIK_SK: TFloatField
      DisplayLabel = 'Jezikovna Skupina'
      FieldName = 'JEZIK_SK'
    end
    object sqlGostiCRM: TFloatField
      FieldName = 'CRM'
    end
    object sqlGostiTEL_GSM: TStringField
      DisplayLabel = 'Tel '#352't. GSM'
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlGostiPZ_KARTICA: TStringField
      DisplayLabel = 'PZ Kartica'
      FieldName = 'PZ_KARTICA'
      Size = 255
    end
    object sqlGostiVIR_PRIDOBITVE: TStringField
      DisplayLabel = 'Vir Pridobitve'
      FieldName = 'VIR_PRIDOBITVE'
      Size = 255
    end
    object sqlGostiSTRM_PRISTOPA: TFloatField
      DisplayLabel = 'Strm. Pristopa'
      FieldName = 'STRM_PRISTOPA'
    end
    object sqlGostiOPERATER_PRISTOPA: TFloatField
      DisplayLabel = 'Operater Pristopa'
      FieldName = 'OPERATER_PRISTOPA'
    end
    object sqlGostiDATUM_PRISTOPA: TDateTimeField
      DisplayLabel = 'Datum Pristopa'
      FieldName = 'DATUM_PRISTOPA'
    end
    object sqlGostiSKUPAJ_TOCKE: TFloatField
      DisplayLabel = 'Skupaj To'#269'ke'
      FieldName = 'SKUPAJ_TOCKE'
    end
    object sqlGostiKORISCENE_TOCKE: TFloatField
      DisplayLabel = 'Kori'#353#269'ene To'#269'ke'
      FieldName = 'KORISCENE_TOCKE'
    end
    object sqlGostiSTANJE: TFloatField
      DisplayLabel = 'Stanje'
      FieldName = 'STANJE'
    end
    object sqlGostiNIVO_CLANSTVA: TFloatField
      DisplayLabel = 'Nivo '#268'lanstva'
      FieldName = 'NIVO_CLANSTVA'
    end
    object sqlGostiPARTNER_ID: TFloatField
      DisplayLabel = 'Partner ID'
      FieldName = 'PARTNER_ID'
    end
    object sqlGostiCRM_OBRAZEC_PODPISAN: TFloatField
      DisplayLabel = 'CRM Obrazec Podpisan'
      FieldName = 'CRM_OBRAZEC_PODPISAN'
    end
    object sqlGostiCRM_DATUM_PODPISA: TDateTimeField
      DisplayLabel = 'CRM Datum Podpisa'
      FieldName = 'CRM_DATUM_PODPISA'
    end
    object sqlGostiCRM_STATUS_CLANSTVA: TFloatField
      DisplayLabel = 'CRM Status '#268'lanstva'
      FieldName = 'CRM_STATUS_CLANSTVA'
    end
    object sqlGostiKREDIT_KARD_2: TStringField
      DisplayLabel = 'Kredit Kart. #2'
      FieldName = 'KREDIT_KARD_2'
      Size = 50
    end
    object sqlGostiOSEBA_ID_SPREMEMBE: TFloatField
      DisplayLabel = 'Oseba ID Spremembe'
      FieldName = 'OSEBA_ID_SPREMEMBE'
    end
    object sqlGostiSPOROCILA_PREK: TStringField
      DisplayLabel = 'Sporo'#269'ila Prek'
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlGostiTIP_OBRAZEC: TStringField
      DisplayLabel = 'Tip Obrazec'
      FieldName = 'TIP_OBRAZEC'
      Size = 1
    end
    object sqlGostiWRM: TStringField
      FieldName = 'WRM'
      Size = 1
    end
    object sqlGostiTIP_STALNOSTI_ID: TFloatField
      DisplayLabel = 'Tip Stalnosti ID'
      FieldName = 'TIP_STALNOSTI_ID'
    end
    object sqlGostiTIP_SPECIFIK_ID: TFloatField
      DisplayLabel = 'Tip Specifikacije ID'
      FieldName = 'TIP_SPECIFIK_ID'
    end
    object sqlGostiTIP_SLH_ID: TFloatField
      DisplayLabel = 'Tip SLH ID'
      FieldName = 'TIP_SLH_ID'
    end
    object sqlGostiOZNACENO: TFloatField
      DisplayLabel = 'Ozn.'
      FieldName = 'OZNACENO'
      ProviderFlags = []
    end
    object sqlGostiNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 255
    end
    object sqlGostiOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 1000
    end
    object sqlGostiPOZOR: TStringField
      FieldName = 'POZOR'
      Origin = 'POZOR'
      Size = 1
    end
  end
  object providerGosti: TDataSetProvider
    DataSet = sqlGosti
    Left = 82
    Top = 14
  end
  object tblGosti: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerGosti'
    Left = 162
    Top = 16
    object tblGostiGOST_ID: TFloatField
      DisplayLabel = 'Gost ID'
      FieldName = 'GOST_ID'
    end
    object tblGostiPZ: TStringField
      FieldName = 'PZ'
      Size = 10
    end
    object tblGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 8
    end
    object tblGostiTIP_GOST: TStringField
      DisplayLabel = 'Tip Gost ID'
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      DisplayLabel = 'Stalnost'
      FieldName = 'STALNOST'
      Size = 3
    end
    object tblGostiNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblGostiSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum Rojstva'
      FieldName = 'DAT_ROJSTVA'
    end
    object tblGostiEMSO: TStringField
      DisplayLabel = 'EM'#352'O'
      FieldName = 'EMSO'
      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      DisplayLabel = 'Kraj Rojstva'
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object tblGostiNAS_ULICA: TStringField
      DisplayLabel = 'Naslov Ulica'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostiNAS_POSTA: TStringField
      DisplayLabel = 'Naslov Po'#353'ta'
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblGostiNAS_KRAJ: TStringField
      DisplayLabel = 'Naslov Kraj'
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostiOBCINA_ID: TFloatField
      DisplayLabel = 'Ob'#269'ina ID'
      FieldName = 'OBCINA_ID'
    end
    object tblGostiDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr'#382'ava ID'
      FieldName = 'DRZAVA_ID'
    end
    object tblGostiPODJETJE: TStringField
      DisplayLabel = 'Podjetje'
      FieldName = 'PODJETJE'
      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      DisplayLabel = 'Poklic ID'
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      DisplayLabel = 'Dejavnost ID'
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      DisplayLabel = 'Stopnja Izobrazbe'
      FieldName = 'STOPNJA_IZOB'
    end
    object tblGostiSTAN: TFloatField
      DisplayLabel = 'Stan'
      FieldName = 'STAN'
    end
    object tblGostiTIP_OS_DOK: TStringField
      DisplayLabel = 'Tip Os. Dok.'
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      DisplayLabel = 'ID Os. Dok.'
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      DisplayLabel = 'Izd. Os. Dok.'
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      DisplayLabel = 'Dat. Izd. Os. Dok.'
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      DisplayLabel = 'Dat. Velj. Os. Dok.'
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object tblGostiSPOROCILA: TStringField
      DisplayLabel = 'Sporo'#269'ila'
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object tblGostiINTERES: TFloatField
      DisplayLabel = 'Interes'
      FieldName = 'INTERES'
    end
    object tblGostiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblGostiSTEVILO_BIVANJ: TFloatField
      DisplayLabel = #352't. Bivanj'
      FieldName = 'STEVILO_BIVANJ'
    end
    object tblGostiTEL: TStringField
      DisplayLabel = 'Tel. '#352't.'
      FieldName = 'TEL'
      Size = 50
    end
    object tblGostiFAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Size = 50
    end
    object tblGostiEMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblGostiZZZSSTEV: TStringField
      DisplayLabel = 'ZZZS '#352't.'
      FieldName = 'ZZZSSTEV'
      Size = 9
    end
    object tblGostiTITULA: TStringField
      DisplayLabel = 'Titula'
      FieldName = 'TITULA'
    end
    object tblGostiKREDIT_KARD: TStringField
      DisplayLabel = 'Kredit Kart.'
      FieldName = 'KREDIT_KARD'
      Size = 150
    end
    object tblGostiPRIPADNOST: TStringField
      DisplayLabel = 'Pripadnost'
      FieldName = 'PRIPADNOST'
    end
    object tblGostiPOPUST_ID: TFloatField
      DisplayLabel = 'Popust ID'
      FieldName = 'POPUST_ID'
    end
    object tblGostiODSTOTEK: TFloatField
      DisplayLabel = 'Odstotek'
      FieldName = 'ODSTOTEK'
    end
    object tblGostiPRIIMEK: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object tblGostiIME: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'IME'
      Size = 40
    end
    object tblGostiBONUS: TFloatField
      DisplayLabel = 'Bonus'
      FieldName = 'BONUS'
    end
    object tblGostiDRZAVLJAN_ID: TFloatField
      DisplayLabel = 'Dr'#382'avljan ID'
      FieldName = 'DRZAVLJAN_ID'
    end
    object tblGostiNASLOV_PODJETJE: TStringField
      DisplayLabel = 'Naslov Podjetje'
      FieldName = 'NASLOV_PODJETJE'
      Size = 40
    end
    object tblGostiKRAJ_PODJETJE: TStringField
      DisplayLabel = 'Kraj Podjetje'
      FieldName = 'KRAJ_PODJETJE'
      Size = 40
    end
    object tblGostiDAVCNAST_PODJETJE: TStringField
      DisplayLabel = 'Dav'#269'na Pt. Podjetje'
      FieldName = 'DAVCNAST_PODJETJE'
      Size = 24
    end
    object tblGostiCRM_ID: TStringField
      DisplayLabel = 'CRM ID'
      FieldName = 'CRM_ID'
      Size = 24
    end
    object tblGostiOSEBA_ID_STAT: TFloatField
      DisplayLabel = 'Oseba ID Stat.'
      FieldName = 'OSEBA_ID_STAT'
    end
    object tblGostiCRM_RAZRED_ID: TFloatField
      DisplayLabel = 'CRM Razred ID'
      FieldName = 'CRM_RAZRED_ID'
    end
    object tblGostiDATUM_SPREMEMBE: TDateTimeField
      DisplayLabel = 'Datum Spremembe'
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblGostiSPREJET_OBRAZEC: TStringField
      DisplayLabel = 'Sprejet Obrazec'
      FieldName = 'SPREJET_OBRAZEC'
      Size = 1
    end
    object tblGostiDATUM_OBRAZEC: TDateTimeField
      DisplayLabel = 'Datum Obrazec'
      FieldName = 'DATUM_OBRAZEC'
    end
    object tblGostiJEZIK_SK: TFloatField
      DisplayLabel = 'Jezikovna Skupina'
      FieldName = 'JEZIK_SK'
    end
    object tblGostiCRM: TFloatField
      FieldName = 'CRM'
    end
    object tblGostiTEL_GSM: TStringField
      DisplayLabel = 'Tel. '#352't. GSM'
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object tblGostiPZ_KARTICA: TStringField
      DisplayLabel = 'PZ Kartica'
      FieldName = 'PZ_KARTICA'
      Size = 255
    end
    object tblGostiVIR_PRIDOBITVE: TStringField
      DisplayLabel = 'Vir Pridobitve'
      FieldName = 'VIR_PRIDOBITVE'
      Size = 255
    end
    object tblGostiSTRM_PRISTOPA: TFloatField
      DisplayLabel = 'Strm. Pristopa'
      FieldName = 'STRM_PRISTOPA'
    end
    object tblGostiOPERATER_PRISTOPA: TFloatField
      DisplayLabel = 'Operater Pristopa'
      FieldName = 'OPERATER_PRISTOPA'
    end
    object tblGostiDATUM_PRISTOPA: TDateTimeField
      DisplayLabel = 'Datum Pristopa'
      FieldName = 'DATUM_PRISTOPA'
    end
    object tblGostiSKUPAJ_TOCKE: TFloatField
      DisplayLabel = 'Skupaj To'#269'ke'
      FieldName = 'SKUPAJ_TOCKE'
    end
    object tblGostiKORISCENE_TOCKE: TFloatField
      DisplayLabel = 'Kori'#353#269'ene To'#269'ke'
      FieldName = 'KORISCENE_TOCKE'
    end
    object tblGostiSTANJE: TFloatField
      DisplayLabel = 'Stanje'
      FieldName = 'STANJE'
    end
    object tblGostiNIVO_CLANSTVA: TFloatField
      DisplayLabel = 'Nivo '#268'lanstva'
      FieldName = 'NIVO_CLANSTVA'
    end
    object tblGostiPARTNER_ID: TFloatField
      DisplayLabel = 'Partner ID'
      FieldName = 'PARTNER_ID'
    end
    object tblGostiCRM_OBRAZEC_PODPISAN: TFloatField
      DisplayLabel = 'CRM Obrazec Podpisan'
      FieldName = 'CRM_OBRAZEC_PODPISAN'
    end
    object tblGostiCRM_DATUM_PODPISA: TDateTimeField
      DisplayLabel = 'CRM Datum Podpisa'
      FieldName = 'CRM_DATUM_PODPISA'
    end
    object tblGostiCRM_STATUS_CLANSTVA: TFloatField
      DisplayLabel = 'CRM Status '#268'lanstva'
      FieldName = 'CRM_STATUS_CLANSTVA'
    end
    object tblGostiKREDIT_KARD_2: TStringField
      DisplayLabel = 'Kredit Kart. #2'
      FieldName = 'KREDIT_KARD_2'
      Size = 50
    end
    object tblGostiOSEBA_ID_SPREMEMBE: TFloatField
      DisplayLabel = 'Oseba ID Spremembe'
      FieldName = 'OSEBA_ID_SPREMEMBE'
    end
    object tblGostiSPOROCILA_PREK: TStringField
      DisplayLabel = 'Sporo'#269'ila Prek'
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
    object tblGostiTIP_OBRAZEC: TStringField
      DisplayLabel = 'Tip Obrazca'
      FieldName = 'TIP_OBRAZEC'
      Size = 1
    end
    object tblGostiWRM: TStringField
      FieldName = 'WRM'
      Size = 1
    end
    object tblGostiTIP_STALNOSTI_ID: TFloatField
      DisplayLabel = 'Tip Stalnosti ID'
      FieldName = 'TIP_STALNOSTI_ID'
    end
    object tblGostiTIP_SPECIFIK_ID: TFloatField
      DisplayLabel = 'Tip Specifik ID'
      FieldName = 'TIP_SPECIFIK_ID'
    end
    object tblGostiTIP_SLH_ID: TFloatField
      DisplayLabel = 'Tip SLH ID'
      FieldName = 'TIP_SLH_ID'
    end
    object tblGostiOZNACENO: TFloatField
      FieldName = 'OZNACENO'
      ProviderFlags = []
    end
    object tblGostiNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 255
    end
    object tblGostiOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 1000
    end
    object tblGostiPOZOR: TStringField
      FieldName = 'POZOR'
      Origin = 'POZOR'
      Size = 1
    end
  end
  object dsGosti: TDataSource
    DataSet = tblGosti
    Left = 234
    Top = 14
  end
end
