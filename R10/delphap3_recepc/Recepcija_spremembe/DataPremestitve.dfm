object dmPremestitve: TdmPremestitve
  Left = 362
  Top = 221
  Height = 474
  Width = 480
  object sqlPTT_Sobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select STORITEV.NAZIV as Storitev, IMPULZI.DATUM_KLICA as Dat_Za' +
        'c,'
      '       IMPULZI.IMPULZI as Koliko, IMPULZI.CENA as Cena,'
      '       IMPULZI.IMPULZI*IMPULZI.CENA as Znesek,'
      
        '       nvl(IMPULZI.VALUTA_ID,:VValuta) as VALUTA_ID, VALUTA.OZNA' +
        'KA,'
      '       IMPULZI.IMPULZI_AI as CENIK_AI,'
      
        '       SUBSTR('#39'`tevilka :   '#39'||TO_CHAR(TELEFON_ID)||'#39'           ' +
        '                             '#39',1,50) as ImeGosta,'
      '  null as PRIJAVA_ID,'
      '  null as OBRAT_ID,'
      '  null as VRSTA_STORITVE,'
      '  null as STORITEV_ID,'
      '  null as CENA_SIT,'
      '  null as CENA_VLT,'
      '  null as VALUTA_ID,'
      '  null as PREMESTITEV_ID,'
      '  null as GOST_ID,'
      '  null as POGODBA_ID'
      'from IMPULZI,STORITEV,VALUTA'
      'where nvl(IMPULZI.VALUTA_ID,:VValuta) = VALUTA.VALUTA_ID and'
      '      STORITEV.VRSTA_STORITVE = 5 and'
      '      STORITEV.STORITEV_ID = :Stor and'
      '      IMPULZI.TELEFON_ID= :Tele and'
      '      IMPULZI.DATUM_KLICA>= :Date and'
      '      IMPULZI.IMPULZI>0 and'
      '      IMPULZI.STATUS=0  and'
      '      (IMPULZI.FIRMA=:Firma or 0=:Firma)'
      '')
    Params.Data = {
      01000700075656616C75746100000000075656616C757461000000000453746F
      72000304000000000000000454656C6500030400000000000000044461746500
      0B080000002C845D40CB420000054669726D6100000000054669726D61000000
      00}
    Left = 136
    Top = 12
    object sqlPTT_SobeSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPTT_SobeDAT_ZAC: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DAT_ZAC'
    end
    object sqlPTT_SobeKOLIKO: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'KOLIKO'
    end
    object sqlPTT_SobeCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPTT_SobeZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPTT_SobeOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlPTT_SobeCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlPTT_SobeIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPTT_SobeOblika: TStringField
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPTT_SobeDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPTT_SobeVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
  end
  object sqlPrenosNPL: TFDQuery
    OnCalcFields = sqlPrenosNPLCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.NAZIV as ImeGosta,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      
        '       STORITEV.NAZIV as Storitev, PREMESTITEV.DAT_ZAC,PREMESTIT' +
        'EV.DAT_KON,'
      '       PREMESTITEV.KOLICINA, PREMESTITEV.CENA_SIT,'
      '       PREMESTITEV.CENA_VLT, PREMESTITEV.VALUTA_ID,'
      
        '       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID, PRIJA' +
        'VA.GOST_ID,'
      
        '       PREMESTITEV.OBRAT_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.P' +
        'OGODBA_ID,'
      '       PREMESTITEV.OBLIKA_STORITVE'
      'from  GOST, STORITEV, PREMESTITEV, PRIJAVA'
      'where PRIJAVA.GOST_ID = GOST.GOST_ID and'
      
        '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) an' +
        'd'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      
        '      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STO' +
        'RITVE=1) AND (PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.CENA_VLT<>0' +
        ') AND Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) ) O' +
        'R'
      
        '        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*' +
        'PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.KOLICINA*PREMESTITEV.CENA' +
        '_VLT<>0) ) ) and'
      '      PREMESTITEV.PRIJAVLJEN = '#39'D'#39' AND'
      '      PREMESTITEV.IZPIS_DANE = 0 and'
      '      PREMESTITEV.RACUN_ID_PLACILO is null and'
      '      PREMESTITEV.VRSTA_STORITVE>4 and'
      '      PREMESTITEV.OBRAT_ID = :Obrat and'
      '      PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.PRIJAVLJEN = '#39'N'#39' and'
      '      PRIJAVA.GOST_ID = :Gost'
      'order by PREMESTITEV.DAT_ZAC'
      '')
    Params.Data = {
      01000200054F6272617400030400130F2000000104476F737400030400452500
      000001}
    Left = 136
    Top = 64
    object sqlPrenosNPLSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      DisplayWidth = 35
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrenosNPLDAT_ZAC: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DAT_ZAC'
    end
    object sqlPrenosNPLKOLICINA: TFloatField
      DisplayLabel = 'Koliina'
      DisplayWidth = 10
      FieldName = 'KOLICINA'
    end
    object sqlPrenosNPLCena: TFloatField
      DisplayWidth = 10
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosNPLZnesek: TFloatField
      DisplayWidth = 10
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosNPLOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlPrenosNPLPRIJAVA_ID: TFloatField
      DisplayLabel = 'Prijava'
      DisplayWidth = 10
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrenosNPLOBRAT_ID: TFloatField
      DisplayLabel = 'Obrat'
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
    end
    object sqlPrenosNPLIMEGOSTA: TStringField
      DisplayWidth = 50
      FieldName = 'IMEGOSTA'
      Visible = False
      Size = 50
    end
    object sqlPrenosNPLVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlPrenosNPLSTORITEV_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
      Visible = False
    end
    object sqlPrenosNPLCENA_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlPrenosNPLCENA_VLT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlPrenosNPLVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlPrenosNPLPREMESTITEV_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PREMESTITEV_ID'
      Visible = False
    end
    object sqlPrenosNPLGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlPrenosNPLCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object sqlPrenosNPLPOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlPrenosNPLOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlPrenosNPLOblika: TStringField
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosNPLDAT_KON: TDateTimeField
      DisplayLabel = 'Datum do'
      FieldName = 'DAT_KON'
    end
    object sqlPrenosNPLDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPrenosNPLKoliko: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'Koliko'
      Calculated = True
    end
  end
  object dsPrenosNPL: TDataSource
    DataSet = sqlPrenosNPL
    Left = 130
    Top = 138
  end
  object sqlPrenosDS: TFDQuery
    OnCalcFields = sqlPrenosDSCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select GOST.NAZIV as ImeGosta, PREMESTITEV.VRSTA_STORITVE, PREME' +
        'STITEV.STORITEV_ID,'
      
        '       STORITEV.NAZIV as Storitev, PREMESTITEV.DAT_ZAC,PREMESTIT' +
        'EV.DAT_KON,'
      '       PREMESTITEV.KOLICINA, PREMESTITEV.CENA_SIT,'
      '       PREMESTITEV.CENA_VLT, PREMESTITEV.VALUTA_ID,'
      
        '       PREMESTITEV.PRIJAVA_ID, PREMESTITEV.PREMESTITEV_ID, PRIJA' +
        'VA.GOST_ID,'
      
        '       PREMESTITEV.OBRAT_ID, PREMESTITEV.CENIK_AI, PREMESTITEV.P' +
        'OGODBA_ID,'
      '       PREMESTITEV.OBLIKA_STORITVE'
      'from PREMESTITEV, PRIJAVA, GOST, STORITEV'
      'where PREMESTITEV.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and'
      '      PREMESTITEV.VRSTA_STORITVE>4 and'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39' and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID and'
      
        '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) an' +
        'd'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PRIJAVA.PRIJAVA_ID = :Gost and'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      'order by PREMESTITEV.DAT_ZAC'
      '')
    Params.Data = {
      0100020004476F737400030400865100000001054F6272617400030400130F20
      000001}
    Left = 216
    Top = 64
    object sqlPrenosDSSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrenosDSDAT_ZAC: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DAT_ZAC'
    end
    object sqlPrenosDSKOLICINA: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'KOLICINA'
    end
    object sqlPrenosDSCena: TFloatField
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosDSZnesek: TFloatField
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosDSOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldName = 'Oznaka'
      Size = 7
      Calculated = True
    end
    object sqlPrenosDSIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPrenosDSVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrenosDSSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlPrenosDSCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrenosDSCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrenosDSVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrenosDSPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrenosDSPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object sqlPrenosDSGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlPrenosDSOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPrenosDSCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlPrenosDSPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPrenosDSOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlPrenosDSOblika: TStringField
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosDSDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrenosDSDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPrenosDSKoliko: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'Koliko'
      Calculated = True
    end
  end
  object sqlPrenosREZ_osn: TFDQuery
    OnCalcFields = sqlPrenosREZ_osnCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select STORITEV.TIP_OBROK as ImeGosta, REZERV_STORITVE.VRSTA_STO' +
        'RITVE, REZERV_STORITVE.STORITEV_ID,'
      
        '       STORITEV.NAZIV as Storitev, REZERV_STORITVE.NAC_OBR_STORI' +
        'TEV,'
      
        '       decode(:Kontrola,2,REZERV_STORITVE.KOLICINA - nvl(REZERV_' +
        'STORITVE.KORISTI,0), 1) as KOLICINA,'
      '       REZERV_STORITVE.KOLICINA as KOL_ORG,'
      
        '       REZERV_STORITVE.CENA as CENA_VLT, REZERV_STORITVE.VALUTA_' +
        'ID,'
      
        '       REZERV_STORITVE.OBLIKA_STORITVE,REZERV_STORITVE.CENIK_AI ' +
        'as CEN_AI, REZERV_STORITVE.POGODBA_ID,'
      
        '       STORITEV.CAS_NORM as PREMESTITEV_ID, REZERV_STORITVE.OBRA' +
        'T_ID, REZERV_STORITVE.AG_POPUST_ODS'
      'from REZERV_STORITVE, STORITEV'
      
        'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      
        '      ((REZERV_STORITVE.KOLICINA > nvl(REZERV_STORITVE.KORISTI,0' +
        ')) or (:Kontrola = 0)) and'
      '      REZERV_STORITVE.VRSTA_STORITVE > 4 and'
      '      REZERV_STORITVE.REZERVACIJA_ID=:Rez and'
      '      REZERV_STORITVE.DOLOCILO_ID=:Dol and'
      '      REZERV_STORITVE.PLACNIK<>:Samoplacnik'
      
        'order by REZERV_STORITVE.VRSTA_STORITVE,REZERV_STORITVE.STORITEV' +
        '_ID'
      '')
    Params.Data = {
      01000500084B6F6E74726F6C6100030400000000000000084B6F6E74726F6C61
      000304000000000000000352657A0003040001000000000103446F6C00030400
      0100000000010B53616D6F706C61636E696B0001020044000001}
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 224
    Top = 184
    object sqlPrenosREZ_osnCena: TFloatField
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosREZ_osnCenik_ai: TIntegerField
      FieldName = 'Cenik_ai'
      Calculated = True
    end
    object sqlPrenosREZ_osnOblika: TStringField
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosREZ_osnOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlPrenosREZ_osnKoliko: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlPrenosREZ_osnIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 1
    end
    object sqlPrenosREZ_osnVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrenosREZ_osnSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlPrenosREZ_osnSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrenosREZ_osnKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrenosREZ_osnCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrenosREZ_osnVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrenosREZ_osnOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlPrenosREZ_osnCEN_AI: TFloatField
      FieldName = 'CEN_AI'
    end
    object sqlPrenosREZ_osnPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPrenosREZ_osnPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object sqlPrenosREZ_osnOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPrenosREZ_osnAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
    end
    object sqlPrenosREZ_osnNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrenosREZ_osnKOL_ORG: TFloatField
      FieldName = 'KOL_ORG'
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
      '                           where DAT_VELJ_OD <= :Danes'
      '                             and OBRAT_ID=:Obr'
      '                             and POGODBA_ID=:Pog)'
      'order by CENIK.STORITEV_ID')
    Params.Data = {
      010007000656616C7574610003040000000000000003506F6700030400000000
      000000034F627200030400000000000000055672737461000304000000000000
      000544616E6573000B080000002C845D40CB420000034F627200030400000000
      00000003506F6700030400000000000000}
    Left = 40
    Top = 108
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
  object ProvPrenos: TProvider
    Constraints = False
    DataSet = sqlPrenosREZ_osn
    Left = 132
    Top = 180
  end
  object sqlPrenosRez: TClientDataSet
    ProviderName = 'ProvPrenos'
    BeforePost = sqlPrenosRezBeforePost
    OnCalcFields = sqlPrenosRezCalcFields
    OnNewRecord = sqlPrenosRezNewRecord
    Left = 48
    Top = 184
    object sqlPrenosRezCena: TFloatField
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosRezCenik_ai: TIntegerField
      FieldName = 'Cenik_ai'
      Calculated = True
    end
    object sqlPrenosRezOblika: TStringField
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosRezOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlPrenosRezKoliko: TFloatField
      DisplayLabel = 'Koliina'
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlPrenosRezIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 1
    end
    object sqlPrenosRezVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrenosRezSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlPrenosRezSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrenosRezKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrenosRezCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrenosRezVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrenosRezOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlPrenosRezCEN_AI: TFloatField
      FieldName = 'CEN_AI'
    end
    object sqlPrenosRezPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlPrenosRezPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object sqlPrenosRezOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPrenosRezAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
    end
    object sqlPrenosRezNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrenosRezKOL_ORG: TFloatField
      FieldName = 'KOL_ORG'
    end
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39' '#39' as ImeGosta, REZERV_STORITVE.VRSTA_STORITVE, REZERV_S' +
        'TORITVE.STORITEV_ID,'
      '       STORITEV.NAZIV as Storitev, sysdate as DAT_ZAC,'
      
        '       REZERV_STORITVE.KOLICINA, REZERV_STORITVE.CENA as CENA_VL' +
        'T, REZERV_STORITVE.VALUTA_ID,'
      
        '       REZERV_STORITVE.OBLIKA_STORITVE,REZERV_STORITVE.CENIK_AI ' +
        'as CEN_AI, REZERV_STORITVE.POGODBA_ID,'
      '       null as CENA_SIT,'
      '       null as PRIJAVA_ID,'
      '       STORITEV.CAS_NORM as PREMESTITEV_ID,'
      '       null as GOST_ID,'
      '       null as OBRAT_ID '
      'from REZERV_STORITVE, STORITEV'
      
        'where REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE > 4 and'
      '      REZERV_STORITVE.REZERVACIJA_ID=:Rez and'
      '      REZERV_STORITVE.DOLOCILO_ID=:Dol and'
      '      REZERV_STORITVE.PLACNIK<>:Samoplacnik'
      
        'order by REZERV_STORITVE.VRSTA_STORITVE,REZERV_STORITVE.STORITEV' +
        '_ID'
      '')
    Params.Data = {
      010003000352657A0003040001000000000103446F6C00030400010000000001
      0B53616D6F706C61636E696B0001020044000001}
    UpdateOptions.UpdateMode = upWhereKeyOnly
    Left = 224
    Top = 134
  end
  object dsPrenosREZ: TDataSource
    DataSet = sqlPrenosRez
    Left = 44
    Top = 238
  end
end
