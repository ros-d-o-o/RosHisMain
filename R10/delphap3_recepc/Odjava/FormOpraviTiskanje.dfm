object frmOpraviTiskanje: TfrmOpraviTiskanje
  Left = 0
  Top = 0
  Caption = 'Tiskanje'
  ClientHeight = 406
  ClientWidth = 537
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 13
  object sqlGlavaRacuna: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT R.RACUN_ID, R.RACUN_ZAP, R.HOTEL_PROST, R.STATUS, R.PRIJA' +
        'VA_ID, R.GOST_ID,'
      
        '    R.OBRAT_ID, R.OSEBA_ID, R.DATUM_OD, R.DATUM_DO, R.DATUM_RACU' +
        'NA,'
      
        '    LPAD(TRIM(REPLACE(TO_CHAR(R.ZNESEK_RACUNA,'#39'999990.99'#39'),'#39'.'#39','#39 +
        ','#39')),9) as ZNESEK_RACUNA,'
      '    R.PROSTOR_ID,G.NAZIV GOST, SM.NAZIV OBRAT,'
      
        '    R.DAVCNAST AS DAVCNASTEVILKA, R.NAZIV_GOST, R.NAZIV_PARTNER,' +
        ' R.NASLOV_PARTNER, R.KRAJ_PARTNER,'
      
        '    R.DOKUMENT_ID, R.F_POS_ID, R.F_POSLOVNI_PROSTOR_ID, R.F_PODP' +
        'IS, R.F_OZNAKA_DU, R.F_STEVILKA_RACUNA, '
      '    R.FISKALIZACIJA, O.NAZIV Blagajnik'
      'FROM RACUNI R, GOST G, STR_MESTO SM, OSEBJE O'
      'WHERE R.GOST_ID = G.GOST_ID(+)'
      '  AND R.OBRAT_ID = SM.STR_MESTO_ID(+)'
      '  AND R.OSEBA_ID = O.OSEBA_ID(+)'
      '  AND RACUN_ID = :racun_id'
      ' AND RACUN_ZAP = :racun_zap')
    Left = 442
    Top = 22
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
      end>
    object sqlGlavaRacunaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlGlavaRacunaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlGlavaRacunaHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlGlavaRacunaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlGlavaRacunaPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlGlavaRacunaGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlGlavaRacunaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlGlavaRacunaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlGlavaRacunaDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlGlavaRacunaDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlGlavaRacunaDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlGlavaRacunaZNESEK_RACUNA: TStringField
      FieldName = 'ZNESEK_RACUNA'
      Size = 9
    end
    object sqlGlavaRacunaPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlGlavaRacunaGOST: TStringField
      FieldName = 'GOST'
      Size = 50
    end
    object sqlGlavaRacunaOBRAT: TStringField
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlGlavaRacunaDAVCNASTEVILKA: TStringField
      FieldName = 'DAVCNASTEVILKA'
      Size = 24
    end
    object sqlGlavaRacunaNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object sqlGlavaRacunaNAZIV_PARTNER: TStringField
      FieldName = 'NAZIV_PARTNER'
      Size = 80
    end
    object sqlGlavaRacunaNASLOV_PARTNER: TStringField
      FieldName = 'NASLOV_PARTNER'
      Size = 80
    end
    object sqlGlavaRacunaKRAJ_PARTNER: TStringField
      FieldName = 'KRAJ_PARTNER'
      Size = 80
    end
    object sqlGlavaRacunaDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object sqlGlavaRacunaF_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
    end
    object sqlGlavaRacunaF_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
    end
    object sqlGlavaRacunaF_PODPIS: TStringField
      FieldName = 'F_PODPIS'
      Size = 40
    end
    object sqlGlavaRacunaF_OZNAKA_DU: TStringField
      FieldName = 'F_OZNAKA_DU'
      Size = 40
    end
    object sqlGlavaRacunaF_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
    end
    object sqlGlavaRacunaFISKALIZACIJA: TFloatField
      FieldName = 'FISKALIZACIJA'
    end
    object sqlGlavaRacunaBLAGAJNIK: TStringField
      FieldName = 'BLAGAJNIK'
      Size = 50
    end
  end
  object sqlStoritveRacuna: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select rs.racun_id, rs.racun_zap, rs.storitev_id, '
      '       REPLACE(rs.cena_sit,'#39'.'#39','#39','#39') as CENA_SIT,'
      '       REPLACE(SUM(CENA_SIT*KOLICINA),'#39'.'#39','#39','#39') as ZNESEK,'
      '       SUM(RS.KOLICINA) as KOLICINA,               '
      '       rs.tarifa_id, rs.davek_proc,'
      '       s.naziv as storitev,'
      '       sn.naziv as storitev_racun'
      'from racun_storitve rs, storitev s, storitev_nazivi sn'
      'where rs.vrsta_storitve = s.vrsta_storitve'
      '  and rs.storitev_id = s.storitev_id'
      '  and rs.storitev_id = sn.storitev_id(+)'
      '  and rs.vrsta_storitve = sn.vrsta_storitve(+)'
      '  AND SN.JEZIKOVNA_SKUPINA = 2'
      '  AND RACUN_ID = :racun_id'
      '  AND RACUN_ZAP = :racun_zap'
      
        'GROUP BY RS.RACUN_ID, RS.RACUN_ZAP, RS.STORITEV_ID, RS.CENA_SIT,' +
        ' '
      
        '            RS.TARIFA_ID, RS.DAVEK_PROC, S.NAZIV, RS.VRSTA_STORI' +
        'TVE,'
      '            SN.NAZIV  '
      'ORDER BY RS.VRSTA_STORITVE, RS.STORITEV_ID')
    Left = 446
    Top = 78
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlStoritveRacunaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlStoritveRacunaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      Required = True
    end
    object sqlStoritveRacunaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object sqlStoritveRacunaCENA_SIT: TStringField
      FieldName = 'CENA_SIT'
      Origin = 'CENA_SIT'
      Size = 40
    end
    object sqlStoritveRacunaZNESEK: TStringField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      Size = 40
    end
    object sqlStoritveRacunaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlStoritveRacunaTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlStoritveRacunaDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      Origin = 'DAVEK_PROC'
    end
    object sqlStoritveRacunaSTORITEV: TStringField
      FieldName = 'STORITEV'
      Origin = 'STORITEV'
      Required = True
      Size = 30
    end
    object sqlStoritveRacunaSTORITEV_RACUN: TStringField
      FieldName = 'STORITEV_RACUN'
      Origin = 'STORITEV_RACUN'
      Size = 40
    end
  end
  object sqlPlacilaRacuna: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT RP.RACUN_ID, RP.RACUN_ZAP, RP.TIP_PLACILO_ID, '
      '        TIP_PLACILO AS PLACILO, '
      '        PA.NAZIV AS PARTNER,'
      '        REPLACE(RP.ZNESEK,'#39'.'#39','#39','#39') as PLACILO_ZNESEK, '
      '        RP.DATUM_PLAC, RP.VALUTA_ID, V.NAZIV'
      'FROM RACUNI_PLACILA RP, PLACILO P, VALUTA V, PARTNER PA'
      'WHERE RP.TIP_PLACILO_ID = P.TIP_PLACILO_ID'
      '  AND RP.VALUTA_ID = V.VALUTA_ID(+)'
      '  AND RP.PARTNER_ID = PA.PARTNER_ID(+)'
      '  AND RACUN_ID = :racun_id'
      '  AND RACUN_ZAP = :racun_zap')
    Left = 446
    Top = 145
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPlacilaRacunaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlPlacilaRacunaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      Required = True
    end
    object sqlPlacilaRacunaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      Origin = 'TIP_PLACILO_ID'
    end
    object sqlPlacilaRacunaPLACILO: TStringField
      FieldName = 'PLACILO'
      Origin = 'PLACILO'
      Required = True
    end
    object sqlPlacilaRacunaPARTNER: TStringField
      FieldName = 'PARTNER'
      Origin = 'PARTNER'
      Size = 80
    end
    object sqlPlacilaRacunaPLACILO_ZNESEK: TStringField
      FieldName = 'PLACILO_ZNESEK'
      Origin = 'PLACILO_ZNESEK'
      Size = 40
    end
    object sqlPlacilaRacunaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
      Origin = 'DATUM_PLAC'
    end
    object sqlPlacilaRacunaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Origin = 'VALUTA_ID'
    end
    object sqlPlacilaRacunaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 40
    end
  end
  object sqlPopustiRacuna: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT '
      '  PP.POPUST_ID,   '
      '  PP.NAZIV AS NAZIV, '
      '  REPLACE((CASE ID.ID'
      
        '    WHEN 1 THEN DECODE(R.VR_PROC_POPUST_1,0,R.ZNESEK_POPUST_1,R.' +
        'VR_PROC_POPUST_1) '
      
        '    WHEN 2 THEN DECODE(R.VR_PROC_POPUST_2,0,R.ZNESEK_POPUST_2,R.' +
        'VR_PROC_POPUST_2) '
      
        '    WHEN 3 THEN DECODE(R.VR_PROC_POPUST_3,0,R.ZNESEK_POPUST_3,R.' +
        'VR_PROC_POPUST_3) '
      
        '    WHEN 4 THEN DECODE(R.VR_PROC_POPUST_4,0,R.ZNESEK_POPUST_4,R.' +
        'VR_PROC_POPUST_4) '
      '    END),'#39'.'#39','#39','#39') as POPUST_ZNESEK'
      'FROM RACUNI R '
      '  CROSS JOIN '
      '  ( SELECT 1 ID FROM DUAL UNION'
      '    SELECT 2 ID FROM DUAL UNION'
      '    SELECT 3 ID FROM DUAL UNION'
      '    SELECT 4 ID FROM DUAL '
      '  ) ID '
      '  JOIN POPUST PP'
      '    ON CASE ID.ID'
      '      WHEN 1 THEN R.POPUST_ID_1 '
      '      WHEN 2 THEN R.POPUST_ID_2 '
      '      WHEN 3 THEN R.POPUST_ID_3 '
      '      WHEN 4 THEN R.POPUST_ID_4 '
      '      END = PP.POPUST_ID'
      'WHERE RACUN_ID = :racun_id'
      '  AND RACUN_ZAP = :racun_zap')
    Left = 446
    Top = 210
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPopustiRacunaPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      Origin = 'POPUST_ID'
      Required = True
    end
    object sqlPopustiRacunaNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 30
    end
    object sqlPopustiRacunaPOPUST_ZNESEK: TStringField
      FieldName = 'POPUST_ZNESEK'
      Origin = 'POPUST_ZNESEK'
      Size = 40
    end
  end
  object sqlDavkiRacuna: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT'
      '    RS.DAVEK_PROC as DAVEK_PROC,  '
      
        '    ROUND( SUM(RS.CENA_SIT*KOLICINA-VREDNOST_POPUSTA) ,2) as ZNE' +
        'SEK,'
      
        '    ROUND( SUM(RS.CENA_SIT*KOLICINA-VREDNOST_POPUSTA) / (1 + RS.' +
        'DAVEK_PROC / 100) ,2) as OSNOVA,'
      
        '    ROUND( SUM(RS.CENA_SIT*KOLICINA-VREDNOST_POPUSTA) ,2) - ROUN' +
        'D( SUM(RS.CENA_SIT*KOLICINA-VREDNOST_POPUSTA) / (1 + RS.DAVEK_PR' +
        'OC / 100) ,2) as DAVEK     '
      'FROM RACUN_STORITVE RS'
      'WHERE RACUN_ID = :racun_id'
      '  AND RACUN_ZAP = :racun_zap'
      'GROUP BY RS.DAVEK_PROC,RS.TARIFA_ID'
      'ORDER BY RS.TARIFA_ID')
    Left = 446
    Top = 274
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlDavkiRacunaDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      Origin = 'DAVEK_PROC'
    end
    object sqlDavkiRacunaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
    end
    object sqlDavkiRacunaOSNOVA: TFloatField
      FieldName = 'OSNOVA'
      Origin = 'OSNOVA'
    end
    object sqlDavkiRacunaDAVEK: TFloatField
      FieldName = 'DAVEK'
      Origin = 'DAVEK'
    end
  end
  object sqlZnesekStoritev: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select LPAD(TRIM(REPLACE(TO_CHAR(SUM(CENA_SIT*KOLICINA),'#39'999990.' +
        '99'#39'),'#39'.'#39','#39','#39')),9) as ZNESEK_STORITEV'
      'from racun_storitve rs'
      'where RACUN_ID = :racun_id'
      '  AND RACUN_ZAP = :racun_zap')
    Left = 446
    Top = 350
    ParamData = <
      item
        Name = 'racun_id'
        DataType = ftInteger
      end
      item
        Name = 'racun_zap'
        DataType = ftInteger
      end>
    object sqlZnesekStoritevZNESEK_STORITEV: TStringField
      FieldName = 'ZNESEK_STORITEV'
      Size = 9
    end
  end
  object sqlIniPrinter: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM INI_PRINTER')
    Left = 354
    Top = 22
    object sqlIniPrinterNAZIV1: TStringField
      FieldName = 'NAZIV1'
      Size = 50
    end
    object sqlIniPrinterNAZIV2: TStringField
      FieldName = 'NAZIV2'
      Size = 50
    end
    object sqlIniPrinterNAZIV3: TStringField
      FieldName = 'NAZIV3'
      Size = 50
    end
    object sqlIniPrinterNAZIV4: TStringField
      FieldName = 'NAZIV4'
      Size = 50
    end
    object sqlIniPrinterVISINA_GLAVE: TFloatField
      FieldName = 'VISINA_GLAVE'
    end
    object sqlIniPrinterFIRMA: TStringField
      FieldName = 'FIRMA'
      Size = 15
    end
    object sqlIniPrinterNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Origin = 'NAZIVPOSTA'
      Size = 80
    end
  end
end
