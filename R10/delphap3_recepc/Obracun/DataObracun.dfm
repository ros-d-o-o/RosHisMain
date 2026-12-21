object dmObracun: TdmObracun
  OnCreate = dmObracunCreate
  Height = 735
  Width = 905
  object dsRacuni_plac: TDataSource
    Left = 208
    Top = 298
  end
  object SqlPlacila: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek'
      'FROM RACUNI_PLACILA, PLACILO'
      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.OSEBA_ID = :Oseba AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3 AND'
      '      PLACILO.ZAVEZANEC < 9'
      'GROUP BY'
      '     RACUNI_PLACILA.TIP_PLACILO_ID,'
      '     PLACILO.TIP_PLACILO'
      '')
    Left = 24
    Top = 376
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Oseba'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end>
    object SqlPlacilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object SqlPlacilaTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object SqlPlacilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsSqlPlacila: TDataSource
    DataSet = SqlPlacila
    Left = 88
    Top = 376
  end
  object SqlRacuni: TFDQuery
    OnCalcFields = SqlRacuniCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT RACUNI.DOKUMENT_ID,RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RAC' +
        'UNI.ZNESEK_RACUNA,'
      
        '       RACUNI.PRIJAVA_ID, RACUNI.STATUS, RACUNI.GOST_ID,GOST.NAZ' +
        'IV,RACUNI.NAZIV_GOST'
      'FROM RACUNI, GOST'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.OSEBA_ID = :Oseba AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo'
      ''
      '')
    Left = 168
    Top = 378
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Oseba'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end>
    object SqlRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object SqlRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object SqlRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object SqlRacuniNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object SqlRacuniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object SqlRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object SqlRacuniOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Calculated = True
    end
    object SqlRacuniOpis_status: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_status'
      Calculated = True
    end
    object SqlRacuniStevilkaSobe: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StevilkaSobe'
      Calculated = True
    end
    object SqlRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object SqlRacuniNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object SqlRacuniImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object SqlRacuniDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
  end
  object dsSqlRacuni: TDataSource
    DataSet = SqlRacuni
    Left = 240
    Top = 376
  end
  object SqlPrijave: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA.PRIJAVA_ID, PRIJAVA.GOST_ID,'
      
        '       PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_' +
        'PK_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.PRIJAVLJEN,'
      
        '       PREMESTITEV.VRSTA_PROSTORA,PREMESTITEV.TIP_PROSTOR_ID,PRE' +
        'MESTITEV.PROSTOR_ID,PREMESTITEV.STORITEV_ID,'
      '       PRIJAVA.DATUM_PRIHODA'
      'from PRIJAVA,PREMESTITEV'
      'where PRIJAVA.OBRAT_ID = :Obrat and'
      '      ((PRIJAVA.DAT_ODH >= :Datum and'
      '        PRIJAVA.DAT_PRI <  :Datum) OR'
      '       (PRIJAVA.DAT_ODH < :Datum and'
      #9'PRIJAVA.DATUM_PRIHODA > :DatumP)) and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PREMESTITEV.VRSTA_STORITVE = 3'
      '')
    Left = 110
    Top = 104
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumP'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object SqlPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object SqlPrijaveGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object SqlPrijaveTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object SqlPrijaveTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object SqlPrijaveTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object SqlPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object SqlPrijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object SqlPrijaveTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object SqlPrijavePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object SqlPrijaveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object SqlPrijaveDATUM_PRIHODA: TDateTimeField
      FieldName = 'DATUM_PRIHODA'
    end
    object SqlPrijaveVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object SqlPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
  end
  object sqlInvr_sinhro: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 580
    Top = 336
  end
  object sqlAvansi: TFDQuery
    OnCalcFields = sqlAvansiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PLACILO.ZAVEZANEC,'
      
        '       PLACILO.TIP_PLACILO Vrsta_placila, RACUNI_PLACILA.STEVILK' +
        'A,'
      '       RACUNI_PLACILA.RACUN_ID,'
      '       RACUNI_PLACILA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,'
      
        '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.DEVIZNI_ZNESEK, RAC' +
        'UNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,'
      '       RACUNI_PLACILA.DATUM_PLAC, RACUNI_PLACILA.DATUM_UPDATE,'
      '       REZERV_DOLOCILA.DATUM_ZAC,'
      '       RACUNI_PLACILA.PARTNER_ID,'
      '       PARTNER.NAZIV as PARTNER'
      'FROM RACUNI_PLACILA'
      
        '     left outer join PARTNER on RACUNI_PLACILA.PARTNER_ID = PART' +
        'NER.PARTNER_ID'
      '     ,PLACILO,REZERVACIJA,REZERV_DOLOCILA,VALUTA'
      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND'
      '      RACUNI_PLACILA.REZERVACIJA_ID>0 AND'
      '      RACUNI_PLACILA.RACUN_ID=0 AND'
      
        '      RACUNI_PLACILA.REZERVACIJA_ID=REZERVACIJA.REZERVACIJA_ID A' +
        'ND'
      
        '      REZERVACIJA.REZERVACIJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID ' +
        'AND'
      '      REZERV_DOLOCILA.DOLOCILO_ID ='
      #9'  (SELECT MIN(REZERV_DOLOCILA.DOLOCILO_ID) FROM REZERV_DOLOCILA'
      
        #9'   WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RACUNI_PLACILA.REZERV' +
        'ACIJA_ID AND'
      '                 REZERV_DOLOCILA.DATUM_KON >= SYSDATE AND'
      '                 REZERV_DOLOCILA.DATUM_ZAC <= SYSDATE) AND'
      '      REZERV_DOLOCILA.OBRAT_ID =1001011'
      'ORDER BY PLACILO.ZAVEZANEC, REZERVACIJA.NAZIV_OSEBA'
      '')
    Left = 338
    Top = 360
    object sqlAvansiTip: TStringField
      FieldKind = fkCalculated
      FieldName = 'Tip'
      Calculated = True
    end
    object sqlAvansiZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'
      Visible = False
    end
    object sqlAvansiVRSTA_PLACILA: TStringField
      DisplayLabel = 'Vrsta pla'#269'ila'
      FieldName = 'VRSTA_PLACILA'
      Origin = 'VRSTA_PLACILA'
      Required = True
    end
    object sqlAvansiSTEVILKA: TStringField
      DisplayLabel = #352'tevilka'
      FieldName = 'STEVILKA'
      Origin = 'STEVILKA'
      Size = 30
    end
    object sqlAvansiRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
    end
    object sqlAvansiREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlAvansiNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlAvansiZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvansiDEVIZNI_ZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'DEVIZNI_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvansiOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlAvansiZnesekSIT: TFloatField
      DisplayLabel = 'Znesek'
      FieldKind = fkCalculated
      FieldName = 'ZnesekSIT'
      Visible = False
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlAvansiDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlAvansiDATUM_PLAC: TDateTimeField
      DisplayLabel = 'Datum ra'#269'una'
      FieldName = 'DATUM_PLAC'
    end
    object sqlAvansiDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum avansa'
      FieldName = 'DATUM_UPDATE'
    end
    object sqlAvansiZNESEK_V_SIT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZNESEK_V_SIT'
      Visible = False
      Calculated = True
    end
    object sqlAvansiVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlAvansiPARTNER_ID: TFloatField
      DisplayLabel = 'ID Partner'
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlAvansiPARTNER: TStringField
      DisplayLabel = 'Naziv partnerja'
      FieldName = 'PARTNER'
      Origin = 'PARTNER'
      Size = 80
    end
  end
  object dsSqiAvansi: TDataSource
    DataSet = sqlAvansi
    Left = 404
    Top = 360
  end
  object SqlIztrzek_rec: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.OSEBA_ID, OSEBJE.NAZIV,'
      '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek'
      'FROM RACUNI_PLACILA, OSEBJE, PLACILO'
      'WHERE RACUNI_PLACILA.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3 AND'
      '      PLACILO.ZAVEZANEC < 9'
      'GROUP BY'
      '     RACUNI_PLACILA.OSEBA_ID,'
      '     OSEBJE.NAZIV,'
      '     RACUNI_PLACILA.TIP_PLACILO_ID,'
      '     PLACILO.TIP_PLACILO'
      'ORDER BY'
      '     OSEBJE.NAZIV,'
      '     RACUNI_PLACILA.TIP_PLACILO_ID')
    Left = 24
    Top = 424
    ParamData = <
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end>
    object SqlIztrzek_recOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object SqlIztrzek_recNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object SqlIztrzek_recTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object SqlIztrzek_recTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object SqlIztrzek_recZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsSqlIztrzek_rec: TDataSource
    DataSet = SqlIztrzek_rec
    Left = 104
    Top = 424
  end
  object SqlIztrzek: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT 0.0 as TIP, decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZ' +
        'ANEC) ZAVEZANEC,'
      '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek, '#39'SIT  '#39' as OZNAKA'
      'FROM RACUNI_PLACILA, PLACILO'
      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3 AND'
      '      PLACILO.ZAVEZANEC < 9'
      'GROUP BY decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC),'
      '         RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO'
      'ORDER BY decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC),'
      '         RACUNI_PLACILA.TIP_PLACILO_ID'
      '')
    Left = 184
    Top = 424
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end>
    object SqlIztrzekZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'
    end
    object SqlIztrzekTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object SqlIztrzekTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object SqlIztrzekZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object SqlIztrzekOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object SqlIztrzekTIP: TFloatField
      FieldName = 'TIP'
    end
  end
  object dsSqlIztrzek: TDataSource
    DataSet = SqlIztrzek
    Left = 264
    Top = 424
  end
  object sqlPrijave_gib: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 198
    Top = 100
  end
  object sqlRacuni_plac: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 292
    Top = 298
  end
  object sqlAnalitRacuni: TFDQuery
    OnCalcFields = sqlAnalitRacuniCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID,RACUNI.RACUN_ZAP,RACUNI.ZNESEK_RACUNA,RAC' +
        'UNI.DOLG_RACUNA,'
      '       RACUNI.DATUM_RACUNA,RACUNI.DATUM_OD,RACUNI.DATUM_DO,'
      
        '       RACUNI.PRIJAVA_ID,RACUNI.STATUS,RACUNI.HOTEL_PROST, RACUN' +
        'I.GOST_ID, '
      
        '       decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'ImeGosta,'
      '       RACUNI.PROSTOR_ID as StevilkaSobe,'
      '       PRIJAVA.REZERVACIJA_ID,PRIJAVA.SKUPINA_ID, PARTNER.NAZIV,'
      '       PRIJAVA.DAT_PRI,PRIJAVA.DAT_ODH,'
      '       RACUNI.VR_PROC_POPUST_1,RACUNI.VR_PROC_POPUST_2,'
      '       RACUNI.VR_PROC_POPUST_3,RACUNI.VR_PROC_POPUST_4,'
      '       RACUNI.ZNESEK_POPUST_1,RACUNI.ZNESEK_POPUST_2,'
      '       RACUNI.ZNESEK_POPUST_3,RACUNI.ZNESEK_POPUST_4,'
      '       OSEBJE.NAZIV as RECEPTOR'
      'FROM RACUNI, GOST, OSEBJE, PRIJAVA, PARTNER'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) AND'
      '      RACUNI.OBRAT_ID = PRIJAVA.OBRAT_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.RACUN_ID >= :OdRac AND'
      '      RACUNI.RACUN_ID <= :DoRac'
      'ORDER BY RACUNI.RACUN_ID,RACUNI.DATUM_RACUNA')
    Left = 340
    Top = 416
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdRac'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoRac'
        DataType = ftInteger
        Value = 10
      end>
    object sqlAnalitRacuniRACUN_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RACUN_ID'
    end
    object sqlAnalitRacuniRACUN_ZAP: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RACUN_ZAP'
    end
    object sqlAnalitRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAnalitRacuniDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlAnalitRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlAnalitRacuniDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlAnalitRacuniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlAnalitRacuniPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PRIJAVA_ID'
    end
    object sqlAnalitRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlAnalitRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlAnalitRacuniNAZIV: TStringField
      DisplayWidth = 80
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlAnalitRacuniREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlAnalitRacuniSKUPINA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SKUPINA_ID'
    end
    object sqlAnalitRacuniVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlAnalitRacuniVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlAnalitRacuniVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlAnalitRacuniVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlAnalitRacuniZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlAnalitRacuniZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlAnalitRacuniZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlAnalitRacuniZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlAnalitRacuniOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Size = 15
      Calculated = True
    end
    object sqlAnalitRacuniOpis_status: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_status'
      Size = 15
      Calculated = True
    end
    object sqlAnalitRacuniOpis_vrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Size = 15
      Calculated = True
    end
    object sqlAnalitRacuniDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlAnalitRacuniDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlAnalitRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlAnalitRacuniRECEPTOR: TStringField
      FieldName = 'RECEPTOR'
      Size = 50
    end
    object sqlAnalitRacuniSTEVILKASOBE: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STEVILKASOBE'
    end
    object sqlAnalitRacuniIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
  end
  object dsAnalitRacuni: TDataSource
    DataSet = sqlAnalitRacuni
    Left = 408
    Top = 416
  end
  object sqlRacuni_mir: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUNI.HOTEL_PROST,RACUNI.PRIJAVA_ID,'
      '       RACUNI.ZNESEK_RACUNA +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_1,0) + nvl(RACUNI.ZNESEK_POPUST_1,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_2,0) + nvl(RACUNI.ZNESEK_POPUST_2,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_3,0) + nvl(RACUNI.ZNESEK_POPUST_3,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_4,0) + nvl(RACUNI.ZNESEK_POPUST_4,' +
        '0) as ZNESEK_RACUNA,'
      '       RACUNI.ZNESEK_RACUNA - RACUNI.DOLG_RACUNA as PLACANO,'
      '       RACUNI.DOLG_RACUNA +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_1,0) + nvl(RACUNI.ZNESEK_POPUST_1,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_2,0) + nvl(RACUNI.ZNESEK_POPUST_2,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_3,0) + nvl(RACUNI.ZNESEK_POPUST_3,' +
        '0) +'
      
        #9'   nvl(RACUNI.VR_PROC_POPUST_4,0) + nvl(RACUNI.ZNESEK_POPUST_4,' +
        '0) as DOLG_RACUNA'
      'from RACUNI'
      'where RACUNI.STATUS=4'
      '  and RACUNI.OBRAT_ID=:Obr'
      '')
    Left = 496
    Top = 380
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 2101011
      end>
    object sqlRacuni_mirPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuni_mirHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuni_mirZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacuni_mirPLACANO: TFloatField
      FieldName = 'PLACANO'
    end
    object sqlRacuni_mirDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
  end
  object sqlRacuniVMir: TFDQuery
    OnCalcFields = sqlRacuniVMirCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUNI.RACUN_ID, RACUNI.HOTEL_PROST, GOST.NAZIV,'
      '       trunc(RACUNI.DATUM_RACUNA) as DATUM,'
      '       RACUNI.ZNESEK_RACUNA, RACUNI.DOLG_RACUNA,'
      
        '       nvl(RACUNI.VR_PROC_POPUST_1,0) + nvl(RACUNI.VR_PROC_POPUS' +
        'T_2,0) +'
      
        '       nvl(RACUNI.VR_PROC_POPUST_3,0) + nvl(RACUNI.VR_PROC_POPUS' +
        'T_4,0) +'
      
        '       nvl(RACUNI.ZNESEK_POPUST_1,0)  + nvl(RACUNI.ZNESEK_POPUST' +
        '_2,0)  +'
      
        '       nvl(RACUNI.ZNESEK_POPUST_3,0)  + nvl(RACUNI.ZNESEK_POPUST' +
        '_4,0) as POPUST_RACUNA,'
      '       RACUNI.OPOMBA'
      'from RACUNI,GOST'
      'where RACUNI.OBRAT_ID = :Obr and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      RACUNI.STATUS = 4'
      'order by RACUNI.RACUN_ID'
      '')
    Left = 496
    Top = 428
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 2101011
      end>
    object sqlRacuniVMirRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniVMirHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuniVMirNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlRacuniVMirZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniVMirDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniVMirDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlRacuniVMirPOPUST_RACUNA: TFloatField
      FieldName = 'POPUST_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniVMirBruto_znesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Bruto_znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuniVMirOpis_vrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Calculated = True
    end
    object sqlRacuniVMirOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
  end
  object sqlStat_tg: TFDQuery
    OnCalcFields = sqlStat_tgCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT STR_MESTO.NAZIV as StrMesto, SINT_GOSTI.KATEGORIJA_ID, KA' +
        'TEGORIJA.NAZIV,'
      
        '       SINT_GOSTI.TIP_GOST_ID as TIP_GOST_ID,TIP_GOST.NAZIV as T' +
        'ipGosta,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,' +
        '0)) as Prijave_D,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as Nocitve_D'
      'FROM SINT_GOSTI, TIP_GOST, STR_MESTO, KATEGORIJA'
      'WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '      SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      
        'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,KATEGORIJA.NAZ' +
        'IV,SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV'
      
        'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.KATEGORIJA_ID,SINT_GOSTI.TIP' +
        '_GOST_ID')
    Left = 472
    Top = 116
    ParamData = <
      item
        Name = 'OdObrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36586d
      end>
    object sqlStat_tgSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 26
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlStat_tgNAZIV: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 21
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStat_tgTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 21
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlStat_tgPRIJAVE_D: TFloatField
      DisplayLabel = 'Prij. - dom.'
      DisplayWidth = 9
      FieldName = 'PRIJAVE_D'
    end
    object sqlStat_tgNOCITVE_D: TFloatField
      DisplayLabel = 'No'#269'. - dom.'
      DisplayWidth = 9
      FieldName = 'NOCITVE_D'
    end
    object sqlStat_tgPovpDni_D: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'PovpDni_D'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgPrijave_T: TFloatField
      DisplayLabel = 'Prj. - tuji'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Prijave_T'
      Calculated = True
    end
    object sqlStat_tgNocitve_T: TFloatField
      DisplayLabel = 'No'#269'. - tuji'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Nocitve_T'
      Calculated = True
    end
    object sqlStat_tgPovpDni_T: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'PovpDni_T'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgPRIJAVE: TFloatField
      DisplayLabel = 'Prijave'
      DisplayWidth = 9
      FieldName = 'PRIJAVE'
    end
    object sqlStat_tgNOCITVE: TFloatField
      DisplayLabel = 'No'#269'itve'
      DisplayWidth = 9
      FieldName = 'NOCITVE'
    end
    object sqlStat_tgPovpDni: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'PovpDni'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgProcent: TFloatField
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlStat_tgKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
  end
  object dsStat_tg: TwwDataSource
    DataSet = sqlStat_tg
    Left = 550
    Top = 116
  end
  object sqlNoci_tukaj: TFDQuery
    OnCalcFields = sqlNoci_tukajCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID, StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      '       PRIJAVA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as Naziv,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'D'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'D,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'T'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'T,'
      '       0 as Noc_R'
      'from PRIJAVA,GOST,TIP_GOST,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,PRIJAVA.TIP_GOST_ID,TI' +
        'P_GOST.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as ' +
        'Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum((least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      '           REZERV_DOLOCILA.KOLIKO_OSEB) as Noc_R'
      'from REZERV_DOLOCILA,TIP_GOST,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.TIP_GOST_ID,TIP_GOST.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 38
    Top = 492
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlNoci_tukajSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 30
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlNoci_tukajNAZIV: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlNoci_tukajNOC_D: TFloatField
      DisplayLabel = 'No'#269'. doma'#269'i'
      DisplayWidth = 10
      FieldName = 'NOC_D'
    end
    object sqlNoci_tukajNOC_T: TFloatField
      DisplayLabel = 'No'#269'. tuji'
      DisplayWidth = 10
      FieldName = 'NOC_T'
    end
    object sqlNoci_tukajNoc_prij: TIntegerField
      DisplayLabel = 'No'#269'. prijave'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Noc_prij'
      Calculated = True
    end
    object sqlNoci_tukajNOC_R: TFloatField
      DisplayLabel = 'No'#269'. rezerv.'
      DisplayWidth = 10
      FieldName = 'NOC_R'
    end
    object sqlNoci_tukajNoc_skup: TIntegerField
      DisplayLabel = 'Skupaj'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Noc_skup'
      Calculated = True
    end
    object sqlNoci_tukajTIPGOST: TFloatField
      FieldName = 'TIPGOST'
      Visible = False
    end
    object sqlNoci_tukajOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsNoci_tukaj: TwwDataSource
    DataSet = sqlNoci_tukaj
    Left = 114
    Top = 492
  end
  object sqlPrij_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA.PRIJAVA_ID, PRIJAVA.GOST_ID,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       PRIJAVA.ALI_ZASEDA_LEZ,PRIJAVA.FIKSNA_CENA,'
      '       PRIJAVA.POGODBA_ID'
      'from PRIJAVA'
      'where PRIJAVA.OBRAT_ID = :Obrat and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39)
    Left = 102
    Top = 34
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPrij_prijPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrij_prijGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlPrij_prijDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrij_prijDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlPrij_prijALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object sqlPrij_prijFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      Size = 1
    end
    object sqlPrij_prijPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
  end
  object sqlNoc_tukajTG: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      '       PRIJAVA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as Naziv,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'D'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'D,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'T'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'T,'
      '       0 as Noc_R'
      'from PRIJAVA,GOST,TIP_GOST,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,PRIJAVA.TIP_GOST_ID,TI' +
        'P_GOST.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as ' +
        'Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum((least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB)) as Noc_R'
      'from REZERV_DOLOCILA,TIP_GOST,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.TIP_GOST_ID,TIP_GOST.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 230
    Top = 492
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlNoc_tukajTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       PRIJAVA.TIP_PROGRAM_ID as TipGost,TIP_PROGRAM.NAZIV as Na' +
        'ziv,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'D'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'D,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'T'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'T,'
      '       0 as Noc_R'
      'from PRIJAVA,GOST,TIP_PROGRAM,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,PRIJAVA.TIP_PROGRAM_ID' +
        ',TIP_PROGRAM.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID as TipGost,TIP_PROGRAM.NAZ' +
        'IV as Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum((least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB)) as Noc_R'
      'from REZERV_DOLOCILA,TIP_PROGRAM,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 322
    Top = 492
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlPaket_ds: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 344
    Top = 158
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
    Left = 282
    Top = 100
    ParamData = <
      item
        Name = 'Valuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obr'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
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
  object sqlStatTG_TP: TFDQuery
    OnCalcFields = sqlStatTG_TPCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT STR_MESTO.NAZIV as StrMesto,'
      
        '       RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(' +
        'SINT_GOSTI.DATUM,'#39'MON'#39'),1,6),6) as Mesec,'
      
        '       TIP_GOST.NAZIV as TipGosta, TIP_PROGRAM.NAZIV as TipProgr' +
        'ama,'
      
        '       TIP_PRODKANAL.NAZIV as ProdKanal, DRZAVA.OZNAKA as Drzava' +
        ','
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve,'
      '       SUM(SINT_GOSTI.PROMET_H) as Promet_H,'
      '       SUM(SINT_GOSTI.PROMET_D) as Promet_D,'
      '       SUM(SINT_GOSTI.PROMET_Z) as Promet_Z,'
      '       SUM(SINT_GOSTI.PROMET_T) as Promet_T,'
      
        '       SUM(SINT_GOSTI.PROMET_H+SINT_GOSTI.PROMET_D+SINT_GOSTI.PR' +
        'OMET_Z+SINT_GOSTI.PROMET_T ) as Promet'
      
        'FROM SINT_GOSTI, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL' +
        ', DRZAVA'
      'WHERE SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+)  AND'
      '      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SINT_GOSTI.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+)  AND'
      '      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '      SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum'
      'GROUP BY STR_MESTO.NAZIV,'
      
        '         RPAD(SUBSTR(TO_CHAR(SINT_GOSTI.DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHA' +
        'R(SINT_GOSTI.DATUM,'#39'MON'#39'),1,6),6),'
      '         SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV,'
      #9' SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         SINT_GOSTI.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      #9' SINT_GOSTI.DRZAVA_ID,DRZAVA.OZNAKA'
      
        'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID,SINT_GOSTI.PROGR' +
        'AM_ID,SINT_GOSTI.TIP_PK_ID,SINT_GOSTI.DRZAVA_ID'
      '')
    Left = 464
    Top = 280
    ParamData = <
      item
        Name = 'OdObrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 37681d
      end>
    object sqlStatTG_TPSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlStatTG_TPMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 10
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlStatTG_TPTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlStatTG_TPTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object sqlStatTG_TPPRODKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 30
      FieldName = 'PRODKANAL'
      Size = 30
    end
    object sqlStatTG_TPDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 30
    end
    object sqlStatTG_TPPRIJAVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijave'
      DisplayWidth = 8
      FieldName = 'PRIJAVE'
    end
    object sqlStatTG_TPNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itve'
      DisplayWidth = 8
      FieldName = 'NOCITVE'
    end
    object sqlStatTG_TPProcent: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStatTG_TPPROMET_H: TFloatField
      DisplayLabel = 'Promet hotel.'
      DisplayWidth = 14
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStatTG_TPPROMET_D: TFloatField
      DisplayLabel = 'Promet dodat.'
      DisplayWidth = 14
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStatTG_TPPROMET_Z: TFloatField
      DisplayLabel = 'Promet zdrav.'
      DisplayWidth = 14
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStatTG_TPPROMET_T: TFloatField
      DisplayLabel = 'Dajatve'
      DisplayWidth = 14
      FieldName = 'PROMET_T'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStatTG_TPPROMET: TFloatField
      DisplayLabel = 'Skupni promet'
      DisplayWidth = 14
      FieldName = 'PROMET'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsStatTG_TP: TwwDataSource
    DataSet = sqlStatTG_TP
    Left = 464
    Top = 324
  end
  object sql_AnalPlacStor: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select RACUNI.OBRAT_ID, PREMESTITEV.PROSTOR_ID, 0.0 as TIP_PROST' +
        'OR_ID,'
      
        '       decode(TIP_PROSTOR.KATEGORIJA_ID,null,0,TIP_PROSTOR.KATEG' +
        'ORIJA_ID) as KATEGORIJA,'
      
        '       GOST.DRZAVA_ID, PRIJAVA.TIP_GOST_ID,PRIJAVA.TIP_PROGRAM_I' +
        'D, PRIJAVA.TIP_PK_ID,RACUNI.SKUPINA_ID, RACUNI.PARTNER_ID,'
      
        '       decode(RACUN_STORITVE.TIP_PLACILO_ID,0,decode(nvl(RACUNI.' +
        'DAVCNAST,0),0,0,1),1) as DNZ_DZ,'
      
        '       RACUN_STORITVE.TIP_PLACILO_ID, RACUN_STORITVE.RACUN_ID, R' +
        'ACUN_STORITVE.RACUN_ZAP, RACUN_STORITVE.PRIJAVA_ID, 0.0 as POPUS' +
        'T_ODS,'
      
        '       RACUNI.NOSILEC_ID, RACUNI.DATUM_RACUNA, RACUN_STORITVE.DA' +
        'TUM, RACUN_STORITVE.STR_MESTO_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.STORITEV_ID' +
        ', RACUN_STORITVE.CENIK_AI,'
      
        '       RACUN_STORITVE.TARIFA_ID, RACUN_STORITVE.DAVEK_PROC, RACU' +
        'N_STORITVE.OBLIKA_STORITVE, 1.0 as Faktor, RACUN_STORITVE.KOLICI' +
        'NA,'
      
        '       RACUN_STORITVE.CENA_SIT, RACUN_STORITVE.CENA_VLT, RACUN_S' +
        'TORITVE.CENA_ORG, RACUN_STORITVE.VALUTA_ID,'
      
        '       RACUN_STORITVE.BON_ID, RACUN_STORITVE.KUHINJA_ID, RACUN_S' +
        'TORITVE.KUHINJA_ID_K, RACUN_STORITVE.KUHINJA_ID_V, RACUN_STORITV' +
        'E.VEZA_ID,'
      '       RACUN_STORITVE.IZPIS_DANE, RACUN_STORITVE.HK_RACUN_ID,'
      
        '       (RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Znes' +
        'ek,'
      '       (RACUN_STORITVE.VREDNOST_POPUSTA) as Popust,'
      '       0.0 as VALUTA_PLAC, 0.0 as TECAJ, 0.0 as ST_SOB,'
      
        '       0.0 as VRSTA_REKLAME, 0.0 as STR_MESTO, 0.0 as LIKVIDATOR' +
        ', 0.0 as STAT_NALOG, 0.0 as POPUST_INT'
      'from RACUNI,RACUN_STORITVE,GOST,PRIJAVA,PREMESTITEV,TIP_PROSTOR'
      'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.GOST_ID=GOST.GOST_ID(+) and'
      '      RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID(+) and'
      '      RACUNI.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+) and'
      '      PREMESTITEV.VRSTA_STORITVE(+)=3 and'
      '      PREMESTITEV.STATUS(+)='#39'A'#39' and'
      
        '      PREMESTITEV.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) a' +
        'nd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) a' +
        'nd'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDat and'
      '      RACUNI.DATUM_RACUNA <= :DoDat and'
      '      RACUNI.STATUS between 1 and 2'
      
        'order by PREMESTITEV.PROSTOR_ID,KATEGORIJA,RACUN_STORITVE.TIP_PL' +
        'ACILO_ID,'
      
        '         RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC')
    Left = 680
    Top = 442
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1102011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36251d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36506d
      end>
    object sql_AnalPlacStorKATEGORIJA: TFloatField
      FieldName = 'KATEGORIJA'
    end
    object sql_AnalPlacStorDNZ_DZ: TFloatField
      FieldName = 'DNZ_DZ'
    end
    object sql_AnalPlacStorTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sql_AnalPlacStorRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sql_AnalPlacStorRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sql_AnalPlacStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sql_AnalPlacStorSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sql_AnalPlacStorCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sql_AnalPlacStorDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sql_AnalPlacStorKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sql_AnalPlacStorCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sql_AnalPlacStorCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sql_AnalPlacStorVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sql_AnalPlacStorZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sql_AnalPlacStorPOPUST: TFloatField
      FieldName = 'POPUST'
    end
    object sql_AnalPlacStorDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
      Origin = 'DATUM_RACUNA'
    end
    object sql_AnalPlacStorDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sql_AnalPlacStorOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sql_AnalPlacStorPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sql_AnalPlacStorDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sql_AnalPlacStorTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object sql_AnalPlacStorTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object sql_AnalPlacStorTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object sql_AnalPlacStorSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object sql_AnalPlacStorPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sql_AnalPlacStorNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object sql_AnalPlacStorSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object sql_AnalPlacStorVALUTA_PLAC: TFloatField
      FieldName = 'VALUTA_PLAC'
    end
    object sql_AnalPlacStorTECAJ: TFloatField
      FieldName = 'TECAJ'
    end
    object sql_AnalPlacStorTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sql_AnalPlacStorBON_ID: TStringField
      FieldName = 'BON_ID'
      Size = 24
    end
    object sql_AnalPlacStorST_SOB: TFloatField
      FieldName = 'ST_SOB'
    end
    object sql_AnalPlacStorCENA_ORG: TFloatField
      FieldName = 'CENA_ORG'
    end
    object sql_AnalPlacStorVEZA_ID: TFloatField
      FieldName = 'VEZA_ID'
    end
    object sql_AnalPlacStorOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sql_AnalPlacStorVRSTA_REKLAME: TFloatField
      FieldName = 'VRSTA_REKLAME'
    end
    object sql_AnalPlacStorSTR_MESTO: TFloatField
      FieldName = 'STR_MESTO'
    end
    object sql_AnalPlacStorLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'
    end
    object sql_AnalPlacStorSTAT_NALOG: TFloatField
      FieldName = 'STAT_NALOG'
    end
    object sql_AnalPlacStorPOPUST_INT: TFloatField
      FieldName = 'POPUST_INT'
    end
    object sql_AnalPlacStorIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
    end
    object sql_AnalPlacStorKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sql_AnalPlacStorKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sql_AnalPlacStorKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
    object sql_AnalPlacStorPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
    end
    object sql_AnalPlacStorFAKTOR: TFloatField
      FieldName = 'FAKTOR'
      Origin = 'FAKTOR'
    end
    object sql_AnalPlacStorPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Origin = 'POPUST_ODS'
    end
    object sql_AnalPlacStorHK_RACUN_ID: TFloatField
      FieldName = 'HK_RACUN_ID'
      Origin = 'HK_RACUN_ID'
    end
    object sql_AnalPlacStorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
    end
  end
  object sqlNocT_TG_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      '       PRIJAVA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as Naziv,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'D'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOA' +
        'T),0,1)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_D,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'T'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      #9#9#9' END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_T,'
      '       0 as Noc_R'
      
        'from   PRIJAVA  LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOS' +
        'T_ID LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=TIP_GOST.TI' +
        'P_GOST_ID ,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID   and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,PRIJAVA.TIP_GOST_ID,TI' +
        'P_GOST.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.TIP_GOST_ID as TipGost,TIP_GOST.NAZIV as ' +
        'Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum(DATEDIFF(DAY, CASE'
      
        '                         WHEN :OdDatum > REZERV_DOLOCILA.DATUM_Z' +
        'AC'
      '                         THEN :OdDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_ZAC'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < REZERV_DOLOCILA.DATUM_K' +
        'ON'
      '                         THEN :DoDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_KON'
      '                         END) *'
      
        '           CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB)'
      '           WHEN -1'
      '           THEN 0'
      
        '           ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORI' +
        'STI_OSEB'
      '           END ) as Noc_R'
      
        'from   REZERV_DOLOCILA  LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOC' +
        'ILA.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID ,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID  and'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.TIP_GOST_ID,TIP_GOST.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 234
    Top = 540
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlNocT_TP_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       PRIJAVA.TIP_PROGRAM_ID as TipGost,TIP_PROGRAM.NAZIV as Na' +
        'ziv,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'D'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOA' +
        'T),0,1)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_D,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'T'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      #9#9#9' END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_T,'
      '       0 as Noc_R'
      
        'from   PRIJAVA  LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOS' +
        'T_ID LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGRAM_ID=TIP_P' +
        'ROGRAM.TIP_PROGRAM_ID ,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID   and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,PRIJAVA.TIP_PROGRAM_ID' +
        ',TIP_PROGRAM.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID as TipGost,TIP_PROGRAM.NAZ' +
        'IV as Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum(DATEDIFF(DAY, CASE'
      
        '                         WHEN :OdDatum > REZERV_DOLOCILA.DATUM_Z' +
        'AC'
      '                         THEN :OdDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_ZAC'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < REZERV_DOLOCILA.DATUM_K' +
        'ON'
      '                         THEN :DoDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_KON'
      '                         END) *'
      
        '           CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB)'
      '           WHEN -1'
      '           THEN 0'
      
        '           ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORI' +
        'STI_OSEB'
      '           END) as Noc_R'
      
        'from   REZERV_DOLOCILA  LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DO' +
        'LOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID ,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID  and'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 324
    Top = 540
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlPrijava_odjava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PRIJAVA_ODJAVA'
      'where PRIJAVA_ID=:Prij')
    Left = 34
    Top = 106
    ParamData = <
      item
        Name = 'Prij'
        DataType = ftInteger
      end>
    object sqlPrijava_odjavaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijava_odjavaPRIJAVA_ID_ODJ: TFloatField
      FieldName = 'PRIJAVA_ID_ODJ'
    end
    object sqlPrijava_odjavaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
  end
  object sqlRacuni_prij: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from RACUN_PRIJAVE'
      'where RACUN_ID=:Rac')
    Left = 214
    Top = 240
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
      end>
    object sqlRacuni_prijRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuni_prijPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuni_prijPRISTOP_ZAP: TFloatField
      FieldName = 'PRISTOP_ZAP'
    end
    object sqlRacuni_prijSTATUS: TFloatField
      FieldName = 'STATUS'
    end
  end
  object sqlRacuniGosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, STATUS, PRIJAVA_ID,OBRAT_ID,'
      
        '       POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPU' +
        'ST_1,'
      
        '       POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPU' +
        'ST_2,'
      
        '       POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPU' +
        'ST_3,'
      
        '       POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPU' +
        'ST_4,'
      '       DATUM_RACUNA, DOLG_RACUNA, ZNESEK_RACUNA'
      'from RACUNI'
      'where PRIJAVA_ID=:Prijava')
    Left = 124
    Top = 242
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlRacuniGostaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniGostaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuniGostaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacuniGostaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuniGostaPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object sqlRacuniGostaPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object sqlRacuniGostaVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacuniGostaZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacuniGostaPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object sqlRacuniGostaPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object sqlRacuniGostaVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacuniGostaZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacuniGostaPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object sqlRacuniGostaPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object sqlRacuniGostaVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacuniGostaZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacuniGostaPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object sqlRacuniGostaPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object sqlRacuniGostaVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacuniGostaZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacuniGostaDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacuniGostaDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacuniGostaZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacuniGostaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object sqlRacuniDan: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, STATUS, PRIJAVA_ID,'
      
        '       POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POPU' +
        'ST_1,'
      
        '       POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POPU' +
        'ST_2,'
      
        '       POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POPU' +
        'ST_3,'
      
        '       POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POPU' +
        'ST_4,'
      '       DATUM_RACUNA, DOLG_RACUNA, ZNESEK_RACUNA'
      'from RACUNI'
      'where OBRAT_ID=:Obr'
      '  and DATUM_RACUNA>=:DatOd'
      '  and DATUM_RACUNA<=:DatDo')
    Left = 24
    Top = 256
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
      end>
    object sqlRacuniDanRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniDanRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuniDanSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacuniDanPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuniDanPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object sqlRacuniDanPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
    end
    object sqlRacuniDanVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacuniDanZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacuniDanPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object sqlRacuniDanPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
    end
    object sqlRacuniDanVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacuniDanZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacuniDanPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object sqlRacuniDanPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
    end
    object sqlRacuniDanVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacuniDanZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacuniDanPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object sqlRacuniDanPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
    end
    object sqlRacuniDanVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacuniDanZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacuniDanDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacuniDanDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacuniDanZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
  end
  object tblTip_placil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PLACILO order by TIP_PLACILO_ID ')
    Left = 470
    Top = 34
    object tblTip_placilTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblTip_placilTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object tblTip_placilKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Size = 15
    end
    object tblTip_placilMETODA: TFloatField
      FieldName = 'METODA'
    end
    object tblTip_placilTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
    object tblTip_placilZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'
    end
  end
  object dsTip_placil: TDataSource
    DataSet = tblTip_placil
    Left = 384
    Top = 256
  end
  object sqlP_gib_pom: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 276
    Top = 32
  end
  object sqlNoc_tukajD: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       GOST.DRZAVA_ID as TipGost,substr(DRZAVA.NAZIV,1,30) as Na' +
        'ziv,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'D'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'D,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'T'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'T,'
      '       0 as Noc_R'
      'from PRIJAVA,GOST,DRZAVA,STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,GOST.DRZAVA_ID,DRZAVA.' +
        'NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.DRZAVA_ID as TipGost,substr(DRZAVA.NAZIV,' +
        '1,30) as Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum((least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB)) as Noc_R'
      'from REZERV_DOLOCILA,DRZAVA,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.DRZAVA_ID,DRZAVA.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 410
    Top = 492
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlNocT_D_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,StrMesto,TipGost,Naziv,'
      
        '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T, sum(Noc_R) as N' +
        'oc_R'
      'from'
      '('
      'select PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       GOST.DRZAVA_ID as TipGost,SUBSTRING(DRZAVA.NAZIV,1,30) as' +
        ' Naziv,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'D'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE ROUND(CAST(PRIJAVA.DAT_ODH AS FLOA' +
        'T),0,1)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_D,'
      '       sum(CASE GOST.TIP_GOST'
      '           WHEN '#39'T'#39' THEN DATEDIFF(DAY,'
      '                         CASE'
      
        '                         WHEN :OdDatum > CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_PRI AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:OdDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS' +
        ' FLOAT),0,1)AS DATETIME)'
      #9#9#9' END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < CAST(ROUND(CAST(PRIJAVA' +
        '.DAT_ODH AS FLOAT),0,1)AS DATETIME)'
      '                         THEN CAST(:DoDatum AS DATETIME)'
      
        '                         ELSE CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS' +
        ' FLOAT),0,1)AS DATETIME)'
      '                         END)'
      '                    ELSE 0.0'
      '           END) as Noc_T,'
      '       0 as Noc_R'
      
        'from   PRIJAVA  LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOS' +
        'T_ID LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID ,' +
        'STR_MESTO'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID   and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      
        'group by PRIJAVA.OBRAT_ID,STR_MESTO.NAZIV,GOST.DRZAVA_ID,DRZAVA.' +
        'NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV as StrMesto,'
      
        '       REZERV_DOLOCILA.DRZAVA_ID as TipGost,SUBSTRING(DRZAVA.NAZ' +
        'IV,1,30) as Naziv,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum(DATEDIFF(DAY, CASE'
      
        '                         WHEN :OdDatum > REZERV_DOLOCILA.DATUM_Z' +
        'AC'
      '                         THEN :OdDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_ZAC'
      '                         END'
      '                         ,'
      '                         CASE'
      
        '                         WHEN :DoDatum < REZERV_DOLOCILA.DATUM_K' +
        'ON'
      '                         THEN :DoDatum'
      '                         ELSE REZERV_DOLOCILA.DATUM_KON'
      '                         END) *'
      
        '           CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB)'
      '           WHEN -1'
      '           THEN 0'
      
        '           ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORI' +
        'STI_OSEB'
      '           END ) as Noc_R'
      
        'from   REZERV_DOLOCILA  LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCIL' +
        'A.DRZAVA_ID=DRZAVA.DRZAVA_ID ,STR_MESTO'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID  and'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,STR_MESTO.NAZIV,REZERV_DOLOCIL' +
        'A.DRZAVA_ID,DRZAVA.NAZIV'
      ') N'
      'group by OBRAT_ID,StrMesto,TipGost,Naziv'
      '')
    Left = 410
    Top = 540
    ParamData = <
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36736d
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlZdrPaket: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID, '
      
        '       CENIK_SEST.KOLICINA, CS.CENA as CENA, SkupCena.CENA as C_' +
        'SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CS.CENA), :' +
        'VrPaket / SkupCena.CNT),'
      
        '                                ((CS.CENA*CENIK_SEST.KOLICINA) *' +
        ' :VrPaket / SkupCena.CENA) / CENIK_SEST.KOLICINA) as C_ZA_VPIS'
      'from CENIK, CENIK_SEST, STORITEV, CENIK C, CENIK_VR CS,'
      '    (select CS.VALUTA_ID, sum(CENIK_SEST.KOLICINA) CNT,'
      '            sum(CS.CENA*CENIK_SEST.KOLICINA) as CENA'
      '     from CENIK, CENIK_SEST, STORITEV, CENIK C,CENIK_VR CS'
      '     where CS.SES_CENIK_AI = C.CENIK_AI'
      '       and C.POGODBA_ID = CENIK.POGODBA_ID'
      '       and C.OBRAT_ID = CENIK.OBRAT_ID'
      '       and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '       and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '       and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '       and (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '       and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '       and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '       and CENIK.CENIK_AI = :C_AI'
      '     group by CS.VALUTA_ID'
      #9') SkupCena'
      'where CS.SES_CENIK_AI = C.CENIK_AI'
      '  and CS.VALUTA_ID = :Val_id'
      '  and CS.VALUTA_ID = SkupCena.VALUTA_ID'
      '  and C.POGODBA_ID = CENIK.POGODBA_ID'
      '  and C.OBRAT_ID = CENIK.OBRAT_ID'
      '  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '  and (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      '')
    Left = 416
    Top = 182
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'Tar_id'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Val_id'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZdrPaketVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlZdrPaketSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlZdrPaketKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlZdrPaketCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlZdrPaketC_SESTAVIN: TFloatField
      FieldName = 'C_SESTAVIN'
    end
    object sqlZdrPaketC_ZA_VPIS: TFloatField
      FieldName = 'C_ZA_VPIS'
    end
  end
  object sqlNoci_tukajTG_TP: TFDQuery
    OnCalcFields = sqlNoci_tukajTG_TPCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select 0.0 as DESTINACIJA_ID,'
      
        '       '#39'O                                                 '#39' as D' +
        'ESTINACIJA,'
      
        '       OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija, TipGosta, ' +
        'TipPrograma, ProdKanal, Regija, Drzava, Cenik,'
      '       '#39'      '#39' as Mesec,'
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       0.0 as Prihodi, 0.0 as Prom'
      'from'
      '('
      
        'select PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KATEGORIJA' +
        '.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       GOST.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       REGIJA.NAZIV as Regija,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'D'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'D,'
      
        '       sum(decode(GOST.TIP_GOST,'#39'T'#39',least(:DoDatum,trunc(PRIJAVA' +
        '.DAT_ODH))-'
      
        '           greatest(:OdDatum,trunc(PRIJAVA.DAT_PRI)),0)) as Noc_' +
        'T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R'
      
        'from PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, STR_MESTO, TIP_GO' +
        'ST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, REGIJA, TIP_PROSTOR,KATE' +
        'GORIJA'
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      PREMESTITEV.STATUS = '#39'A'#39' and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID and'
      '      PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.OBRAT_ID>=:OdObrat and'
      '      PRIJAVA.OBRAT_ID<=:DoObrat and'
      '      PRIJAVA.DAT_ODH >:OdDatum and'
      '      PRIJAVA.DAT_PRI <:DoDatum'
      
        'group by PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.KATEGORIJ' +
        'A_ID, KATEGORIJA.NAZIV,'
      '         PRIJAVA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         PRIJAVA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         PRIJAVA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA, REGIJA.NAZIV,'
      '         VRSTA_CENIKA.NAZIV'
      'union'
      
        'select REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KA' +
        'TEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipP' +
        'rograma,'
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKan' +
        'al,'
      '       REZERV_DOLOCILA.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       REGIJA.NAZIV as Regija,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       sum(decode(REZERVACIJA.STATUS, '#39'U'#39','
      '           (least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB), 0)) as Noc_U,'
      '       sum(decode(REZERVACIJA.STATUS, '#39'U'#39',0,'#39'I'#39',0,'#39'N'#39',0,'#39'O'#39',0,'
      '           (least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB))) as Noc_P,'
      '       sum((least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '            greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC)) *'
      
        '           decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      '                  -1,0,'
      
        '                  REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB)) as Noc_R'
      
        'from REZERV_DOLOCILA, REZERVACIJA, REZERV_STORITVE, VRSTA_CENIKA' +
        ', STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, REGIJ' +
        'A, TIP_PROSTOR,KATEGORIJA'
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      '      nvl(REZERV_STORITVE.VRSTA_STORITVE,3) = 3 and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+) and'
      '      REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      
        'group by REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.K' +
        'ATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA, REGIJA.NAZIV,'
      '         VRSTA_CENIKA.NAZIV'
      ') N'
      'group by OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija,'
      '         TIP_GOST_ID, TipGosta,'
      '         TIP_PROGRAM_ID, TipPrograma,'
      '         TIP_PK_ID, ProdKanal,'
      '         Regija,'
      '         DRZAVA_ID, Drzava,'
      '         Cenik'
      '')
    Left = 38
    Top = 552
    ParamData = <
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'MaxPogCenik'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'DoDatumR'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlNoci_tukajTG_TPDESTINACIJA: TStringField
      DisplayLabel = 'Destinacija'
      DisplayWidth = 20
      FieldName = 'DESTINACIJA'
      Size = 50
    end
    object sqlNoci_tukajTG_TPSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlNoci_tukajTG_TPKATEGORIJA: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 30
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object sqlNoci_tukajTG_TPMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 6
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlNoci_tukajTG_TPTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlNoci_tukajTG_TPTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object sqlNoci_tukajTG_TPPRODKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 30
      FieldName = 'PRODKANAL'
      Size = 30
    end
    object sqlNoci_tukajTG_TPREGIJA: TStringField
      DisplayLabel = 'Regija'
      DisplayWidth = 15
      FieldName = 'REGIJA'
      Origin = 'REGIJA'
      Size = 40
    end
    object sqlNoci_tukajTG_TPDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlNoci_tukajTG_TPCENIK: TStringField
      DisplayLabel = 'Vrsta cenika'
      DisplayWidth = 20
      FieldName = 'CENIK'
      Size = 30
    end
    object sqlNoci_tukajTG_TPNOC_D: TFloatField
      DisplayLabel = 'No'#269'. doma'#269'i'
      DisplayWidth = 10
      FieldName = 'NOC_D'
    end
    object sqlNoci_tukajTG_TPNOC_T: TFloatField
      DisplayLabel = 'No'#269'. tuji'
      DisplayWidth = 10
      FieldName = 'NOC_T'
    end
    object sqlNoci_tukajTG_TPNoc_prij: TIntegerField
      DisplayLabel = 'No'#269'. prijave'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Noc_prij'
      Calculated = True
    end
    object sqlNoci_tukajTG_TPNOC_U: TFloatField
      DisplayLabel = 'Ponudbe'
      DisplayWidth = 10
      FieldName = 'NOC_U'
    end
    object sqlNoci_tukajTG_TPNoc_nepot: TIntegerField
      DisplayLabel = 'Nepot. rez.'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Noc_nepot'
      Calculated = True
    end
    object sqlNoci_tukajTG_TPNOC_P: TFloatField
      DisplayLabel = 'Potrjene rez.'
      DisplayWidth = 10
      FieldName = 'NOC_P'
    end
    object sqlNoci_tukajTG_TPNOC_R: TFloatField
      DisplayLabel = 'No'#269'. rezerv.'
      DisplayWidth = 10
      FieldName = 'NOC_R'
    end
    object sqlNoci_tukajTG_TPNoc_skup: TIntegerField
      DisplayLabel = 'Skupaj'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Noc_skup'
      Calculated = True
    end
    object sqlNoci_tukajTG_TPPovp_dni: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Povp_dni'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlNoci_tukajTG_TPPROM: TFloatField
      DisplayLabel = 'Promet'
      DisplayWidth = 10
      FieldName = 'PROM'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNoci_tukajTG_TPPRIHODI: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIHODI'
      Visible = False
    end
    object sqlNoci_tukajTG_TPDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
      Visible = False
    end
    object sqlNoci_tukajTG_TPOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlNoci_tukajTG_TPKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlNoci_tukajTG_TPIztrzenaCena: TFloatField
      DisplayLabel = 'Iztr'#382'ena cena'
      FieldKind = fkCalculated
      FieldName = 'IztrzenaCena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsNoci_tukaj_TG_TP: TwwDataSource
    DataSet = sqlNoci_tukajTG_TP
    Left = 144
    Top = 554
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 386
    Top = 20
  end
  object sqlInsertAS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'insert into ANALIZA_SALDA (OBRAT_ID, DATUM, KATEGORIJA_ID, STR_M' +
        'ESTO_ID, NOSILEC_ID, DRZAVA_ID, TIP_GOST_ID, VRSTA_STORITVE, STO' +
        'RITEV_ID, TARIFA_ID, DAVEK_PROC, KOLICINA, ZNESEK)'
      '('
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, NOSILEC_ID,' +
        ' DRZAVA_ID, TIP_GOST_ID,'
      '       VRSTA_STORITVE,STORITEV_ID,TARIFA_ID,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1) K' +
        'ATEGORIJA_ID, PP.STR_MESTO_ID,'
      
        '       NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA.O' +
        'SEBA_ID)) as NOSILEC_ID, '
      #9'   nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID, PRIJAVA.TIP_GOST_ID,'
      
        '       PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR, PP.TARI' +
        'FA_ID, PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT/nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE.P' +
        'RIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID) as STR_MESTO_ID,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE' +
        '.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID),'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR, PRIJAVA, GOST, REZERVACIJA, POGODBA'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      
        'group by PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1)' +
        ', PP.STR_MESTO_ID,'
      
        '         NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA' +
        '.OSEBA_ID)), nvl(GOST.DRZAVA_ID,1), PRIJAVA.TIP_GOST_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR,PP.TAR' +
        'IFA_ID,PP.DAVEK_PROC'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZAVA' +
        '_ID, nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, R' +
        'ACUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64),'
      
        #9'                                                           RACU' +
        'N_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)) as ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1), '
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1), nvl(RACU' +
        'N_STORITVE.TIP_GOST_ID,1),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZAVA' +
        '_ID, nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, RA' +
        'CUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64),'
      
        '                                                              RA' +
        'CUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)) as ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1), nvl(RACU' +
        'N_STORITVE.TIP_GOST_ID,1),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      ')'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, NOSILEC_I' +
        'D, DRZAVA_ID, TIP_GOST_ID,'
      
        '         VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,TARIFA_ID,DAVEK_P' +
        'ROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')'
      '')
    Left = 686
    Top = 120
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sqlInsertAS_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'insert into ANALIZA_SALDA_SINT (OBRAT_ID, DATUM, KATEGORIJA_ID, ' +
        'STR_MESTO_ID, VRSTA_STORITVE, STORITEV_ID, TARIFA_ID, DAVEK_PROC' +
        ', KOLICINA, ZNESEK)'
      '('
      'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID,'
      '       VRSTA_STORITVE,STORITEV_ID,TARIFA_ID,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, TIP_PROSTOR.KATEGORIJA_ID, PP.STR_' +
        'MESTO_ID,'
      
        '       PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR, PP.TARI' +
        'FA_ID, PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(case PP.CENA_SIT when 0 then PP.CENA_VLT/isnull(T.TEC' +
        'AJ,1) else PP.CENA_SIT end * PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE.P' +
        'ROSTOR_ID, isnull(PREMESTITEV.OSEBA_ID,SINT_PRIJAVE.OBRAT_ID) as' +
        ' STR_MESTO_ID,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   case sign(PREMESTITEV.VRSTA_STORITVE-4)'
      #9'   when  1'
      #9'   then (case PREMESTITEV.OBLIKA_STORITVE'
      #9#9'when 1'
      
        #9#9'then ((case sign(cast(PREMESTITEV.DAT_KON as int) - ROUND(cast' +
        '(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'     when 1'
      #9#9'     then ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1)'
      #9#9'     else cast(PREMESTITEV.DAT_KON as int)'
      #9#9'     end )'
      #9#9'       - ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) )'
      
        #9#9'else (case sign(ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) ' +
        '- ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'     when 1'
      #9#9'     then 0'
      #9#9'     else PREMESTITEV.KOLICINA'
      #9#9'     end )'
      #9#9'end )'
      
        #9'   else ((case sign(cast(PREMESTITEV.DAT_KON as int) - ROUND(ca' +
        'st(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'when 1'
      #9#9'then ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1)'
      #9#9'else cast(PREMESTITEV.DAT_KON as int)'
      #9#9'end )'
      #9#9'  - ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) )'
      #9'   end ) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE' +
        '.PROSTOR_ID, isnull(PREMESTITEV.OSEBA_ID,SINT_PRIJAVE.OBRAT_ID),'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       '#9'case :Tec_prm'
      '       '#9'when 1'
      #9'then TECAJ.NAK_TEC_EFE'
      #9'when 2'
      #9'then TECAJ.NAK_TEC_CEK'
      #9'when 3'
      #9'then TECAJ.SRE_TEC'
      #9'when 4'
      #9'then TECAJ.PRO_TEC_EFE'
      #9'else TECAJ.PRO_TEC_CEK'
      #9'end'
      #9'  / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      
        'group by PP.OBRAT_ID, PP.DATUM, TIP_PROSTOR.KATEGORIJA_ID, PP.ST' +
        'R_MESTO_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR,PP.TAR' +
        'IFA_ID,PP.DAVEK_PROC'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, TIP_PROSTOR.KA' +
        'TEGORIJA_ID, isnull(RACUN_STORITVE.STR_MESTO_ID,SINT_PRIJAVE.OBR' +
        'AT_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, TIP_PROSTOR.' +
        'KATEGORIJA_ID, isnull(RACUN_STORITVE.STR_MESTO_ID,SINT_PRIJAVE.O' +
        'BRAT_ID),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, TIP_PROSTOR.KA' +
        'TEGORIJA_ID, isnull(RACUN_STORITVE.STR_MESTO_ID,SINT_PRIJAVE.OBR' +
        'AT_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, TIP_PROSTOR.' +
        'KATEGORIJA_ID, isnull(RACUN_STORITVE.STR_MESTO_ID,SINT_PRIJAVE.O' +
        'BRAT_ID),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      ') P'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, VRSTA_STO' +
        'RITVE,STORITEV_ID,NAZIV_STOR,TARIFA_ID,DAVEK_PROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')')
    Left = 692
    Top = 216
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sqlPremestitev: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select PRIJAVA_ID, PREMESTITEV_ID, OBRAT_ID, VRSTA_PROSTORA, TIP' +
        '_PROSTOR_ID, PROSTOR_ID, STATUS, DAT_ZAC, DAT_KON,'
      
        '       VRSTA_STORITVE, STORITEV_ID, CENIK_AI, CENA_SIT, CENA_VLT' +
        ', VALUTA_ID,'
      
        '       POPUST_ID, POPUST_ODS, AG_POPUST_ODS, DAT_PLACILO, PRIJAV' +
        'LJEN, KOLICINA, NAC_OBR_STORITEV,'
      
        '       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, POGODBA_ID, OSEBA_ID' +
        ', OBLIKA_STORITVE, OBROKI, RECEPTOR_ID'
      'from PREMESTITEV'
      'where PRIJAVA_ID=1')
    Left = 196
    Top = 32
    object sqlPremestitevPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlPremestitevPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
      Origin = 'PREMESTITEV_ID'
      Required = True
    end
    object sqlPremestitevOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlPremestitevVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
    end
    object sqlPremestitevTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
    end
    object sqlPremestitevPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlPremestitevSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 1
    end
    object sqlPremestitevDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
      Origin = 'DAT_ZAC'
    end
    object sqlPremestitevDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
      Origin = 'DAT_KON'
    end
    object sqlPremestitevVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
    end
    object sqlPremestitevSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object sqlPremestitevCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
    end
    object sqlPremestitevCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      Origin = 'CENA_SIT'
    end
    object sqlPremestitevCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      Origin = 'CENA_VLT'
    end
    object sqlPremestitevVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
    end
    object sqlPremestitevPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      Origin = 'POPUST_ID'
    end
    object sqlPremestitevPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Origin = 'POPUST_ODS'
    end
    object sqlPremestitevAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
      Origin = 'AG_POPUST_ODS'
    end
    object sqlPremestitevDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Origin = 'DAT_PLACILO'
    end
    object sqlPremestitevPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Origin = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPremestitevKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlPremestitevNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
      Origin = 'NAC_OBR_STORITEV'
    end
    object sqlPremestitevRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Origin = 'RACUN_ID_PLACILO'
    end
    object sqlPremestitevRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Origin = 'RACUN_ZAP_PLACILO'
    end
    object sqlPremestitevPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlPremestitevOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
    end
    object sqlPremestitevOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Origin = 'OBLIKA_STORITVE'
    end
    object sqlPremestitevOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Size = 3
    end
    object sqlPremestitevRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Origin = 'RECEPTOR_ID'
    end
  end
  object sqlPrometTG_TP: TFDQuery
    OnCalcFields = sqlPrometTG_TPCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as StrMesto,'
      '       KATEGORIJA.NAZIV as Kategorija,'
      
        '       RPAD(SUBSTR(TO_CHAR(RACUNI.DATUM_RACUNA,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(RACUNI.DATUM_RACUNA,'#39'MON'#39'),1,6),6) as Mesec,'
      '       TIP_GOST.NAZIV as TipGosta,'
      '       TIP_PROGRAM.NAZIV as TipPrograma,'
      '       TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       DRZAVA.OZNAKA as Drzava,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitve,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Promet_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Promet_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Promet_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Promet_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as P' +
        'romet,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      
        'from RACUNI,RACUN_STORITVE,PRIJAVA,STR_MESTO,TIP_GOST,TIP_PROGRA' +
        'M,TIP_PRODKANAL,GOST,DRZAVA,PROSTOR,TIP_PROSTOR,KATEGORIJA'
      'where RACUNI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      RACUNI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      RACUNI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      
        '      nvl(PRIJAVA.TIP_GOST_ID,:Def_TG) = TIP_GOST.TIP_GOST_ID an' +
        'd'
      
        '      nvl(PRIJAVA.TIP_PROGRAM_ID,:Def_TP) = TIP_PROGRAM.TIP_PROG' +
        'RAM_ID and'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      '      nvl(GOST.DRZAVA_ID,1) = DRZAVA.DRZAVA_ID and'
      '      RACUNI.GOST_ID = GOST.GOST_ID and'
      '      RACUNI.OBRAT_ID>=:OdObrat AND'
      '      RACUNI.OBRAT_ID<=:DoObrat AND'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      
        'group by STR_MESTO.NAZIV,KATEGORIJA.NAZIV,TIP_GOST.NAZIV,TIP_PRO' +
        'GRAM.NAZIV,TIP_PRODKANAL.NAZIV,DRZAVA.OZNAKA,'
      
        '       RPAD(SUBSTR(TO_CHAR(RACUNI.DATUM_RACUNA,'#39'MM'#39')||'#39'-'#39'||TO_CH' +
        'AR(RACUNI.DATUM_RACUNA,'#39'MON'#39'),1,6),6)'
      
        'order by STR_MESTO.NAZIV,KATEGORIJA.NAZIV,TIP_GOST.NAZIV,TIP_PRO' +
        'GRAM.NAZIV,TIP_PRODKANAL.NAZIV,DRZAVA.OZNAKA'
      '')
    Left = 532
    Top = 492
    ParamData = <
      item
        Name = 'Def_TG'
        DataType = ftInteger
      end
      item
        Name = 'Def_TP'
        DataType = ftInteger
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 37681d
      end>
    object sqlPrometTG_TPSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlPrometTG_TPKATEGORIJA: TStringField
      DisplayLabel = 'Kategorija'
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object sqlPrometTG_TPMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 10
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlPrometTG_TPTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlPrometTG_TPTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object sqlPrometTG_TPPRODKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 30
      FieldName = 'PRODKANAL'
      Size = 30
    end
    object sqlPrometTG_TPDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlPrometTG_TPRACUNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. ra'#269'.'
      DisplayWidth = 8
      FieldName = 'RACUNI'
    end
    object sqlPrometTG_TPNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itve'
      DisplayWidth = 8
      FieldName = 'NOCITVE'
    end
    object sqlPrometTG_TPPROMET_H: TFloatField
      DisplayLabel = 'Promet hotel.'
      DisplayWidth = 14
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPPROMET_D: TFloatField
      DisplayLabel = 'Promet dodat.'
      DisplayWidth = 14
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPPROMET_Z: TFloatField
      DisplayLabel = 'Promet zdrav.'
      DisplayWidth = 14
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPPROMET_T: TFloatField
      DisplayLabel = 'Dajatve'
      DisplayWidth = 14
      FieldName = 'PROMET_T'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPPROMET: TFloatField
      DisplayLabel = 'Skupni promet'
      DisplayWidth = 14
      FieldName = 'PROMET'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPPOPUST: TFloatField
      DisplayLabel = 'Popust'
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometTG_TPZnesekRac: TFloatField
      DisplayLabel = 'Zn. ra'#269'unov'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'ZnesekRac'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPProcPop: TFloatField
      DisplayLabel = '% popusta'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'ProcPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPPovpProm: TFloatField
      DisplayLabel = 'Povp. promet'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'PovpProm'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPIztrzenaCena: TFloatField
      DisplayLabel = 'Iztr'#382'ena cena'
      FieldKind = fkCalculated
      FieldName = 'IztrzenaCena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPPOPUST_R: TFloatField
      FieldName = 'POPUST_R'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsPrometTG_TP: TwwDataSource
    DataSet = sqlPrometTG_TP
    Left = 530
    Top = 536
  end
  object sql_Anal_AS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_ID,' +
        ' KUHINJA_ID_K, KUHINJA_ID_V,'
      '       DATUM_KORISTI, PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      
        '       TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, HK_RACUN_ID, VALU' +
        'TA_ID,'
      '       CENA,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, coalesce(TIP_PROSTOR.KATEGORIJA_ID' +
        ',1) KATEGORIJA_ID, PP.STR_MESTO_ID,'
      '       PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '       PP.DATUM_KORISTI, PP.PRIJAVA_ID,'
      
        '       coalesce(POGODBA.OSEBA_ID,coalesce(REZERVACIJA.NOSILEC_ID' +
        ',PRIJAVA.OSEBA_ID)) as NOSILEC_ID,'
      '       coalesce(GOST.DRZAVA_ID,1) as DRZAVA_ID,'
      
        '       PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_' +
        'PK_ID, PRIJAVA.SKUPINA_ID,'
      '       PP.VRSTA_STORITVE, PP.STORITEV_ID,'
      
        '       case when PP.VRSTA_STORITVE=3 then 0.0 else 2.0 end as PR' +
        ', PP.SESTAVLJENA, PP.CENIK_AI,'
      
        '       PP.NAZIV_STOR, PP.TARIFA_ID, PP.DAVEK_PROC, PP.OBLIKA_STO' +
        'RITVE, PP.HK_RACUN_ID, PP.VALUTA_ID,'
      
        '       case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.TECAJ' +
        ',1) else PP.CENA_SIT end CENA,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.T' +
        'ECAJ,1) else PP.CENA_SIT end * PP.KOL) as ZNES'
      'from ('
      'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM,'
      '       trunc(PREMESTITEV.DAT_ZAC) DATUM_KORISTI,'
      '       SINT_PRIJAVE.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       case when coalesce(PREMESTITEV.OSEBA_ID,0) = 0 then SINT_' +
        'PRIJAVE.OBRAT_ID else PREMESTITEV.OSEBA_ID end as STR_MESTO_ID,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       case when PREMESTITEV.VRSTA_STORITVE = 3 then 1.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE = 3 then PREMESTITEV' +
        '.CENIK_AI'
      '            when STORITEV.STS_AKT = 1 then PREMESTITEV.CENIK_AI'
      '            else 0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_P' +
        'ROC,'
      '       coalesce(PREMESTITEV.OBLIKA_STORITVE,0) OBLIKA_STORITVE,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE in (7,8,10,12) OR co' +
        'alesce(PREMESTITEV.RECEPTOR_ID,0)=0 then PREMESTITEV.POGODBA_ID ' +
        'else 0.0 end as HK_RACUN_ID,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      
        '       case when PREMESTITEV.VRSTA_STORITVE<=4 or PREMESTITEV.OB' +
        'LIKA_STORITVE = 1 then'
      
        '                 least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.' +
        'DATUM_URA_DO))-trunc(PREMESTITEV.DAT_ZAC)'
      
        '            else case when PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_U' +
        'RA_DO then PREMESTITEV.KOLICINA else 0 end end) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, trunc(PREMES' +
        'TITEV.DAT_ZAC), SINT_PRIJAVE.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID' +
        ','
      
        '       case when coalesce(PREMESTITEV.OSEBA_ID,0) = 0 then SINT_' +
        'PRIJAVE.OBRAT_ID else PREMESTITEV.OSEBA_ID end,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       case when PREMESTITEV.VRSTA_STORITVE = 3 then 1'
      '            when STORITEV.STS_AKT = 1 then 1'
      '            else 0 end,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE = 3 then PREMESTITEV' +
        '.CENIK_AI'
      '            when STORITEV.STS_AKT = 1 then PREMESTITEV.CENIK_AI'
      '            else 0 end,'
      
        '       STORITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,coalesc' +
        'e(PREMESTITEV.OBLIKA_STORITVE,0),'
      
        '       case when PREMESTITEV.VRSTA_STORITVE in (7,8,10,12) OR co' +
        'alesce(PREMESTITEV.RECEPTOR_ID,0)=0 then PREMESTITEV.POGODBA_ID ' +
        'else 0.0 end,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP'
      'inner join (SELECT TECAJ.VALUTA_ID,'
      '                   decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '                               2,TECAJ.NAK_TEC_CEK,'
      '                           3,TECAJ.SRE_TEC,'
      '                           4,TECAJ.PRO_TEC_EFE,'
      
        '                           TECAJ.PRO_TEC_CEK) / TECAJ.EM as Teca' +
        'j'
      '            FROM TECAJ, TECAJNICA'
      '            WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '                  TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_I' +
        'D) FROM TECAJNICA'
      
        '                                          WHERE DAT_VELJ_OD <= :' +
        'DoDat)'
      '            ) T on T.VALUTA_ID=PP.VALUTA_ID'
      'left outer join PROSTOR on PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '                       and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      
        'left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_PROSTO' +
        'R.VRSTA_PROSTORA'
      
        '                           and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTO' +
        'R.TIP_PROSTOR_ID'
      'left outer join PRIJAVA on PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      'left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        'left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID'
      
        'left outer join POGODBA on REZERVACIJA.POGODBA_ID = POGODBA.POGO' +
        'DBA_ID'
      
        'group by PP.OBRAT_ID, PP.DATUM, coalesce(TIP_PROSTOR.KATEGORIJA_' +
        'ID,1), PP.STR_MESTO_ID,'
      '         PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '         PP.DATUM_KORISTI, PP.PRIJAVA_ID,'
      
        '         coalesce(POGODBA.OSEBA_ID,coalesce(REZERVACIJA.NOSILEC_' +
        'ID,PRIJAVA.OSEBA_ID)), coalesce(GOST.DRZAVA_ID,1),'
      
        '         PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TI' +
        'P_PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.SESTAVLJENA, PP.C' +
        'ENIK_AI,'
      
        #9'     PP.NAZIV_STOR,PP.TARIFA_ID,PP.DAVEK_PROC,PP.OBLIKA_STORITV' +
        'E,PP.HK_RACUN_ID,PP.VALUTA_ID,'
      
        #9'     case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.TECAJ,' +
        '1) else PP.CENA_SIT end'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP_P' +
        'ROSTOR.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end as ' +
        'STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      
        '       RACUN_STORITVE.DATUM as DATUM_KORISTI, RACUN_STORITVE.PRI' +
        'JAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1) a' +
        's DRZAVA_ID,'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_' +
        'ID,'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1 else 2' +
        ' end as PR,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0) O' +
        'BLIKA_STORITVE,'
      '       RACUN_STORITVE.HK_RACUN_ID, RACUN_STORITVE.VALUTA_ID,'
      
        '       case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then (RACUN' +
        '_STORITVE.CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end CENA' +
        ','
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then R' +
        'ACUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64)'
      
        '                                                          else R' +
        'ACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT end) as ZNES'
      'from SINT_PRIJAVE'
      
        '     inner join OBRACUN on SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT' +
        '_ID'
      '                       and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      
        '     inner join RACUNI on RACUNI.PRIJAVA_ID = SINT_PRIJAVE.PRIJA' +
        'VA_ID'
      '                      and RACUNI.STATUS in (1,2)'
      
        '                      and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_UR' +
        'A_DO'
      
        '     inner join RACUN_STORITVE on RACUNI.RACUN_ID = RACUN_STORIT' +
        'VE.RACUN_ID'
      
        '                              and RACUNI.RACUN_ZAP = RACUN_STORI' +
        'TVE.RACUN_ZAP'
      
        '     inner join STORITEV on RACUN_STORITVE.VRSTA_STORITVE = STOR' +
        'ITEV.VRSTA_STORITVE'
      
        '                        and RACUN_STORITVE.STORITEV_ID = STORITE' +
        'V.STORITEV_ID'
      
        '     left outer join PROSTOR on SINT_PRIJAVE.PROSTOR_ID=PROSTOR.' +
        'PROSTOR_ID'
      
        '                            and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OB' +
        'RAT_ID'
      
        '     left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_P' +
        'ROSTOR.VRSTA_PROSTORA'
      
        '                                and PROSTOR.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID'
      'where SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP' +
        '_PROSTOR.KATEGORIJA_ID,1),'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.DATUM, RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end,'
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.HK_RACUN_ID, RACUN_STORITVE.VALUTA_ID,'
      
        '       case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then (RACUN' +
        '_STORITVE.CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP_P' +
        'ROSTOR.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end as ' +
        'STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      
        '       RACUN_STORITVE.DATUM as DATUM_KORISTI, RACUN_STORITVE.PRI' +
        'JAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1) a' +
        's DRZAVA_ID,'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_' +
        'ID,'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1 else 2' +
        ' end as PR,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0) O' +
        'BLIKA_STORITVE,'
      '       RACUN_STORITVE.HK_RACUN_ID, RACUN_STORITVE.VALUTA_ID,'
      
        '       case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then (RACUN' +
        '_STORITVE.CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end CENA' +
        ','
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then RA' +
        'CUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64)'
      
        '                                                          else R' +
        'ACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT end) as ZNES'
      'from SINT_PRIJAVE'
      
        '     inner join OBRACUN on SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT' +
        '_ID'
      '                       and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      
        '     inner join RACUNI on RACUNI.PRIJAVA_ID = SINT_PRIJAVE.PRIJA' +
        'VA_ID'
      '                      and RACUNI.STATUS in (4)'
      
        '                      and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_UR' +
        'A_DO'
      
        '     inner join RACUN_STORITVE on RACUNI.RACUN_ID = RACUN_STORIT' +
        'VE.RACUN_ID'
      
        '                              and RACUNI.RACUN_ZAP = RACUN_STORI' +
        'TVE.RACUN_ZAP'
      
        '     inner join STORITEV on RACUN_STORITVE.VRSTA_STORITVE = STOR' +
        'ITEV.VRSTA_STORITVE'
      
        '                        and RACUN_STORITVE.STORITEV_ID = STORITE' +
        'V.STORITEV_ID'
      
        '     left outer join PROSTOR on SINT_PRIJAVE.PROSTOR_ID=PROSTOR.' +
        'PROSTOR_ID'
      
        '                            and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OB' +
        'RAT_ID'
      
        '     left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_P' +
        'ROSTOR.VRSTA_PROSTORA'
      
        '                                and PROSTOR.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID'
      'where SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP' +
        '_PROSTOR.KATEGORIJA_ID,1),'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.DATUM, RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end,'
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.HK_RACUN_ID, RACUN_STORITVE.VALUTA_ID,'
      
        '       case when to_char(DATUM_RACUNA,'#39'yyyy'#39') < 2007 then (RACUN' +
        '_STORITVE.CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end'
      ')'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_I' +
        'D, KUHINJA_ID_K, KUHINJA_ID_V,'
      '         DATUM_KORISTI, PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '         TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      
        '         TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, HK_RACUN_ID, VA' +
        'LUTA_ID, CENA'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0')
    Left = 784
    Top = 122
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object sql_Anal_ASOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sql_Anal_ASDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sql_Anal_ASKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sql_Anal_ASSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object sql_Anal_ASNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
    end
    object sql_Anal_ASDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sql_Anal_ASVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sql_Anal_ASSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sql_Anal_ASSESTAVLJENA: TFloatField
      FieldName = 'SESTAVLJENA'
    end
    object sql_Anal_ASCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sql_Anal_ASTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sql_Anal_ASDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sql_Anal_ASVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sql_Anal_ASKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sql_Anal_ASZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sql_Anal_ASPR: TFloatField
      FieldName = 'PR'
    end
    object sql_Anal_ASOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sql_Anal_ASTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
    end
    object sql_Anal_ASTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object sql_Anal_ASTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
    end
    object sql_Anal_ASSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
    end
    object sql_Anal_ASKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sql_Anal_ASKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sql_Anal_ASKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
    object sql_Anal_ASPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
    end
    object sql_Anal_ASCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sql_Anal_ASDATUM_KORISTI: TDateTimeField
      FieldName = 'DATUM_KORISTI'
      Origin = 'DATUM_KORISTI'
    end
    object sql_Anal_ASHK_RACUN_ID: TFloatField
      FieldName = 'HK_RACUN_ID'
      Origin = 'HK_RACUN_ID'
    end
  end
  object sqlInsertAS_SIT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'insert into ANALIZA_SALDA (OBRAT_ID, DATUM, KATEGORIJA_ID, STR_M' +
        'ESTO_ID, NOSILEC_ID, DRZAVA_ID, TIP_GOST_ID, VRSTA_STORITVE, STO' +
        'RITEV_ID, TARIFA_ID, DAVEK_PROC, KOLICINA, ZNESEK)'
      '('
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, NOSILEC_ID,' +
        ' DRZAVA_ID, TIP_GOST_ID, '
      '       VRSTA_STORITVE,STORITEV_ID,TARIFA_ID,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1) K' +
        'ATEGORIJA_ID, PP.STR_MESTO_ID,'
      
        '       NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA.O' +
        'SEBA_ID)) as NOSILEC_ID, '
      #9'   nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID, PRIJAVA.TIP_GOST_ID,'
      
        '       PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR, PP.TARI' +
        'FA_ID, PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE.P' +
        'RIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID) as STR_MESTO_ID,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE' +
        '.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID),'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR, PRIJAVA, GOST, REZERVACIJA, POGODBA'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      
        'group by PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1)' +
        ', PP.STR_MESTO_ID,'
      
        '         NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA' +
        '.OSEBA_ID)), nvl(GOST.DRZAVA_ID,1), PRIJAVA.TIP_GOST_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.NAZIV_STOR,PP.TAR' +
        'IFA_ID,PP.DAVEK_PROC'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZAVA' +
        '_ID, nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1), '
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1), nvl(RACU' +
        'N_STORITVE.TIP_GOST_ID,1),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZAVA' +
        '_ID, nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_STORITV' +
        'E.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        #9'   RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1), nvl(RACU' +
        'N_STORITVE.TIP_GOST_ID,1),'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PRO' +
        'C'
      ')'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, NOSILEC_I' +
        'D, DRZAVA_ID, TIP_GOST_ID,'
      
        '         VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,TARIFA_ID,DAVEK_P' +
        'ROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')'
      '')
    Left = 690
    Top = 162
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sql_Anal_AS_SIT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_ID,' +
        ' KUHINJA_ID_K, KUHINJA_ID_V,'
      '       PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      '       TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, VALUTA_ID,'
      '       CENA,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1) K' +
        'ATEGORIJA_ID, PP.STR_MESTO_ID,'
      '       PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '       PP.PRIJAVA_ID,'
      
        '       NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA.O' +
        'SEBA_ID)) as NOSILEC_ID,'
      '       nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID,'
      
        '       PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_' +
        'PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '       PP.VRSTA_STORITVE, PP.STORITEV_ID, decode(PP.VRSTA_STORIT' +
        'VE,3, 0, 2) as PR, PP.SESTAVLJENA, PP.CENIK_AI,'
      
        '       PP.NAZIV_STOR, PP.TARIFA_ID, PP.DAVEK_PROC, PP.OBLIKA_STO' +
        'RITVE, PP.VALUTA_ID,'
      
        '       decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP.CEN' +
        'A_SIT) CENA,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE.P' +
        'RIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID) as STR_MESTO_ID,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0) as SESTAVLJENA,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0) as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_P' +
        'ROC,nvl(PREMESTITEV.OBLIKA_STORITVE,0) OBLIKA_STORITVE,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE' +
        '.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID),'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0),'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0),'
      
        '       STORITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,nvl(PRE' +
        'MESTITEV.OBLIKA_STORITVE,0),'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR, PRIJAVA, GOST, REZERVACIJA, POGODBA'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      
        'group by PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1)' +
        ', PP.STR_MESTO_ID,'
      '         PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '         PP.PRIJAVA_ID,'
      
        '         NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA' +
        '.OSEBA_ID)), nvl(GOST.DRZAVA_ID,1),'
      
        '         PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TI' +
        'P_PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.SESTAVLJENA, PP.C' +
        'ENIK_AI,'
      
        '         PP.NAZIV_STOR,PP.TARIFA_ID,PP.DAVEK_PROC,PP.OBLIKA_STOR' +
        'ITVE,PP.VALUTA_ID,'
      
        '         decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP.C' +
        'ENA_SIT)'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZ' +
        'AVA_ID,'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_ID,'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        ' decode(RACUN_STORITVE.VRSTA_STORITVE,3, 1, 2) as PR,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,decode(STORITEV.' +
        'STS_AKT,1,1,0)) as SESTAVLJENA,'
      '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      #9'          RACUN_STORITVE.CENIK_AI,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ' as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0) OBLIKA' +
        '_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      '       RACUN_STORITVE.CENA_SIT CENA,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,decode(STORITEV.' +
        'STS_AKT,1,1,0)),'
      '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      #9'          RACUN_STORITVE.CENIK_AI,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ','
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      '       RACUN_STORITVE.CENA_SIT'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZ' +
        'AVA_ID,'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_ID,'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        ' decode(RACUN_STORITVE.VRSTA_STORITVE,3, 1, 2) as PR,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,decode(STORITEV.' +
        'STS_AKT,1,1,0)) as SESTAVLJENA,'
      '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      #9'          RACUN_STORITVE.CENIK_AI,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ' as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0) OBLIKA' +
        '_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      '       RACUN_STORITVE.CENA_SIT CENA,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,decode(STORITEV.' +
        'STS_AKT,1,1,0)),'
      '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      #9'          RACUN_STORITVE.CENIK_AI,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ','
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      '       RACUN_STORITVE.CENA_SIT'
      ')'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_I' +
        'D, KUHINJA_ID_K, KUHINJA_ID_V,'
      '         PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '         TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      #9'     TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, VALUTA_ID, CENA'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0')
    Left = 796
    Top = 238
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sqlSobe_tukajTG_TP: TFDQuery
    OnCalcFields = sqlSobe_tukajTG_TPCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija, '
      
        '       RPAD(SUBSTR(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(DATUM,'#39'MON'#39 +
        '),1,6),6) as Mesec,'
      '       TIP_GOST_ID, TipGosta, '
      '       TIP_PROGRAM_ID, TipPrograma, '
      '       TIP_PK_ID, ProdKanal, '
      '       DRZAVA_ID, Drzava, '
      '       CENIK, '
      '       sum(Sob_Z) as Sob_Z, '
      
        '       sum(Sob_U) as Sob_U, sum(Sob_P) as Sob_P, sum(Sob_R) as S' +
        'ob_R,'
      '       0.0 as Prom'
      'from'
      '('
      'select DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija, '
      '       TIP_GOST_ID, TipGosta, '
      '       TIP_PROGRAM_ID, TipPrograma, '
      '       TIP_PK_ID, ProdKanal, '
      '       DRZAVA_ID, Drzava, '
      '       CENIK, '
      '       sum(decode(STATUS,'#39'D'#39',ZAS_SOB, 0)) as SOB_Z, '
      '       sum(decode(STATUS,'#39'U'#39',ZAS_SOB,'#39'V'#39',ZAS_SOB, 0)) as SOB_U, '
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'I'#39',0,'#39'N'#39',0,'#39't' +
        #39',0,'#39'O'#39',0, ZAS_SOB)) as SOB_P, '
      '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0, ZAS_SOB)) as SOB_R '
      'from ( '
      'select P.DATUM,'#9'   '
      
        '       P.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, P.KATEGORIJA_ID,' +
        ' P.Kategorija, '
      '       P.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta, '
      '       P.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma, '
      '       P.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal, '
      '       P.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      #9'   P.CENIK,'
      #9'   '#39'D'#39' as STATUS, '
      '       P.ZAS_SOB '
      'from ('
      'select distinct'
      '       DATUM, OBRAT_ID, PROSTOR_ID, KATEGORIJA_ID, Kategorija, '
      
        #9'   min(TIP_GOST_ID) over (partition by DATUM, OBRAT_ID, PROSTOR' +
        '_ID, KATEGORIJA_ID, Kategorija, ZAS_SOB) as TIP_GOST_ID,'
      
        #9'   min(TIP_PROGRAM_ID) over (partition by DATUM, OBRAT_ID, PROS' +
        'TOR_ID, KATEGORIJA_ID, Kategorija, ZAS_SOB) as TIP_PROGRAM_ID,'
      
        #9'   min(TIP_PK_ID) over (partition by DATUM, OBRAT_ID, PROSTOR_I' +
        'D, KATEGORIJA_ID, Kategorija, ZAS_SOB) as TIP_PK_ID,'
      
        #9'   min(DRZAVA_ID) over (partition by DATUM, OBRAT_ID, PROSTOR_I' +
        'D, KATEGORIJA_ID, Kategorija, ZAS_SOB) as DRZAVA_ID,'
      
        #9'   min(CENIK) over (partition by DATUM, OBRAT_ID, PROSTOR_ID, K' +
        'ATEGORIJA_ID, Kategorija, ZAS_SOB) as CENIK,'
      '       ZAS_SOB'
      'from ('
      'select DATUM.DATUM, '
      
        '       PRIJAVA.OBRAT_ID, KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NA' +
        'ZIV as Kategorija, '
      '       PRIJAVA.TIP_GOST_ID,  '
      '       PRIJAVA.TIP_PROGRAM_ID,  '
      '       PRIJAVA.TIP_PK_ID,  '
      '       GOST.DRZAVA_ID,  '
      '       VRSTA_CENIKA.NAZIV as CENIK, '
      #9'   PREMESTITEV.PROSTOR_ID,'
      #9'   count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH,'
      
        #9#9#9#9#9#9#9' '#9#9#9#9'       0, NULL, PREMESTITEV.PROSTOR_ID )) as ZAS_SOB' +
        ', '
      '       count(distinct PREMESTITEV.PRIJAVA_ID) - '
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'S_oseb, '
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'P_oseb, '
      '       sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb '
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R, KATEGORIJA '
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and '
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd '
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd '
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and '
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and '
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and '
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and '
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR '
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR '
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and '
      '      PREMESTITEV.DAT_KON >= :OdDatum and '
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and '
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and '
      '      PREMESTITEV.VRSTA_STORITVE = 3 and '
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and '
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and '
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and '
      '      DATUM.DATUM >= :OdDatum and '
      '      DATUM.DATUM <= :DoDatum '
      'group by DATUM.DATUM, '
      
        '         PRIJAVA.OBRAT_ID, KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.' +
        'NAZIV, '
      '         PRIJAVA.TIP_GOST_ID, '
      '         PRIJAVA.TIP_PROGRAM_ID, '
      '         PRIJAVA.TIP_PK_ID, '
      '         GOST.DRZAVA_ID, '
      '         VRSTA_CENIKA.NAZIV, '
      #9#9' PREMESTITEV.PROSTOR_ID '
      '))P, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA'
      'where P.OBRAT_ID = STR_MESTO.STR_MESTO_ID and '
      '      P.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and '
      '      P.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and '
      '      P.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and '
      '      P.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) '
      'union all '
      'select DATUM.DATUM, '
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KA' +
        'TEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta, '
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipP' +
        'rograma, '
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKan' +
        'al, '
      '       REZERV_DOLOCILA.DRZAVA_ID, DRZAVA.OZNAKA as Drzava, '
      '       VRSTA_CENIKA.NAZIV as CENIK, '
      
        '       decode(REZERVACIJA.STATUS,'#39'T'#39','#39't'#39',REZERVACIJA.STATUS) as ' +
        'STATUS, '
      
        '       sum(decode (DATUM.DATUM - REZERV_DOLOCILA.DATUM_KON, 0, 0' +
        ', (  REZERV_DOLOCILA.KOLIKO_SOB'
      
        '                   - round (  decode (SIGN (  REZERV_DOLOCILA.KO' +
        'LIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                               -1, REZERV_DOLOCILA.KOLIKO_OSEB, ' +
        'REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                         / (  REZERV_DOLOCILA.KOLIKO_OSEB / REZE' +
        'RV_DOLOCILA.KOLIKO_SOB ) ) ) ) ) as ZAS_SOB'
      
        'from DATUM, REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_' +
        'STORITVE where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORIT' +
        'VE, '
      
        '     VRSTA_CENIKA, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKAN' +
        'AL, DRZAVA, TIP_PROSTOR,KATEGORIJA '
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and '
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and '
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and '
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and '
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and '
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and '
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and '
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and '
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and '
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and '
      
        '      REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and' +
        ' '
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and '
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and '
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and '
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and '
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and '
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND '
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND '
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND '
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND '
      '      DATUM.DATUM >= :OdDatum AND '
      '      DATUM.DATUM <= :DoDatum '
      'group by DATUM.DATUM, '
      
        '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.K' +
        'ATEGORIJA_ID, KATEGORIJA.NAZIV, '
      '         REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV, '
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV, '
      '         REZERV_DOLOCILA.TIP_PK_ID,TIP_PRODKANAL.NAZIV, '
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA, '
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ') '
      'group by DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija, '
      '         TIP_GOST_ID, TipGosta, '
      '         TIP_PROGRAM_ID, TipPrograma, '
      '         TIP_PK_ID, ProdKanal, '
      '         DRZAVA_ID, Drzava, '
      '         CENIK '
      ') N '
      'group by OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija, '
      
        '         RPAD(SUBSTR(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||TO_CHAR(DATUM,'#39'MO' +
        'N'#39'),1,6),6),'
      '         TIP_GOST_ID, TipGosta, '
      '         TIP_PROGRAM_ID, TipPrograma, '
      '         TIP_PK_ID, ProdKanal, '
      '         DRZAVA_ID, Drzava, '
      '         Cenik')
    Left = 34
    Top = 616
    ParamData = <
      item
        Name = 'MaxPogCenik'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36712d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36737d
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlSobe_tukajTG_TPSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'STRMESTO'
      Size = 30
    end
    object sqlSobe_tukajTG_TPKATEGORIJA: TStringField
      DisplayLabel = 'Kategorija'
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object sqlSobe_tukajTG_TPTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlSobe_tukajTG_TPTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object sqlSobe_tukajTG_TPPRODKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 30
      FieldName = 'PRODKANAL'
      Size = 30
    end
    object sqlSobe_tukajTG_TPDRZAVA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlSobe_tukajTG_TPCENIK: TStringField
      DisplayLabel = 'Vrsta cenika'
      DisplayWidth = 30
      FieldName = 'CENIK'
      Size = 30
    end
    object sqlSobe_tukajTG_TPMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 6
      FieldName = 'MESEC'
      Size = 6
    end
    object sqlSobe_tukajTG_TPSOB_Z: TFloatField
      DisplayLabel = 'Zasedene'
      DisplayWidth = 10
      FieldName = 'SOB_Z'
    end
    object sqlSobe_tukajTG_TPSOB_U: TFloatField
      DisplayLabel = 'Ponudbe'
      DisplayWidth = 10
      FieldName = 'SOB_U'
    end
    object sqlSobe_tukajTG_TPSob_nepot: TIntegerField
      DisplayLabel = 'Nepot. rez.'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Sob_nepot'
      Calculated = True
    end
    object sqlSobe_tukajTG_TPSOB_P: TFloatField
      DisplayLabel = 'Potrjene rez.'
      DisplayWidth = 10
      FieldName = 'SOB_P'
    end
    object sqlSobe_tukajTG_TPSOB_R: TFloatField
      DisplayLabel = 'Rezerv. sobe'
      DisplayWidth = 10
      FieldName = 'SOB_R'
    end
    object sqlSobe_tukajTG_TPSob_skup: TIntegerField
      DisplayLabel = 'Skupaj'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Sob_skup'
      Calculated = True
    end
    object sqlSobe_tukajTG_TPOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlSobe_tukajTG_TPKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlSobe_tukajTG_TPPROM: TFloatField
      DisplayLabel = 'Promet'
      FieldName = 'PROM'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSobe_tukajTG_TPIztrzenaCena: TFloatField
      DisplayLabel = 'Iztr'#382'ena cena'
      FieldKind = fkCalculated
      FieldName = 'IztrzenaCena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsSobe_tukajTG_TP: TwwDataSource
    DataSet = sqlSobe_tukajTG_TP
    Left = 144
    Top = 610
  end
  object sql_Anal_AS_NPL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_ID,' +
        ' KUHINJA_ID_K, KUHINJA_ID_V,'
      '       PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      '       TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, VALUTA_ID,'
      '       CENA,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1) K' +
        'ATEGORIJA_ID, PP.STR_MESTO_ID,'
      '       PP.PRIJAVA_ID,'
      '       PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      
        '       NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA.O' +
        'SEBA_ID)) as NOSILEC_ID,'
      '       nvl(GOST.DRZAVA_ID,1) as DRZAVA_ID,'
      
        '       PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_' +
        'PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '       PP.VRSTA_STORITVE, PP.STORITEV_ID, decode(PP.VRSTA_STORIT' +
        'VE,3, 0, 2) as PR, PP.SESTAVLJENA, PP.CENIK_AI,'
      
        '       PP.NAZIV_STOR, PP.TARIFA_ID, PP.DAVEK_PROC, PP.OBLIKA_STO' +
        'RITVE, PP.VALUTA_ID,'
      
        '       decode(PP.CENA_SIT, 0, PP.CENA_VLT/nvl(T.TECAJ,1), PP.CEN' +
        'A_SIT) CENA,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT/nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE.P' +
        'RIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID) as STR_MESTO_ID,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0) as SESTAVLJENA,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0) as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_P' +
        'ROC,nvl(PREMESTITEV.OBLIKA_STORITVE,0) OBLIKA_STORITVE,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, SINT_PRIJAVE' +
        '.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, SINT_PRIJAVE.OBRAT' +
        '_ID, PREMESTITEV.OSEBA_ID),'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0),'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0),'
      
        '       STORITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,nvl(PRE' +
        'MESTITEV.OBLIKA_STORITVE,0),'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      'union'
      
        'select OBRACUN.OBRAT_ID, OBRACUN.DATUM, PREMESTITEV.PRIJAVA_ID, ' +
        'prijava.PROSTOR_ID as PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, PREMESTITEV.OBRAT_' +
        'ID, PREMESTITEV.OSEBA_ID) as STR_MESTO_ID,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0) as SESTAVLJENA,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0) as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR, TARIFA.TARIFA_ID, TARIFA.DAVEK' +
        '_PROC, nvl(PREMESTITEV.OBLIKA_STORITVE,0) OBLIKA_STORITVE,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      'from OBRACUN, PREMESTITEV, premestitev PRIJAVA, STORITEV, TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID and'
      
        '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) an' +
        'd'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      #9'  prijava.vrsta_storitve=3 and prijava.STATUS='#39'A'#39' and'
      '      premestitev.obrat_id=prijava.obrat_id and'
      '      premestitev.prijava_id=prijava.prijava_id and'
      '      premestitev.prijavljen<>prijava.prijavljen and'
      '      PREMESTITEV.NAC_OBR_STORITEV = 1 and'
      
        '      ( ((PREMESTITEV.VRSTA_STORITVE=4 OR PREMESTITEV.OBLIKA_STO' +
        'RITVE=1) AND (PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.CENA_VLT<>0' +
        ') AND Trunc(PREMESTITEV.DAT_ZAC)<>Trunc(PREMESTITEV.DAT_KON) ) O' +
        'R'
      
        '        (PREMESTITEV.VRSTA_STORITVE>4 AND (PREMESTITEV.KOLICINA*' +
        'PREMESTITEV.CENA_SIT<>0 or PREMESTITEV.KOLICINA*PREMESTITEV.CENA' +
        '_VLT<>0) ) ) and'
      #9'  PREMESTITEV.IZPIS_DANE = 0 and'
      '      PREMESTITEV.PRIJAVLJEN='#39'D'#39' and'
      '      PREMESTITEV.RACUN_ID_PLACILO is null and'
      '      PREMESTITEV.RACUN_ZAP_PLACILO is null and'
      '      PREMESTITEV.OBRAT_ID=OBRACUN.OBRAT_ID and'
      '      OBRACUN.DATUM = :DoDat and'
      #9'  OBRACUN.OBRAT_ID=:Obrat'
      
        'group by OBRACUN.OBRAT_ID, OBRACUN.DATUM, PREMESTITEV.PRIJAVA_ID' +
        ', prijava.PROSTOR_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, PREMESTITEV.OBRAT_' +
        'ID, PREMESTITEV.OSEBA_ID),'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,1,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,1,0),'
      '                                         0),'
      '       decode(PREMESTITEV.VRSTA_STORITVE,3,PREMESTITEV.CENIK_AI,'
      
        '                                         4,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         5,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         6,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      
        '                                         9,decode(STORITEV.STS_A' +
        'KT,1,PREMESTITEV.CENIK_AI,0),'
      '                                         0),'
      
        '       STORITEV.NAZIV, TARIFA.TARIFA_ID, TARIFA.DAVEK_PROC, nvl(' +
        'PREMESTITEV.OBLIKA_STORITVE,0),'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR, PRIJAVA, GOST, REZERVACIJA, POGODBA'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID(+)'
      '  and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID(+)'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID(+)'
      '  and PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      
        'group by PP.OBRAT_ID, PP.DATUM, nvl(TIP_PROSTOR.KATEGORIJA_ID,1)' +
        ', PP.STR_MESTO_ID,'
      '         PP.PRIJAVA_ID,'
      '         PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      
        '         NVL(POGODBA.OSEBA_ID,NVL(REZERVACIJA.NOSILEC_ID,PRIJAVA' +
        '.OSEBA_ID)), nvl(GOST.DRZAVA_ID,1),'
      
        '         PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TI' +
        'P_PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.SESTAVLJENA, PP.C' +
        'ENIK_AI,'
      
        '         PP.NAZIV_STOR,PP.TARIFA_ID,PP.DAVEK_PROC,PP.OBLIKA_STOR' +
        'ITVE,PP.VALUTA_ID,'
      
        '         decode(PP.CENA_SIT, 0, PP.CENA_VLT/nvl(T.TECAJ,1), PP.C' +
        'ENA_SIT)'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZ' +
        'AVA_ID,'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_ID,'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        ' decode(RACUN_STORITVE.VRSTA_STORITVE,3, 1, 2) as PR,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,4,0,decode(STORI' +
        'TEV.STS_AKT,1,1,0)) as SESTAVLJENA,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.CEN' +
        'IK_AI,4,0,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ' as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0) OBLIKA' +
        '_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, (RACUN' +
        '_STORITVE.CENA_SIT/239.64), RACUN_STORITVE.CENA_SIT) CENA,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, R' +
        'ACUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64),'
      
        #9'                                                           RACU' +
        'N_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)) as ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,4,0,decode(STORI' +
        'TEV.STS_AKT,1,1,0)),'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.CEN' +
        'IK_AI, 4,0,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ','
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, (RACUN' +
        '_STORITVE.CENA_SIT/239.64), RACUN_STORITVE.CENA_SIT)'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROSTO' +
        'R.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID) as STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1) as DRZ' +
        'AVA_ID,'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_ID,'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        ' decode(RACUN_STORITVE.VRSTA_STORITVE,3, 1, 2) as PR,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,4,0,decode(STORI' +
        'TEV.STS_AKT,1,1,0)) as SESTAVLJENA,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.CEN' +
        'IK_AI, 4,0,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ' as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0) OBLIKA' +
        '_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, (RACUN' +
        '_STORITVE.CENA_SIT/239.64), RACUN_STORITVE.CENA_SIT) CENA,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, RA' +
        'CUN_STORITVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64),'
      
        '                                                              RA' +
        'CUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)) as ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,PROSTOR' +
        ',TIP_PROSTOR'
      'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID(+)'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+)'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+)'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, nvl(TIP_PROS' +
        'TOR.KATEGORIJA_ID,1),'
      
        '       decode(nvl(RACUN_STORITVE.STR_MESTO_ID,0),0, SINT_PRIJAVE' +
        '.OBRAT_ID, RACUN_STORITVE.STR_MESTO_ID),'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, nvl(RACUN_STORITVE.DRZAVA_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       nvl(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,1,4,0,decode(STORI' +
        'TEV.STS_AKT,1,1,0)),'
      
        '       decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE.CEN' +
        'IK_AI, 4,0,'
      
        #9'          decode(STORITEV.STS_AKT,1,RACUN_STORITVE.CENIK_AI,0))' +
        ','
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,nvl(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       decode(sign(to_char(DATUM_RACUNA,'#39'yyyy'#39')-2007),-1, (RACUN' +
        '_STORITVE.CENA_SIT/239.64), RACUN_STORITVE.CENA_SIT)'
      ')'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_I' +
        'D, KUHINJA_ID_K, KUHINJA_ID_V,'
      '         PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '         TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      '         TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, VALUTA_ID, CENA'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0')
    Left = 796
    Top = 178
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object sqlD_P_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,'
      
        '       CENIK_SEST.KOLICINA, CENIK_SESTAV_VR.CENA as CENA, SkupCe' +
        'na.CENA as C_SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CENIK_SESTA' +
        'V_VR.CENA), :VrPaket / SkupCena.CNT),'
      
        '                                ((CENIK_SESTAV_VR.CENA*CENIK_SES' +
        'T.KOLICINA) * :VrPaket / SkupCena.CENA) / CENIK_SEST.KOLICINA) a' +
        's C_ZA_VPIS'
      'from CENIK, CENIK_SEST, CENIK_SESTAV_VR, STORITEV,'
      
        '    (select CENIK_SESTAV_VR.VALUTA_ID, sum(CENIK_SEST.KOLICINA) ' +
        'CNT,'
      
        '            sum(CENIK_SESTAV_VR.CENA*CENIK_SEST.KOLICINA) as CEN' +
        'A'
      '     from CENIK, CENIK_SEST, CENIK_SESTAV_VR, STORITEV'
      '     where (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '       and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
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
      '  and (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and CENIK_SEST.SES_CENIK_AI =  CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1)'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      '')
    Left = 558
    Top = 180
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'Tar_id'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Oblika'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Val_id'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlZ_P_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,'
      
        '       CENIK_SEST.KOLICINA, CS.CENA as CENA, SkupCena.CENA as C_' +
        'SESTAVIN,'
      
        '       decode(SkupCena.CENA, 0, decode(:VrPaket, 0, (CS.CENA), :' +
        'VrPaket / SkupCena.CNT),'
      
        '                                ((CS.CENA*CENIK_SEST.KOLICINA) *' +
        ' :VrPaket / SkupCena.CENA) / CENIK_SEST.KOLICINA) as C_ZA_VPIS'
      'from CENIK, CENIK_SEST, STORITEV, CENIK C, CENIK_VR CS,'
      '    (select CS.VALUTA_ID, sum(CENIK_SEST.KOLICINA) CNT,'
      '            sum(CS.CENA*CENIK_SEST.KOLICINA) as CENA'
      '     from CENIK, CENIK_SEST, STORITEV, CENIK C,CENIK_VR CS'
      '     where CS.SES_CENIK_AI = C.CENIK_AI'
      '       and C.POGODBA_ID = CENIK.POGODBA_ID'
      '       and C.OBRAT_ID = CENIK.OBRAT_ID'
      '       and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '       and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '       and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '       and (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '       and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '       and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '       and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1' +
        ')'
      '       and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '       and CENIK.CENIK_AI = :C_AI'
      '     group by CS.VALUTA_ID'
      #9') SkupCena'
      'where CS.SES_CENIK_AI = C.CENIK_AI'
      '  and CS.VALUTA_ID = :Val_id'
      '  and CS.VALUTA_ID = SkupCena.VALUTA_ID'
      '  and C.POGODBA_ID = CENIK.POGODBA_ID'
      '  and C.OBRAT_ID = CENIK.OBRAT_ID'
      '  and C.VRSTA_STORITVE = CENIK_SEST.VRSTA_STORITVE'
      '  and C.STORITEV_ID = CENIK_SEST.STORITEV_ID'
      '  and C.DAT_VELJ_OD = CENIK.DAT_VELJ_OD'
      '  and (STORITEV.TARIFA_ID = :Tar_id OR 0 = :Tar_id)'
      '  and CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and (CENIK_SEST.OBLIKA_STORITVE = :Oblika or :Oblika = -1)'
      '  and CENIK_SEST.CENIK_AI =CENIK.CENIK_AI'
      '  and CENIK.CENIK_AI = :C_AI'
      '')
    Left = 486
    Top = 182
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'Tar_id'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Oblika'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Val_id'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlUpdateAktivni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'update PREMESTITEV set STATUS = case when DAT_ZAC < :DatumDoMinu' +
        'sEna AND DAT_KON <= :DatumDoMinusEna then '#39'N'#39
      
        '                                     when DAT_ZAC >= :DatumDo th' +
        'en '#39'B'#39
      '                                     else '#39'A'#39' end'
      'where VRSTA_STORITVE in (3,4)'
      '  and PRIJAVLJEN = '#39'D'#39
      '  and OBRAT_ID = :Obrat'
      '  and DAT_KON >= :DatumOd'
      '  and DAT_ZAC <= :DatumDo')
    Left = 592
    Top = 24
    ParamData = <
      item
        Name = 'DATUMDOMINUSENA'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end>
  end
  object sql_APS_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      '  SELECT OBRAT_ID,'
      '         PROSTOR_ID,'
      '         TIP_PROSTOR_ID,'
      '         KATEGORIJA,'
      '         DRZAVA_ID,'
      '         TIP_GOST_ID,'
      '         TIP_PROGRAM_ID,'
      '         TIP_PK_ID,'
      '         SKUPINA_ID,'
      '         PARTNER_ID,'
      '         DNZ_DZ,'
      
        '         coalesce(TIP_PLACILO_ID, case when DNZ_DZ=0 then :Got e' +
        'lse :NeGot end) as TIP_PLACILO_ID,'
      '         RACUN_ID,'
      '         RACUN_ZAP,'
      '         PRIJAVA_ID,'
      '         POPUST_ODS,'
      '         NOSILEC_ID,'
      '         DATUM_RACUNA,'
      '         DATUM,'
      '         STR_MESTO_ID,'
      '         VRSTA_STORITVE,'
      '         STORITEV_ID,'
      '         CENIK_AI,'
      '         TARIFA_ID,'
      '         DAVEK_PROC,'
      '         OBLIKA_STORITVE,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then 1.0 else (PLA' +
        'CILO / PLACILO_ALL) end AS FAKTOR,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then KOLICINA else' +
        ' KOLICINA * (PLACILO / PLACILO_ALL) end AS KOLICINA,'
      '         CENA_SIT,'
      '         CENA_VLT,'
      '         CENA_ORG,'
      '         VALUTA_ID,'
      '         BON_ID,'
      '         KUHINJA_ID,'
      '         KUHINJA_ID_K,'
      '         KUHINJA_ID_V,'
      '         VEZA_ID,'
      '         IZPIS_DANE,'
      '         HK_RACUN_ID,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then case when coa' +
        'lesce(PLACILO, 0)=0 then ZNESEK else PLACILO end else ZNESEK * (' +
        'PLACILO / PLACILO_ALL) end AS ZNESEK,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then POPUST else P' +
        'OPUST * (PLACILO / PLACILO_ALL) end AS POPUST,'
      '         coalesce(VALUTA_PLAC, 978) AS VALUTA_PLAC,'
      '         coalesce(TECAJ, 1) AS TECAJ,'
      '         case when VRSTA_STORITVE=3'
      
        '              then ST_SOB * case when coalesce(ST_NOCI, 0)=0 the' +
        'n 1'
      
        '                            else case when coalesce(PLACILO_ALL,' +
        ' 0)=0 then KOLICINA else KOLICINA * (PLACILO / PLACILO_ALL) end ' +
        '/ ST_NOCI'
      '                            end'
      '              else 0 end AS ST_SOB,'
      '         VRSTA_REKLAME,'
      '         STR_MESTO,'
      '         LIKVIDATOR,'
      '         STAT_NALOG,'
      '         0.0 AS POPUST_INT'
      '    FROM ('
      '          SELECT RACUNI.OBRAT_ID,'
      
        '                 coalesce(PROSTOR.PROSTOR_ID,RACUNI.PROSTOR_ID) ' +
        'as PROSTOR_ID,'
      
        '                 coalesce(PROSTOR.TIP_PROSTOR_ID, 0) AS TIP_PROS' +
        'TOR_ID,'
      
        '                 coalesce(TIP_PROSTOR.KATEGORIJA_ID, 0) AS KATEG' +
        'ORIJA,'
      
        '                 coalesce(RACUN_STORITVE.DRZAVA_ID, 1) AS DRZAVA' +
        '_ID,'
      '                 RACUN_STORITVE.TIP_GOST_ID,'
      '                 RACUN_STORITVE.TIP_PROGRAM_ID,'
      '                 RACUN_STORITVE.TIP_PK_ID,'
      '                 coalesce(RACUNI.SKUPINA_ID, 0) AS SKUPINA_ID,'
      
        '                 coalesce(RACUNI_PLACILA.PARTNER_ID,RACUNI.PARTN' +
        'ER_ID, 0) AS PARTNER_ID,'
      
        '                 case when RACUN_STORITVE.TIP_PLACILO_ID=1 or co' +
        'alesce(RACUNI.DAVCNAST, '#39#39')<>'#39#39' then 1.0 else 0.0 end AS DNZ_DZ,'
      '                 RACUNI_PLACILA.TIP_PLACILO_ID,'
      '                 RACUN_STORITVE.RACUN_ID,'
      '                 RACUN_STORITVE.RACUN_ZAP,'
      '                 RACUN_STORITVE.PRIJAVA_ID,'
      
        '                 case when RACUN_STORITVE.VRSTA_STORITVE=3 or RA' +
        'CUN_STORITVE.IZPIS_DANE=1 then PR.POPUST_ODS else 0 end POPUST_O' +
        'DS,'
      '                 RACUNI.NOSILEC_ID,'
      '                 RACUNI.DATUM_RACUNA,'
      '                 RACUN_STORITVE.DATUM,'
      '                 RACUN_STORITVE.STR_MESTO_ID,'
      '                 RACUN_STORITVE.VRSTA_STORITVE,'
      '                 RACUN_STORITVE.STORITEV_ID,'
      '                 RACUN_STORITVE.CENIK_AI,'
      '                 RACUN_STORITVE.TARIFA_ID,'
      '                 RACUN_STORITVE.DAVEK_PROC,'
      '                 RACUN_STORITVE.OBLIKA_STORITVE,'
      '                 RACUN_STORITVE.KOLICINA,'
      '                 RACUN_STORITVE.CENA_SIT,'
      '                 RACUN_STORITVE.CENA_VLT,'
      '                 RACUN_STORITVE.CENA_ORG,'
      '                 RACUN_STORITVE.VALUTA_ID,'
      '                 RACUN_STORITVE.BON_ID,'
      '                 RACUN_STORITVE.KUHINJA_ID,'
      '                 RACUN_STORITVE.KUHINJA_ID_K,'
      '                 RACUN_STORITVE.KUHINJA_ID_V,'
      '                 RACUN_STORITVE.VEZA_ID,'
      '                 RACUN_STORITVE.IZPIS_DANE,'
      '                 RACUN_STORITVE.HK_RACUN_ID,'
      
        '                 (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_' +
        'SIT) AS Znesek,'
      '                 (RACUN_STORITVE.VREDNOST_POPUSTA) AS Popust,'
      '                 RACUNI_PLACILA.ZNESEK AS Placilo,'
      '                 RACUNI_PLACILA.VALUTA_ID AS VALUTA_PLAC,'
      
        '                 case when coalesce(RACUNI_PLACILA.TECAJ, 0)=0 t' +
        'hen RACUNI_PLACILA.DEVIZNI_ZNESEK / RACUNI_PLACILA.ZNESEK else R' +
        'ACUNI_PLACILA.TECAJ end AS TECAJ,'
      '                 PL.PLACILO_ALL AS PLACILO_ALL,'
      '                 RSOB.ST_NOCI,'
      '                 RSOB.ST_SOB,'
      '                 RACUNI_PLACILA.VRSTA_REKLAME,'
      '                 RACUNI_PLACILA.STR_MESTO,'
      '                 RACUNI_PLACILA.LIKVIDATOR,'
      '                 RACUNI_PLACILA.STAT_NALOG'
      '            FROM RACUNI'
      
        '                 inner join RACUN_STORITVE on RACUNI.RACUN_ID = ' +
        'RACUN_STORITVE.RACUN_ID'
      
        '                                          AND RACUNI.RACUN_ZAP =' +
        ' RACUN_STORITVE.RACUN_ZAP'
      
        '                 left outer join RACUNI_PLACILA on RACUNI.RACUN_' +
        'ID = RACUNI_PLACILA.RACUN_ID'
      
        '                                               AND RACUNI.RACUN_' +
        'ZAP = RACUNI_PLACILA.RACUN_ZAP'
      
        '                 left outer join PREMESTITEV PR on PR.PRIJAVA_ID' +
        ' = RACUN_STORITVE.PRIJAVA_ID'
      
        '                                               and PR.DAT_ZAC = ' +
        'RACUN_STORITVE.DATUM'
      
        '                                               and PR.DAT_ZAC <>' +
        ' PR.DAT_KON'
      
        '                                               and PR.VRSTA_STOR' +
        'ITVE = 3'
      
        '                 left outer join PROSTOR on coalesce(PR.OBRAT_ID' +
        ',RACUNI.OBRAT_ID) = PROSTOR.OBRAT_ID'
      
        '                                        AND coalesce(PR.PROSTOR_' +
        'ID,RACUNI.PROSTOR_ID) = PROSTOR.PROSTOR_ID'
      
        '                 left outer join TIP_PROSTOR on PROSTOR.VRSTA_PR' +
        'OSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                                            AND PROSTOR.TIP_PROS' +
        'TOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '                 left outer join (SELECT RACUNI_PLACILA.RACUN_ID' +
        ','
      
        '                                         RACUNI_PLACILA.RACUN_ZA' +
        'P,'
      
        '                                         SUM (coalesce(RACUNI_PL' +
        'ACILA.ZNESEK, 0)) AS PLACILO_ALL'
      '                                    FROM RACUNI_PLACILA'
      
        '                                GROUP BY RACUNI_PLACILA.RACUN_ID' +
        ', RACUNI_PLACILA.RACUN_ZAP) PL on RACUNI.RACUN_ID = PL.RACUN_ID'
      
        '                                                                ' +
        '                              AND RACUNI.RACUN_ZAP = PL.RACUN_ZA' +
        'P'
      '                 left outer join (SELECT RACUNI.RACUN_ID,'
      '                                         RACUNI.RACUN_ZAP,'
      
        '                                         (RACUNI.DATUM_DO - RACU' +
        'NI.DATUM_OD) * A.GOSTOV AS ST_NOCI,'
      
        '                                         (RACUNI.DATUM_DO - RACU' +
        'NI.DATUM_OD) * A.SOB AS ST_SOB'
      '                                    FROM RACUNI,'
      '                                         (  SELECT RACUN_ID,'
      
        '                                                   COUNT (PRIJAV' +
        'A_ID)              GOSTOV,'
      
        '                                                   COUNT (DISTIN' +
        'CT PROSTOR_ID)     SOB'
      
        '                                              FROM (SELECT P.RAC' +
        'UN_ID,'
      
        '                                                           P.PRI' +
        'JAVA_ID,'
      
        '                                                           coale' +
        'sce(PREMESTITEV.PROSTOR_ID, 0)    PROSTOR_ID'
      
        '                                                      FROM (SELE' +
        'CT DISTINCT RACUN_ID, PRIJAVA_ID'
      
        '                                                              FR' +
        'OM RACUNI'
      
        '                                                            UNIO' +
        'N'
      
        '                                                            SELE' +
        'CT RACUN_PRIJAVE.RACUN_ID,'
      
        '                                                                ' +
        '   RACUN_PRIJAVE.PRIJAVA_ID'
      
        '                                                              FR' +
        'OM RACUN_PRIJAVE) P'
      
        '                                                           left ' +
        'outer join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = P.PRIJAVA_ID'
      
        '                                                                ' +
        '                      AND PREMESTITEV.VRSTA_STORITVE = 3'
      
        '                                                                ' +
        '                      AND PREMESTITEV.STATUS = '#39'A'#39
      '                                                     ) A1'
      '                                          GROUP BY RACUN_ID) A'
      
        '                                   WHERE     RACUNI.RACUN_ID = A' +
        '.RACUN_ID'
      
        '                                         AND RACUNI.OBRAT_ID >= ' +
        ':ObratOd'
      
        '                                         AND RACUNI.OBRAT_ID <= ' +
        ':ObratDo'
      
        '                                         AND RACUNI.DATUM_RACUNA' +
        ' >= :DatumOd'
      
        '                                         AND RACUNI.DATUM_RACUNA' +
        ' <= :DatumDo'
      
        '                                         AND RACUNI.STATUS BETWE' +
        'EN 1 AND 2) RSOB on RACUNI.RACUN_ID = RSOB.RACUN_ID'
      
        '                                                                ' +
        '                AND RACUNI.RACUN_ZAP = RSOB.RACUN_ZAP'
      '           WHERE'
      '                  RACUNI.OBRAT_ID >= :ObratOd'
      '                 AND RACUNI.OBRAT_ID <= :ObratDo'
      '                 AND RACUNI.DATUM_RACUNA >= :DatumOd'
      '                 AND RACUNI.DATUM_RACUNA <= :DatumDo'
      '                 AND RACUNI.STATUS BETWEEN 1 AND 2'
      '                 ) RR'
      'ORDER BY OBRAT_ID,'
      '         PROSTOR_ID,'
      '         KATEGORIJA,'
      '         TIP_PLACILO_ID,'
      '         VRSTA_STORITVE,'
      '         STORITEV_ID,'
      '         TARIFA_ID,'
      '         DAVEK_PROC,'
      '         OBLIKA_STORITVE')
    Left = 688
    Top = 496
    ParamData = <
      item
        Name = 'GOT'
        ParamType = ptInput
      end
      item
        Name = 'NEGOT'
        ParamType = ptInput
      end
      item
        Name = 'OBRATOD'
        ParamType = ptInput
      end
      item
        Name = 'OBRATDO'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertSintKapacitete: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'insert into SINT_KAPACITETE (OBRAT_ID, DATUM, KATEGORIJA_ID, TIP' +
        '_PROSTOR_ID, PROSTOR_ID, ZASEDENA, BLOKIRANA, NEUPORABNA, ZAPRTA' +
        ','
      
        '                             BLOKIRNA_OD, BLOKIRAN_DO, OPOMBA_BL' +
        'OKIRANA, OSEBA_BLOKIRANA,'
      
        '                             NEUPORABNA_OD, NEUPORABAN_DO, OPOMB' +
        'A_NEUPORABNA, OSEBA_NEUPORABNA)'
      '('
      'select P.OBRAT_ID, P.DATUM,'
      '       TP.KATEGORIJA_ID,'
      '       P.TIP_PROSTOR_ID, P.PROSTOR_ID,'
      '       I.ZASEDENO as Zasedena,'
      
        '       case when BS.PROSTOR_ID is null then 0 else 1 end Blokira' +
        'na,'
      
        '       case when P.DATUM between P.DAT_NEUPORAB_OD and P.DAT_NEU' +
        'PORAB_DO-1 then 1 else 0 end Neuporabna,'
      
        '--       case when I.PROSTOR_ID is null then 1 else 0 end Neupor' +
        'abna,'
      '       case when OZ.OBRAT_ID is null then 0 else 1 end Zaprta,'
      '       BS.DATUM_ZAC as BLOKIRNA_OD,'
      '       BS.DATUM_KON as BLOKIRAN_DO,'
      '       BS.OPOMBA as OPOMBA_BLOKIRANA,'
      '       BS.OSEBA_ID as OSEBA_BLOKIRANA,'
      
        '       case when P.DATUM between P.DAT_NEUPORAB_OD and P.DAT_NEU' +
        'PORAB_DO-1 then P.DAT_NEUPORAB_OD end as NEUPORABNA_OD,'
      
        '       case when P.DATUM between P.DAT_NEUPORAB_OD and P.DAT_NEU' +
        'PORAB_DO-1 then P.DAT_NEUPORAB_DO end as NEUPORABAN_DO,'
      
        '       case when P.DATUM between P.DAT_NEUPORAB_OD and P.DAT_NEU' +
        'PORAB_DO-1 then P.OPOMBA end as OPOMBA_NEUPORABNA,'
      
        '       case when P.DATUM between P.DAT_NEUPORAB_OD and P.DAT_NEU' +
        'PORAB_DO-1 then P.OSEBA_ID end as OSEBA_NEUPORABNA'
      'from ('
      'select D.DATUM,'
      '       P.OBRAT_ID,'
      '       P.TIP_PROSTOR_ID, P.PROSTOR_ID,'
      
        '       P.DAT_NEUPORAB_OD, P.DAT_NEUPORAB_DO, P.OPOMBA, P.OSEBA_I' +
        'D'
      'from DATUM D, PROSTOR P'
      'where P.VRSTA_PROSTORA = 0'
      '  and D.DATUM between :DatumOd and :DatumDo'
      '  and P.OBRAT_ID between :ObratOd and :ObratDo'
      ') P'
      '  inner join TIP_PROSTOR TP on TP.VRSTA_PROSTORA = 0'
      
        '                           and TP.TIP_PROSTOR_ID = P.TIP_PROSTOR' +
        '_ID'
      '  left outer join INVERTI I on I.OBRAT_ID = P.OBRAT_ID'
      
        '                              and I.TIP_PROSTOR_ID = P.TIP_PROST' +
        'OR_ID'
      '                              and I.PROSTOR_ID = P.PROSTOR_ID'
      '                              and I.DATUM = P.DATUM'
      
        '  left outer join BLOKIRANE_SOBE BS on BS.OBRAT_ID = P.OBRAT_ID ' +
        'and BS.PROSTOR_ID = P.PROSTOR_ID'
      
        '                                   and BS.TIP_PROSTOR_ID = P.TIP' +
        '_PROSTOR_ID'
      
        '                                   and BS.PROSTOR_ID = P.PROSTOR' +
        '_ID'
      '                                   and BS.OBLIKA = 1'
      
        '                                   and P.DATUM between BS.DATUM_' +
        'ZAC and BS.DATUM_KON-1'
      '  left outer join OBRAT_ZAPRT OZ on OZ.OBRAT_ID = P.OBRAT_ID'
      
        '                                and P.DATUM between OZ.ZAPRTO_OD' +
        ' and OZ.ZAPRTO_DO'
      ')')
    Left = 382
    Top = 632
    ParamData = <
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'OBRATOD'
        ParamType = ptInput
      end
      item
        Name = 'OBRATDO'
        ParamType = ptInput
      end>
  end
  object sql_APS_osn_mssql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      '  SELECT OBRAT_ID,'
      '         PROSTOR_ID,'
      '         TIP_PROSTOR_ID,'
      '         KATEGORIJA,'
      '         DRZAVA_ID,'
      '         TIP_GOST_ID,'
      '         TIP_PROGRAM_ID,'
      '         TIP_PK_ID,'
      '         SKUPINA_ID,'
      '         PARTNER_ID,'
      '         DNZ_DZ,'
      
        '         coalesce(TIP_PLACILO_ID, case when DNZ_DZ=0 then :Got e' +
        'lse :NeGot end) as TIP_PLACILO_ID,'
      '         RACUN_ID,'
      '         RACUN_ZAP,'
      '         PRIJAVA_ID,'
      '         POPUST_ODS,'
      '         NOSILEC_ID,'
      '         DATUM_RACUNA,'
      '         DATUM,'
      '         STR_MESTO_ID,'
      '         VRSTA_STORITVE,'
      '         STORITEV_ID,'
      '         CENIK_AI,'
      '         TARIFA_ID,'
      '         DAVEK_PROC,'
      '         OBLIKA_STORITVE,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then 1.0 else (PLA' +
        'CILO / PLACILO_ALL) end AS FAKTOR,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then KOLICINA else' +
        ' KOLICINA * (PLACILO / PLACILO_ALL) end AS KOLICINA,'
      '         CENA_SIT,'
      '         CENA_VLT,'
      '         CENA_ORG,'
      '         VALUTA_ID,'
      '         BON_ID,'
      '         KUHINJA_ID,'
      '         KUHINJA_ID_K,'
      '         KUHINJA_ID_V,'
      '         VEZA_ID,'
      '         IZPIS_DANE,'
      '         HK_RACUN_ID,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then case when coa' +
        'lesce(PLACILO, 0)=0 then ZNESEK else PLACILO end else ZNESEK * (' +
        'PLACILO / PLACILO_ALL) end AS ZNESEK,'
      
        '         case when coalesce(PLACILO_ALL, 0)=0 then POPUST else P' +
        'OPUST * (PLACILO / PLACILO_ALL) end AS POPUST,'
      '         coalesce(VALUTA_PLAC, 978) AS VALUTA_PLAC,'
      '         coalesce(TECAJ, 1) AS TECAJ,'
      '         case when VRSTA_STORITVE=3'
      
        '              then ST_SOB * case when coalesce(ST_NOCI, 0)=0 the' +
        'n 1'
      
        '                            else case when coalesce(PLACILO_ALL,' +
        ' 0)=0 then KOLICINA else KOLICINA * (PLACILO / PLACILO_ALL) end ' +
        '/ ST_NOCI'
      '                            end'
      '              else 0 end AS ST_SOB,'
      '         VRSTA_REKLAME,'
      '         STR_MESTO,'
      '         LIKVIDATOR,'
      '         STAT_NALOG,'
      '         0.0 AS POPUST_INT'
      '    FROM ('
      '          SELECT RACUNI.OBRAT_ID,'
      
        '                 coalesce(PROSTOR.PROSTOR_ID,RACUNI.PROSTOR_ID) ' +
        'as PROSTOR_ID,'
      
        '                 coalesce(PROSTOR.TIP_PROSTOR_ID, 0) AS TIP_PROS' +
        'TOR_ID,'
      
        '                 coalesce(TIP_PROSTOR.KATEGORIJA_ID, 0) AS KATEG' +
        'ORIJA,'
      
        '                 coalesce(RACUN_STORITVE.DRZAVA_ID, 1) AS DRZAVA' +
        '_ID,'
      '                 RACUN_STORITVE.TIP_GOST_ID,'
      '                 RACUN_STORITVE.TIP_PROGRAM_ID,'
      '                 RACUN_STORITVE.TIP_PK_ID,'
      '                 coalesce(RACUNI.SKUPINA_ID, 0) AS SKUPINA_ID,'
      
        '                 coalesce(RACUNI_PLACILA.PARTNER_ID,RACUNI.PARTN' +
        'ER_ID, 0) AS PARTNER_ID,'
      
        '                 case when RACUN_STORITVE.TIP_PLACILO_ID=1 or co' +
        'alesce(RACUNI.DAVCNAST, '#39#39')<>'#39#39' then 1.0 else 0.0 end AS DNZ_DZ,'
      '                 RACUNI_PLACILA.TIP_PLACILO_ID,'
      '                 RACUN_STORITVE.RACUN_ID,'
      '                 RACUN_STORITVE.RACUN_ZAP,'
      '                 RACUN_STORITVE.PRIJAVA_ID,'
      
        '                 case when RACUN_STORITVE.VRSTA_STORITVE=3 or RA' +
        'CUN_STORITVE.IZPIS_DANE=1 then PR.POPUST_ODS else 0 end POPUST_O' +
        'DS,'
      '                 RACUNI.NOSILEC_ID,'
      '                 RACUNI.DATUM_RACUNA,'
      '                 RACUN_STORITVE.DATUM,'
      '                 RACUN_STORITVE.STR_MESTO_ID,'
      '                 RACUN_STORITVE.VRSTA_STORITVE,'
      '                 RACUN_STORITVE.STORITEV_ID,'
      '                 RACUN_STORITVE.CENIK_AI,'
      '                 RACUN_STORITVE.TARIFA_ID,'
      '                 RACUN_STORITVE.DAVEK_PROC,'
      '                 RACUN_STORITVE.OBLIKA_STORITVE,'
      '                 RACUN_STORITVE.KOLICINA,'
      '                 RACUN_STORITVE.CENA_SIT,'
      '                 RACUN_STORITVE.CENA_VLT,'
      '                 RACUN_STORITVE.CENA_ORG,'
      '                 RACUN_STORITVE.VALUTA_ID,'
      '                 RACUN_STORITVE.BON_ID,'
      '                 RACUN_STORITVE.KUHINJA_ID,'
      '                 RACUN_STORITVE.KUHINJA_ID_K,'
      '                 RACUN_STORITVE.KUHINJA_ID_V,'
      '                 RACUN_STORITVE.VEZA_ID,'
      '                 RACUN_STORITVE.IZPIS_DANE,'
      '                 RACUN_STORITVE.HK_RACUN_ID,'
      
        '                 (RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_' +
        'SIT) AS Znesek,'
      '                 (RACUN_STORITVE.VREDNOST_POPUSTA) AS Popust,'
      '                 RACUNI_PLACILA.ZNESEK AS Placilo,'
      '                 RACUNI_PLACILA.VALUTA_ID AS VALUTA_PLAC,'
      
        '                 case when coalesce(RACUNI_PLACILA.TECAJ, 0)=0 t' +
        'hen RACUNI_PLACILA.DEVIZNI_ZNESEK / RACUNI_PLACILA.ZNESEK else R' +
        'ACUNI_PLACILA.TECAJ end AS TECAJ,'
      '                 PL.PLACILO_ALL AS PLACILO_ALL,'
      '                 RSOB.ST_NOCI,'
      '                 RSOB.ST_SOB,'
      '                 RACUNI_PLACILA.VRSTA_REKLAME,'
      '                 RACUNI_PLACILA.STR_MESTO,'
      '                 RACUNI_PLACILA.LIKVIDATOR,'
      '                 RACUNI_PLACILA.STAT_NALOG'
      '            FROM RACUNI'
      
        '                 inner join RACUN_STORITVE on RACUNI.RACUN_ID = ' +
        'RACUN_STORITVE.RACUN_ID'
      
        '                                          AND RACUNI.RACUN_ZAP =' +
        ' RACUN_STORITVE.RACUN_ZAP'
      
        '                 left outer join RACUNI_PLACILA on RACUNI.RACUN_' +
        'ID = RACUNI_PLACILA.RACUN_ID'
      
        '                                               AND RACUNI.RACUN_' +
        'ZAP = RACUNI_PLACILA.RACUN_ZAP'
      
        '                 left outer join PREMESTITEV PR on PR.PRIJAVA_ID' +
        ' = RACUN_STORITVE.PRIJAVA_ID'
      
        '                                               and PR.DAT_ZAC = ' +
        'RACUN_STORITVE.DATUM'
      
        '                                               and PR.DAT_ZAC <>' +
        ' PR.DAT_KON'
      
        '                                               and PR.VRSTA_STOR' +
        'ITVE = 3'
      
        '                 left outer join PROSTOR on coalesce(PR.OBRAT_ID' +
        ',RACUNI.OBRAT_ID) = PROSTOR.OBRAT_ID'
      
        '                                        AND coalesce(PR.PROSTOR_' +
        'ID,RACUNI.PROSTOR_ID) = PROSTOR.PROSTOR_ID'
      
        '                 left outer join TIP_PROSTOR on PROSTOR.VRSTA_PR' +
        'OSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      
        '                                            AND PROSTOR.TIP_PROS' +
        'TOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '                 left outer join (SELECT RACUNI_PLACILA.RACUN_ID' +
        ','
      
        '                                         RACUNI_PLACILA.RACUN_ZA' +
        'P,'
      
        '                                         SUM (coalesce(RACUNI_PL' +
        'ACILA.ZNESEK, 0)) AS PLACILO_ALL'
      '                                    FROM RACUNI_PLACILA'
      
        '                                GROUP BY RACUNI_PLACILA.RACUN_ID' +
        ', RACUNI_PLACILA.RACUN_ZAP) PL on RACUNI.RACUN_ID = PL.RACUN_ID'
      
        '                                                                ' +
        '                              AND RACUNI.RACUN_ZAP = PL.RACUN_ZA' +
        'P'
      '                 left outer join (SELECT RACUNI.RACUN_ID,'
      '                                         RACUNI.RACUN_ZAP,'
      
        '                                         DATEDIFF(day,RACUNI.DAT' +
        'UM_OD,RACUNI.DATUM_DO) * A.GOSTOV AS ST_NOCI,'
      
        '                                         DATEDIFF(day,RACUNI.DAT' +
        'UM_OD,RACUNI.DATUM_DO) * A.SOB AS ST_SOB'
      '                                    FROM RACUNI,'
      '                                         (  SELECT RACUN_ID,'
      
        '                                                   COUNT (PRIJAV' +
        'A_ID)              GOSTOV,'
      
        '                                                   COUNT (DISTIN' +
        'CT PROSTOR_ID)     SOB'
      
        '                                              FROM (SELECT P.RAC' +
        'UN_ID,'
      
        '                                                           P.PRI' +
        'JAVA_ID,'
      
        '                                                           coale' +
        'sce(PREMESTITEV.PROSTOR_ID, 0)    PROSTOR_ID'
      
        '                                                      FROM (SELE' +
        'CT DISTINCT RACUN_ID, PRIJAVA_ID'
      
        '                                                              FR' +
        'OM RACUNI'
      
        '                                                            UNIO' +
        'N'
      
        '                                                            SELE' +
        'CT RACUN_PRIJAVE.RACUN_ID,'
      
        '                                                                ' +
        '   RACUN_PRIJAVE.PRIJAVA_ID'
      
        '                                                              FR' +
        'OM RACUN_PRIJAVE) P'
      
        '                                                           left ' +
        'outer join PREMESTITEV on PREMESTITEV.PRIJAVA_ID = P.PRIJAVA_ID'
      
        '                                                                ' +
        '                      AND PREMESTITEV.VRSTA_STORITVE = 3'
      
        '                                                                ' +
        '                      AND PREMESTITEV.STATUS = '#39'A'#39
      '                                                     ) A1'
      '                                          GROUP BY RACUN_ID) A'
      
        '                                   WHERE     RACUNI.RACUN_ID = A' +
        '.RACUN_ID'
      
        '                                         AND RACUNI.OBRAT_ID >= ' +
        ':ObratOd'
      
        '                                         AND RACUNI.OBRAT_ID <= ' +
        ':ObratDo'
      
        '                                         AND RACUNI.DATUM_RACUNA' +
        ' >= :DatumOd'
      
        '                                         AND RACUNI.DATUM_RACUNA' +
        ' <= :DatumDo'
      
        '                                         AND RACUNI.STATUS BETWE' +
        'EN 1 AND 2) RSOB on RACUNI.RACUN_ID = RSOB.RACUN_ID'
      
        '                                                                ' +
        '                AND RACUNI.RACUN_ZAP = RSOB.RACUN_ZAP'
      '           WHERE'
      '                  RACUNI.OBRAT_ID >= :ObratOd'
      '                 AND RACUNI.OBRAT_ID <= :ObratDo'
      '                 AND RACUNI.DATUM_RACUNA >= :DatumOd'
      '                 AND RACUNI.DATUM_RACUNA <= :DatumDo'
      '                 AND RACUNI.STATUS BETWEEN 1 AND 2'
      '                 ) RR'
      'ORDER BY OBRAT_ID,'
      '         PROSTOR_ID,'
      '         KATEGORIJA,'
      '         TIP_PLACILO_ID,'
      '         VRSTA_STORITVE,'
      '         STORITEV_ID,'
      '         TARIFA_ID,'
      '         DAVEK_PROC,'
      '         OBLIKA_STORITVE')
    Left = 784
    Top = 496
    ParamData = <
      item
        Name = 'GOT'
        ParamType = ptInput
      end
      item
        Name = 'NEGOT'
        ParamType = ptInput
      end
      item
        Name = 'OBRATOD'
        ParamType = ptInput
      end
      item
        Name = 'OBRATDO'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end>
  end
  object sql_Anal_AS_mssql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_ID,' +
        ' KUHINJA_ID_K, KUHINJA_ID_V,'
      '       DATUM_KORISTI, PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      
        '       TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, 0.0 HK_RACUN_ID, ' +
        'VALUTA_ID,'
      '       CENA,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      
        'select PP.OBRAT_ID, PP.DATUM, coalesce(TIP_PROSTOR.KATEGORIJA_ID' +
        ',1) KATEGORIJA_ID, PP.STR_MESTO_ID,'
      '       PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '       PP.DATUM_KORISTI, PP.PRIJAVA_ID,'
      
        '       coalesce(POGODBA.OSEBA_ID,coalesce(REZERVACIJA.NOSILEC_ID' +
        ',PRIJAVA.OSEBA_ID)) as NOSILEC_ID,'
      '       coalesce(GOST.DRZAVA_ID,1) as DRZAVA_ID,'
      
        '       PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TIP_' +
        'PK_ID, PRIJAVA.SKUPINA_ID,'
      '       PP.VRSTA_STORITVE, PP.STORITEV_ID,'
      
        '       case when PP.VRSTA_STORITVE=3 then 0.0 else 2.0 end as PR' +
        ', PP.SESTAVLJENA, PP.CENIK_AI,'
      
        '       PP.NAZIV_STOR, PP.TARIFA_ID, PP.DAVEK_PROC, PP.OBLIKA_STO' +
        'RITVE, PP.VALUTA_ID,'
      
        '       case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.TECAJ' +
        ',1) else PP.CENA_SIT end CENA,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.T' +
        'ECAJ,1) else PP.CENA_SIT end * PP.KOL) as ZNES'
      'from ('
      'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM,'
      
        '       CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT), 0, 1) AS D' +
        'ATETIME) DATUM_KORISTI,'
      '       SINT_PRIJAVE.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       case when coalesce(PREMESTITEV.OSEBA_ID,0) = 0 then SINT_' +
        'PRIJAVE.OBRAT_ID else PREMESTITEV.OSEBA_ID end as STR_MESTO_ID,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       case when PREMESTITEV.VRSTA_STORITVE = 3 then 1.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE = 3 then PREMESTITEV' +
        '.CENIK_AI'
      '            when STORITEV.STS_AKT = 1 then PREMESTITEV.CENIK_AI'
      '            else 0.0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,TARIFA.TARIFA_ID,TARIFA.DAVEK_P' +
        'ROC,'
      '       coalesce(PREMESTITEV.OBLIKA_STORITVE,0) OBLIKA_STORITVE,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      
        '       case when PREMESTITEV.VRSTA_STORITVE<=4 or PREMESTITEV.OB' +
        'LIKA_STORITVE = 1'
      
        '            then case when ROUND(CAST(PREMESTITEV.DAT_KON AS FLO' +
        'AT), 0, 1) > ROUND(CAST(OBRACUN.DATUM_URA_DO AS FLOAT), 0, 1)'
      
        #9#9#9#9'         then ROUND(CAST(OBRACUN.DATUM_URA_DO AS FLOAT), 0, ' +
        '1)'
      #9#9#9#9#9'       else ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT), 0, 1)'
      
        #9#9#9#9'         end - ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT), 0, ' +
        '1)'
      
        '            else case when PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_U' +
        'RA_DO then PREMESTITEV.KOLICINA else 0 end end) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, CAST(ROUND(C' +
        'AST(PREMESTITEV.DAT_ZAC AS FLOAT), 0, 1) AS DATETIME), SINT_PRIJ' +
        'AVE.PRIJAVA_ID, SINT_PRIJAVE.PROSTOR_ID,'
      
        '       case when coalesce(PREMESTITEV.OSEBA_ID,0) = 0 then SINT_' +
        'PRIJAVE.OBRAT_ID else PREMESTITEV.OSEBA_ID end,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V,'
      '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID,'
      '       case when PREMESTITEV.VRSTA_STORITVE = 3 then 1.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end,'
      
        '       case when PREMESTITEV.VRSTA_STORITVE = 3 then PREMESTITEV' +
        '.CENIK_AI'
      '            when STORITEV.STS_AKT = 1 then PREMESTITEV.CENIK_AI'
      '            else 0.0 end,'
      
        '       STORITEV.NAZIV,TARIFA.TARIFA_ID,TARIFA.DAVEK_PROC,coalesc' +
        'e(PREMESTITEV.OBLIKA_STORITVE,0),'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP'
      'inner join (SELECT TECAJ.VALUTA_ID,'
      '                   CASE :Tec_prm'
      '                        WHEN 1 THEN TECAJ.NAK_TEC_EFE'
      '                        WHEN 2 THEN TECAJ.NAK_TEC_CEK'
      '                        WHEN 3 THEN TECAJ.SRE_TEC'
      '                        WHEN 4 THEN TECAJ.PRO_TEC_EFE'
      '                        ELSE TECAJ.PRO_TEC_CEK'
      '                        END / TECAJ.EM as Tecaj'
      '            FROM TECAJ, TECAJNICA'
      '            WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '                  TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_I' +
        'D) FROM TECAJNICA'
      
        '                                          WHERE DAT_VELJ_OD <= :' +
        'DoDat)'
      '            ) T on T.VALUTA_ID=PP.VALUTA_ID'
      'left outer join PROSTOR on PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '                       and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      
        'left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_PROSTO' +
        'R.VRSTA_PROSTORA'
      
        '                           and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTO' +
        'R.TIP_PROSTOR_ID'
      'left outer join PRIJAVA on PP.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      'left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        'left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID'
      
        'left outer join POGODBA on REZERVACIJA.POGODBA_ID = POGODBA.POGO' +
        'DBA_ID'
      
        'group by PP.OBRAT_ID, PP.DATUM, coalesce(TIP_PROSTOR.KATEGORIJA_' +
        'ID,1), PP.STR_MESTO_ID,'
      '         PP.KUHINJA_ID, PP.KUHINJA_ID_K, PP.KUHINJA_ID_V,'
      '         PP.DATUM_KORISTI, PP.PRIJAVA_ID,'
      
        '         coalesce(POGODBA.OSEBA_ID,coalesce(REZERVACIJA.NOSILEC_' +
        'ID,PRIJAVA.OSEBA_ID)), coalesce(GOST.DRZAVA_ID,1),'
      
        '         PRIJAVA.TIP_GOST_ID, PRIJAVA.TIP_PROGRAM_ID, PRIJAVA.TI' +
        'P_PK_ID, PRIJAVA.SKUPINA_ID,'
      
        '         PP.VRSTA_STORITVE, PP.STORITEV_ID, PP.SESTAVLJENA, PP.C' +
        'ENIK_AI,'
      
        #9'     PP.NAZIV_STOR,PP.TARIFA_ID,PP.DAVEK_PROC,PP.OBLIKA_STORITV' +
        'E,PP.VALUTA_ID,'
      
        #9'     case when PP.CENA_SIT=0 then PP.CENA_VLT/coalesce(T.TECAJ,' +
        '1) else PP.CENA_SIT end'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP_P' +
        'ROSTOR.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end as ' +
        'STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      
        '       RACUN_STORITVE.DATUM as DATUM_KORISTI, RACUN_STORITVE.PRI' +
        'JAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1) a' +
        's DRZAVA_ID,'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_' +
        'ID,'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1 else 2' +
        ' end as PR,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0) O' +
        'BLIKA_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       case when YEAR(DATUM_RACUNA) < 2007 then (RACUN_STORITVE.' +
        'CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end CENA,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(case when YEAR(DATUM_RACUNA) < 2007 then RACUN_STORI' +
        'TVE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64)'
      
        '                                                          else R' +
        'ACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT end) as ZNES'
      'from SINT_PRIJAVE'
      
        '     inner join OBRACUN on SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT' +
        '_ID'
      '                       and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      
        '     inner join RACUNI on RACUNI.PRIJAVA_ID = SINT_PRIJAVE.PRIJA' +
        'VA_ID'
      '                      and RACUNI.STATUS in (1,2)'
      
        '                      and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_UR' +
        'A_DO'
      
        '     inner join RACUN_STORITVE on RACUNI.RACUN_ID = RACUN_STORIT' +
        'VE.RACUN_ID'
      
        '                              and RACUNI.RACUN_ZAP = RACUN_STORI' +
        'TVE.RACUN_ZAP'
      
        '     inner join STORITEV on RACUN_STORITVE.VRSTA_STORITVE = STOR' +
        'ITEV.VRSTA_STORITVE'
      
        '                        and RACUN_STORITVE.STORITEV_ID = STORITE' +
        'V.STORITEV_ID'
      
        '     left outer join PROSTOR on SINT_PRIJAVE.PROSTOR_ID=PROSTOR.' +
        'PROSTOR_ID'
      
        '                            and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OB' +
        'RAT_ID'
      
        '     left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_P' +
        'ROSTOR.VRSTA_PROSTORA'
      
        '                                and PROSTOR.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID'
      'where SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP' +
        '_PROSTOR.KATEGORIJA_ID,1),'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.DATUM, RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end,'
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       case when YEAR(DATUM_RACUNA) < 2007 then (RACUN_STORITVE.' +
        'CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end'
      'union'
      
        'select SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP_P' +
        'ROSTOR.KATEGORIJA_ID,1) KATEGORIJA_ID,'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end as ' +
        'STR_MESTO_ID,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      
        '       RACUN_STORITVE.DATUM as DATUM_KORISTI, RACUN_STORITVE.PRI' +
        'JAVA_ID,'
      
        '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1) a' +
        's DRZAVA_ID,'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1) as TIP_GOST_ID,'
      
        '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1) as TIP_PROGRAM_' +
        'ID,'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1) as TIP_PK_ID,'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1 else 2' +
        ' end as PR,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end as SESTAVLJENA,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end as CENIK_AI,'
      
        '       STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.TARIFA_ID,RACUN_' +
        'STORITVE.DAVEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0) O' +
        'BLIKA_STORITVE,'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       case when YEAR(DATUM_RACUNA) < 2007 then (RACUN_STORITVE.' +
        'CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end CENA,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(case when YEAR(DATUM_RACUNA) < 2007 then RACUN_STORIT' +
        'VE.KOLICINA*(RACUN_STORITVE.CENA_SIT/239.64)'
      
        '                                               else RACUN_STORIT' +
        'VE.KOLICINA*RACUN_STORITVE.CENA_SIT end) as ZNES'
      'from SINT_PRIJAVE'
      
        '     inner join OBRACUN on SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT' +
        '_ID'
      '                       and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      
        '     inner join RACUNI on RACUNI.PRIJAVA_ID = SINT_PRIJAVE.PRIJA' +
        'VA_ID'
      '                      and RACUNI.STATUS in (4)'
      
        '                      and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_UR' +
        'A_DO'
      
        '     inner join RACUN_STORITVE on RACUNI.RACUN_ID = RACUN_STORIT' +
        'VE.RACUN_ID'
      
        '                              and RACUNI.RACUN_ZAP = RACUN_STORI' +
        'TVE.RACUN_ZAP'
      
        '     inner join STORITEV on RACUN_STORITVE.VRSTA_STORITVE = STOR' +
        'ITEV.VRSTA_STORITVE'
      
        '                        and RACUN_STORITVE.STORITEV_ID = STORITE' +
        'V.STORITEV_ID'
      
        '     left outer join PROSTOR on SINT_PRIJAVE.PROSTOR_ID=PROSTOR.' +
        'PROSTOR_ID'
      
        '                            and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OB' +
        'RAT_ID'
      
        '     left outer join TIP_PROSTOR on PROSTOR.VRSTA_PROSTORA=TIP_P' +
        'ROSTOR.VRSTA_PROSTORA'
      
        '                                and PROSTOR.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID'
      'where SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.OBRAT_ID, SINT_PRIJAVE.DATUM, coalesce(TIP' +
        '_PROSTOR.KATEGORIJA_ID,1),'
      
        '       case when coalesce(RACUN_STORITVE.STR_MESTO_ID,0) = 0 the' +
        'n SINT_PRIJAVE.OBRAT_ID else RACUN_STORITVE.STR_MESTO_ID end,'
      
        '       RACUN_STORITVE.KUHINJA_ID, RACUN_STORITVE.KUHINJA_ID_K, R' +
        'ACUN_STORITVE.KUHINJA_ID_V,'
      '       RACUN_STORITVE.DATUM, RACUN_STORITVE.PRIJAVA_ID,'
      '       RACUNI.NOSILEC_ID, coalesce(RACUN_STORITVE.DRZAVA_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_GOST_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PROGRAM_ID,1),'
      '       coalesce(RACUN_STORITVE.TIP_PK_ID,1),'
      '       RACUNI.SKUPINA_ID,'
      '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,'
      '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then 1.0'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      '            when STORITEV.STS_AKT = 1 then 1.0'
      '            else 0.0 end,'
      
        '       case when RACUN_STORITVE.VRSTA_STORITVE = 3 then RACUN_ST' +
        'ORITVE.CENIK_AI'
      '            when RACUN_STORITVE.VRSTA_STORITVE = 4 then 0.0'
      
        '            when STORITEV.STS_AKT = 1 then RACUN_STORITVE.CENIK_' +
        'AI'
      '            else 0.0 end,'
      
        '       STORITEV.NAZIV,RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DA' +
        'VEK_PROC,coalesce(RACUN_STORITVE.OBLIKA_STORITVE,0),'
      '       RACUN_STORITVE.VALUTA_ID,'
      
        '       case when YEAR(DATUM_RACUNA) < 2007 then (RACUN_STORITVE.' +
        'CENA_SIT/239.64) else RACUN_STORITVE.CENA_SIT end'
      ') P'
      
        'group by OBRAT_ID, DATUM, KATEGORIJA_ID, STR_MESTO_ID, KUHINJA_I' +
        'D, KUHINJA_ID_K, KUHINJA_ID_V,'
      '         DATUM_KORISTI, PRIJAVA_ID, NOSILEC_ID, DRZAVA_ID,'
      '         TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, SKUPINA_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, PR, SESTAVLJENA, CENIK_AI,'
      '         TARIFA_ID, DAVEK_PROC, OBLIKA_STORITVE, VALUTA_ID, CENA'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0')
    Left = 800
    Top = 298
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
end
