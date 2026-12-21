object dmPremestitve: TdmPremestitve
  OnCreate = DataModuleCreate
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
      
        '       SUBSTR('#39#352'tevilka :   '#39'||TO_CHAR(TELEFON_ID)||'#39'           ' +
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
      '      IMPULZI.DATUM_KLICA>= :Datum and'
      '      IMPULZI.IMPULZI>0 and'
      '      IMPULZI.STATUS=0  and'
      '      (IMPULZI.FIRMA=:Firma or 0=:Firma)'
      '')
    Left = 136
    Top = 12
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Stor'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tele'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Firma'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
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
      DisplayLabel = 'Koli'#269'ina'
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
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPTT_SobeDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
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
      '      PREMESTITEV.RACUN_ZAP_PLACILO is null and'
      '      PREMESTITEV.VRSTA_STORITVE>=4 and'
      '      PREMESTITEV.OBRAT_ID = :Obrat and'
      '      PRIJAVA.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.PRIJAVLJEN = '#39'N'#39' and'
      '      PRIJAVA.GOST_ID = :Gost'
      'order by PREMESTITEV.DAT_ZAC'
      '')
    Left = 136
    Top = 64
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Gost'
        DataType = ftInteger
        ParamType = ptInput
        Value = 9541
      end>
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
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 10
      FieldName = 'KOLICINA'
    end
    object sqlPrenosNPLCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosNPLZnesek: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosNPLOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosNPLDAT_KON: TDateTimeField
      DisplayLabel = 'Datum do'
      FieldName = 'DAT_KON'
    end
    object sqlPrenosNPLDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPrenosNPLKoliko: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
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
    Left = 216
    Top = 64
    ParamData = <
      item
        Name = 'Gost'
        DataType = ftInteger
        Value = 20870
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 2101011
      end>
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
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
    end
    object sqlPrenosDSCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosDSZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosDSOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosDSDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrenosDSDatumDo: TStringField
      DisplayLabel = 'Datum do'
      FieldKind = fkCalculated
      FieldName = 'DatumDo'
      Calculated = True
    end
    object sqlPrenosDSKoliko: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
  end
  object sqlPrenosREZ_osn: TFDQuery
    OnCalcFields = sqlPrenosREZ_osnCalcFields
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvUpdateMode]
    SQL.Strings = (
      
        'select S.TIP_OBROK as ImeGosta, RS.VRSTA_STORITVE, RS.STORITEV_I' +
        'D,'
      '       S.NAZIV as Storitev, RS.NAC_OBR_STORITEV,'
      
        '       case when :Kontrola=2 then RS.KOLICINA - coalesce(RS.KORI' +
        'STI,0) else 1 end as KOLICINA,'
      '       RS.KOLICINA as KOL_ORG,'
      '       RS.CENA as CENA_VLT, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE,RS.CENIK_AI as CEN_AI, RS.POGODBA_ID,'
      
        '       S.CAS_NORM as PREMESTITEV_ID, RS.OBRAT_ID, RS.AG_POPUST_O' +
        'DS,'
      '       MIN(RS.DATUM) DATUM,'
      
        '       MAX(case when RS.OBLIKA_STORITVE=1 then RS.DATUM+1 else R' +
        'S.DATUM end) DATUM_DO,'
      
        '       RS.OBROKI, RS.KUHINJA_ID, RS.KUHINJA_ID_K, RS.KUHINJA_ID_' +
        'V'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '       left outer join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA' +
        '_STORITVE'
      
        '                                and S.STORITEV_ID = RS.STORITEV_' +
        'ID'
      
        'where ((RS.KOLICINA > coalesce(RS.KORISTI,0)) or (:Kontrola = 0)' +
        ') and'
      '      RS.VRSTA_STORITVE > 4 and'
      '      RS.REZERVACIJA_ID=:Rez and'
      '      RS.DOLOCILO_ID=:Dol and'
      '      RS.PLACNIK<>:Samoplacnik'
      'group by S.TIP_OBROK, RS.VRSTA_STORITVE, RS.STORITEV_ID,'
      '       S.NAZIV, RS.NAC_OBR_STORITEV,'
      
        '       case when :Kontrola=2 then RS.KOLICINA - coalesce(RS.KORI' +
        'STI,0) else 1 end,'
      '       RS.KOLICINA,'
      '       RS.CENA, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE,RS.CENIK_AI, RS.POGODBA_ID,'
      '       S.CAS_NORM, RS.OBRAT_ID, RS.AG_POPUST_ODS,'
      
        '       RS.OBROKI, RS.KUHINJA_ID, RS.KUHINJA_ID_K, RS.KUHINJA_ID_' +
        'V'
      'order by RS.VRSTA_STORITVE,RS.STORITEV_ID')
    Left = 224
    Top = 184
    ParamData = <
      item
        Name = 'Kontrola'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Samoplacnik'
        DataType = ftString
        ParamType = ptInput
        Value = 'D'
      end>
    object sqlPrenosREZ_osnCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosREZ_osnCenik_ai: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Cenik_ai'
      Calculated = True
    end
    object sqlPrenosREZ_osnOblika: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosREZ_osnOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlPrenosREZ_osnKoliko: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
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
    object sqlPrenosREZ_osnDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlPrenosREZ_osnDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object sqlPrenosREZ_osnOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Size = 3
    end
    object sqlPrenosREZ_osnKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlPrenosREZ_osnKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlPrenosREZ_osnKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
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
      
        'where (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace))'
      '  and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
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
    Left = 40
    Top = 286
    ParamData = <
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'Valuta'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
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
  object sqlPrenosRez: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'Kontrola'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'Dol'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftString
        Name = 'Samoplacnik'
        ParamType = ptInput
        Value = 'D'
      end>
    ProviderName = 'ProvPrenos'
    BeforePost = sqlPrenosRezBeforePost
    OnCalcFields = sqlPrenosRezCalcFields
    OnNewRecord = sqlPrenosRezNewRecord
    Left = 38
    Top = 140
    object sqlPrenosRezCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrenosRezCenik_ai: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Cenik_ai'
      Calculated = True
    end
    object sqlPrenosRezOblika: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oblika'
      Calculated = True
    end
    object sqlPrenosRezOznaka: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Calculated = True
    end
    object sqlPrenosRezKoliko: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldKind = fkCalculated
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
    object sqlPrenosRezDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlPrenosRezDATUM_DO: TDateTimeField
      DisplayLabel = 'Datum do'
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object sqlPrenosRezOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Size = 3
    end
    object sqlPrenosRezKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlPrenosRezKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlPrenosRezKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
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
    Left = 224
    Top = 134
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'Samoplacnik'
        DataType = ftString
        Value = 'D'
      end>
  end
  object dsPrenosREZ: TDataSource
    DataSet = sqlPrenosRez
    Left = 34
    Top = 194
  end
  object ProvPrenos: TDataSetProvider
    DataSet = sqlPrenosREZ_osn
    Constraints = False
    Left = 132
    Top = 180
  end
  object sqlTT_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK.STORITEV_ID, '
      
        '       STORITEV.PLANSKA_CENA as LETO_OD, STORITEV.MINIMALNACENA ' +
        'as LETO_DO,'
      '       STORITEV.MAX_POPUST as OPROSCEN,'
      '       CENIK_VR.CENA as CenaStoritve'
      'from CENIK, CENIK_VR, STORITEV'
      'where (:KRITERIJ_komplat_replace)'
      '  and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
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
    Left = 136
    Top = 284
    ParamData = <
      item
        Name = 'KRITERIJ_komplat_replace'
      end
      item
        Name = 'Valuta'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end>
  end
  object sqlTT_Bivanje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK.STORITEV_ID, '
      
        '       STORITEV.PLANSKA_CENA as LETO_OD, STORITEV.MINIMALNACENA ' +
        'as LETO_DO,'
      '       STORITEV.MAX_POPUST as OPROSCEN,'
      '       CENIK_VR.CENA as CenaStoritve'
      'from CENIK, CENIK_VR, STORITEV, STORITEV_DAJATEV'
      'where CENIK.STORITEV_ID = STORITEV_DAJATEV.DAJATEV_ID'
      '  and STORITEV_DAJATEV.BIVANJE_ID = :Biv_id'
      '  and (:KRITERIJ_komplat_replace)'
      '  and CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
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
      'order by CENIK.STORITEV_ID'
      '')
    Left = 224
    Top = 282
    ParamData = <
      item
        Name = 'Biv_id'
      end
      item
        Name = 'KRITERIJ_komplat_replace'
      end
      item
        Name = 'Valuta'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'Pog'
        DataType = ftInteger
      end>
  end
  object sqlInsert_Akcija_kupini: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'INSERT INTO AKCIJA_KUPONI ('
      '  KUPON_ID,'
      '  AKCIJA_ID,'
      '  PRIJAVA_ID,'
      '  SKUPINA_ID,'
      '  DATUM_OD,'
      '  DATUM_DO'
      ')'
      'select KUPONKODA() as KUPON_ID,'
      '       CS.AKCIJA_ID,'
      '       PR.PRIJAVA_ID,'
      
        '       case when P.SKUPINA_ID<>0 then P.SKUPINA_ID end SKUPINA_I' +
        'D,'
      '       Trunc(P.DAT_PRI) DATUM_OD, Trunc(P.DAT_ODH) DATUM_DO--,'
      '       ---PR.DAT_ZAC,'
      '       --CN.KOLICINA KOL_NOC,'
      '       --CS.KOLICINA, CS.PER_STAY'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '     inner join CENIK_SEST CN on CN.CENIK_AI = PR.CENIK_AI'
      '                             and CN.VRSTA_STORITVE = 1'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = PR.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (2,3,5)'
      '                             and coalesce(CS.AKCIJA_ID,0) <> 0'
      'where PR.VRSTA_STORITVE = 3'
      '  --and PR.STATUS = :Status'
      '  and PR.PRIJAVA_ID = :Prijava_id'
      
        '  and case when CS.VRSTA_STORITVE=5 and CN.KOLICINA=1 and CS.PER' +
        '_STAY=1 and  Trunc(P.DAT_PRI) = PR.DAT_ZAC then 1'
      
        '           when CS.VRSTA_STORITVE=5 and CN.KOLICINA=1 and CS.PER' +
        '_STAY=0 then 1'
      
        '           when CS.VRSTA_STORITVE=5 and CN.KOLICINA>1 and CN.KOL' +
        'ICINA=CS.KOLICINA and CS.PER_STAY=0 then 1'
      '           when CS.VRSTA_STORITVE in (2,3) then 1'
      '           else 0 end = 1'
      '')
    Left = 240
    Top = 368
    ParamData = <
      item
        Name = 'PRIJAVA_ID'
        ParamType = ptInput
      end>
  end
  object sqlAkcija_kupini: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select CS.AKCIJA_ID,'
      '       PR.PRIJAVA_ID,'
      
        '       case when P.SKUPINA_ID<>0 then P.SKUPINA_ID end SKUPINA_I' +
        'D,'
      '       Trunc(P.DAT_PRI) DATUM_OD, Trunc(P.DAT_ODH) DATUM_DO,'
      '       PR.DAT_ZAC,'
      '       CN.KOLICINA KOL_NOC,'
      '       CS.KOLICINA, CS.PER_STAY,'
      '       A.naziv'
      'from PREMESTITEV PR'
      '     inner join (select STORITEV_ID, min(DAT_ZAC) DAT'
      '                 from PREMESTITEV'
      '                 where VRSTA_STORITVE = 3'
      '                   and PRIJAVA_ID = :P_ID'
      
        '                 group by STORITEV_ID) PR1 on PR1.STORITEV_ID = ' +
        'PR.STORITEV_ID'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '     inner join CENIK_SEST CN on CN.CENIK_AI = PR.CENIK_AI'
      '                             and CN.VRSTA_STORITVE = 1'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = PR.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (2,3,5)'
      '                             and coalesce(CS.AKCIJA_ID,0) <> 0'
      '     inner join AKCIJA A on A.AKCIJA_ID = CS.AKCIJA_ID'
      
        '                        and PR.DAT_ZAC between A.DATUM_OD and A.' +
        'DATUM_DO'
      
        'where PR.VRSTA_STORITVE = 3 and (0 = :A_ID OR A.AKCIJA_ID = :A_I' +
        'D)'
      '  --and PR.STATUS = :Status'
      '  and PR.PRIJAVA_ID = :P_ID'
      
        '  and case when CS.VRSTA_STORITVE=5 and CS.PER_STAY=1 and PR1.DA' +
        'T = PR.DAT_ZAC then CN.KOLICINA'
      
        '           when CS.VRSTA_STORITVE=5 and CS.PER_STAY=0 and Mod((P' +
        'R.DAT_ZAC-PR1.DAT), CN.KOLICINA)=0 then CN.KOLICINA'
      '           when CS.VRSTA_STORITVE in (2,3) then 1'
      '           else 0 end >= 1'
      '--order by PR.PRIJAVA_ID, PR.DAT_ZAC'
      'union all'
      'select CN.AKCIJA_ID,'
      '       PR.PRIJAVA_ID,'
      
        '       case when P.SKUPINA_ID<>0 then P.SKUPINA_ID end SKUPINA_I' +
        'D,'
      '       Trunc(P.DAT_PRI) DATUM_OD, Trunc(P.DAT_ODH) DATUM_DO,'
      '       DATUM.DATUM,'
      '       PR.KOLICINA KOL_NOC,'
      
        '       case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA else 1 en' +
        'd KOLICINA,'
      '       0.0 PER_STAY,'
      '       A.naziv'
      'from DATUM'
      
        '     inner join PREMESTITEV PR on DATUM.DATUM between trunc(PR.D' +
        'AT_ZAC) and case when PR.OBLIKA_STORITVE=0 then trunc(PR.DAT_ZAC' +
        ') else trunc(PR.DAT_KON)-1 end'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '     inner join CENIK CN on CN.CENIK_AI = PR.CENIK_AI'
      '                        and coalesce(CN.AKCIJA_ID,0) <> 0'
      '     inner join AKCIJA A on A.AKCIJA_ID = CN.AKCIJA_ID'
      
        '                        and PR.DAT_ZAC between A.DATUM_OD and A.' +
        'DATUM_DO'
      
        'where PR.VRSTA_STORITVE = 5 and (0 = :A_ID OR A.AKCIJA_ID = :A_I' +
        'D)'
      '  --and PR.STATUS = :Status'
      '  and PR.PRIJAVA_ID = :P_ID'
      'order by PRIJAVA_ID, DAT_ZAC'
      '')
    Left = 32
    Top = 356
    ParamData = <
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'A_ID'
        ParamType = ptInput
      end>
    object sqlAkcija_kupiniAKCIJA_ID: TFloatField
      FieldName = 'AKCIJA_ID'
      Origin = 'AKCIJA_ID'
    end
    object sqlAkcija_kupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlAkcija_kupiniSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
      Origin = 'SKUPINA_ID'
    end
    object sqlAkcija_kupiniDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
    end
    object sqlAkcija_kupiniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object sqlAkcija_kupiniDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
      Origin = 'DAT_ZAC'
    end
    object sqlAkcija_kupiniKOL_NOC: TFloatField
      FieldName = 'KOL_NOC'
      Origin = 'KOL_NOC'
    end
    object sqlAkcija_kupiniKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlAkcija_kupiniPER_STAY: TFloatField
      FieldName = 'PER_STAY'
      Origin = 'PER_STAY'
    end
    object sqlAkcija_kupiniNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 50
    end
  end
  object sqlInsert_Kupon: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'INSERT INTO AKCIJA_KUPONI ('
      '  KUPON_ID,'
      '  AKCIJA_ID,'
      '  PRIJAVA_ID,'
      '  SKUPINA_ID,'
      '  DATUM_OD,'
      '  DATUM_DO,'
      '  DATUM'
      ')'
      'select KUPONKODA() as KUPON_ID,'
      '       :AKCIJA_ID,'
      '       :PRIJAVA_ID,'
      '       case when :SKUPINA_ID<>0 then :SKUPINA_ID end SKUPINA_ID,'
      '       :DATUM_OD,'
      '       :DATUM_DO,'
      '       :DATUM'
      'from dual')
    Left = 56
    Top = 416
    ParamData = <
      item
        Name = 'AKCIJA_ID'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_OD'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_DO'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end>
  end
  object sqlAkcija_kupini_old: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select CS.AKCIJA_ID,'
      '       PR.PRIJAVA_ID,'
      
        '       case when P.SKUPINA_ID<>0 then P.SKUPINA_ID end SKUPINA_I' +
        'D,'
      '       Trunc(P.DAT_PRI) DATUM_OD, Trunc(P.DAT_ODH) DATUM_DO,'
      '       PR.DAT_ZAC,'
      '       CN.KOLICINA KOL_NOC,'
      '       CS.KOLICINA, CS.PER_STAY,'
      '       A.naziv'
      'from PREMESTITEV PR'
      '     inner join (select STORITEV_ID, min(DAT_ZAC) DAT'
      '                 from PREMESTITEV'
      '                 where VRSTA_STORITVE = 3'
      '                   and PRIJAVA_ID = :P_ID'
      
        '                 group by STORITEV_ID) PR1 on PR1.STORITEV_ID = ' +
        'PR.STORITEV_ID'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '     inner join CENIK_SEST CN on CN.CENIK_AI = PR.CENIK_AI'
      '                             and CN.VRSTA_STORITVE = 1'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = PR.CENIK_AI'
      '                             and CS.VRSTA_STORITVE in (2,3,5)'
      '                             and coalesce(CS.AKCIJA_ID,0) <> 0'
      '     inner join AKCIJA A on A.AKCIJA_ID = CS.AKCIJA_ID'
      
        '                        and PR.DAT_ZAC between A.DATUM_OD and A.' +
        'DATUM_DO'
      'where PR.VRSTA_STORITVE = 3'
      '  --and PR.STATUS = :Status'
      '  and PR.PRIJAVA_ID = :P_ID'
      
        '  and case when CS.VRSTA_STORITVE=5 and CS.PER_STAY=1 and PR1.DA' +
        'T = PR.DAT_ZAC then CN.KOLICINA'
      
        '           when CS.VRSTA_STORITVE=5 and CS.PER_STAY=0 and Mod((P' +
        'R.DAT_ZAC-PR1.DAT), CN.KOLICINA)=0 then CN.KOLICINA'
      '           when CS.VRSTA_STORITVE in (2,3) then 1'
      '           else 0 end >= 1'
      'order by PR.PRIJAVA_ID, PR.DAT_ZAC')
    Left = 112
    Top = 372
    ParamData = <
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlPrenosREZ_osn_mssql: TFDQuery
    OnCalcFields = sqlPrenosREZ_osnCalcFields
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.AssignedValues = [uvUpdateMode]
    SQL.Strings = (
      
        'select S.TIP_OBROK as ImeGosta, RS.VRSTA_STORITVE, RS.STORITEV_I' +
        'D,'
      '       S.NAZIV as Storitev, RS.NAC_OBR_STORITEV,'
      
        '       case when :Kontrola=2 then RS.KOLICINA - coalesce(RS.KORI' +
        'STI,0) else 1 end as KOLICINA,'
      '       RS.KOLICINA as KOL_ORG,'
      '       RS.CENA as CENA_VLT, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE,RS.CENIK_AI as CEN_AI, RS.POGODBA_ID,'
      
        '       S.CAS_NORM as PREMESTITEV_ID, RS.OBRAT_ID, RS.AG_POPUST_O' +
        'DS,'
      '       cast(MIN(RS.DATUM) as datetime) DATUM,'
      
        '       cast(MAX(case when RS.OBLIKA_STORITVE=1 then DATEADD(day,' +
        '1,RS.DATUM) else RS.DATUM end) as datetime) DATUM_DO,'
      
        '       RS.OBROKI, RS.KUHINJA_ID, RS.KUHINJA_ID_K, RS.KUHINJA_ID_' +
        'V'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '       left outer join STORITEV S on S.VRSTA_STORITVE = RS.VRSTA' +
        '_STORITVE'
      
        '                                and S.STORITEV_ID = RS.STORITEV_' +
        'ID'
      
        'where ((RS.KOLICINA > coalesce(RS.KORISTI,0)) or (:Kontrola = 0)' +
        ') and'
      '      RS.VRSTA_STORITVE > 4 and'
      '      RS.REZERVACIJA_ID=:Rez and'
      '      RS.DOLOCILO_ID=:Dol and'
      '      RS.PLACNIK<>:Samoplacnik'
      'group by S.TIP_OBROK, RS.VRSTA_STORITVE, RS.STORITEV_ID,'
      '       S.NAZIV, RS.NAC_OBR_STORITEV,'
      '       RS.KOLICINA, RS.KORISTI,'
      '       RS.CENA, RS.VALUTA_ID,'
      '       RS.OBLIKA_STORITVE,RS.CENIK_AI, RS.POGODBA_ID,'
      '       S.CAS_NORM, RS.OBRAT_ID, RS.AG_POPUST_ODS,'
      
        '       RS.OBROKI, RS.KUHINJA_ID, RS.KUHINJA_ID_K, RS.KUHINJA_ID_' +
        'V'
      'order by RS.VRSTA_STORITVE,RS.STORITEV_ID')
    Left = 344
    Top = 200
    ParamData = <
      item
        Name = 'Kontrola'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'Samoplacnik'
        DataType = ftString
        ParamType = ptInput
        Value = 'D'
      end>
  end
end
