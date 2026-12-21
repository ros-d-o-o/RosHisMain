object dmZasedenost: TdmZasedenost
  Height = 150
  Width = 215
  object sqlZasedenost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Naziv_KAT,'
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as Naziv_TIP,'
      
        '       --right(replicate('#39'0'#39',3)+cast(TIP_PROSTOR.SORT_ID as varc' +
        'har(3)), 3) + '#39' '#39' + TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       INVERTI.DATUM,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (INVERTI.KAPACITETA_L))) AS Zased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (INVERTI.KAPACITETA_L)))) AS Rezerv,'
      '       trunc(INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (INVERTI.KAPACITETA_L))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (INVERTI.KAPACITETA_L)))))'
      '        - nvl(BLOK.KOLIKO_S,0)'
      '        - nvl(PONUD.KOLIKO_PONUDB,0)'
      '        - nvl(PONUD.KOLIKO_S_OPCIJ,0)'
      '        AS Prosto'
      'FROM INVERTI'
      '     LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           BS.TIP_PROSTOR_ID,'
      '                           COUNT(BS.PROSTOR_ID) KOLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and BS.DATUM_KON > :DatOd'
      '                      and BS.DATUM_ZAC <= :DatDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUN' +
        'C(SYSDATE)) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd AND :DatDo'
      '                      and 1 = :CheckBlok'
      
        '                    group by BS.OBRAT_ID, DATUM.DATUM, BS.TIP_PR' +
        'OSTOR_ID'
      '                      ) BLOK on BLOK.OBRAT_ID = INVERTI.OBRAT_ID'
      '                            AND BLOK.DATUM = INVERTI.DATUM'
      
        '                            AND BLOK.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      '     LEFT OUTER JOIN ('
      '                    select RD.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           RD.TIP_PROSTORA as TIP_PROSTOR_ID,'
      
        '                           sum(case when R.STATUS = '#39'U'#39' and 1 = ' +
        ':CheckPonud then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_PONUDB,'
      
        '                           sum(case when R.STATUS = '#39'V'#39' and 1 = ' +
        ':CheckS_opcija then'
      '                               RD.KOLIKO_SOB'
      
        '                               - round (case when RD.KORISTI_OSE' +
        'B > RD.KOLIKO_OSEB then RD.KOLIKO_OSEB else RD.KORISTI_OSEB end'
      
        '                                        / (RD.KOLIKO_OSEB / RD.K' +
        'OLIKO_SOB)'
      '                                       )'
      '                               else 0 end) KOLIKO_S_OPCIJ'
      '                    from DATUM,'
      '                         REZERV_DOLOCILA RD'
      
        '                         inner join REZERVACIJA R on R.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                                 and R.STATUS in' +
        ' ('#39'U'#39','#39'V'#39')'
      '                    where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '                      and RD.VRSTA_PROSTORA = 0'
      '                      and RD.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and RD.DATUM_KON > :DatOd'
      '                      and RD.DATUM_ZAC <= :DatDo'
      '                      and RD.DATUM_ZAC >= TRUNC(SYSDATE)'
      
        '                      and DATUM.DATUM between RD.DATUM_ZAC AND R' +
        'D.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd and :DatDo'
      
        '                    group by RD.OBRAT_ID, DATUM.DATUM, RD.TIP_PR' +
        'OSTORA'
      '                    ) PONUD on PONUD.OBRAT_ID = INVERTI.OBRAT_ID'
      '                           AND PONUD.DATUM = INVERTI.DATUM'
      
        '                           AND PONUD.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      
        '     INNER JOIN TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      '                           AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '     INNER JOIN KATEGORIJA on KATEGORIJA.KATEGORIJA_ID = TIP_PRO' +
        'STOR.KATEGORIJA_ID'
      
        '     INNER JOIN STR_MESTO on STR_MESTO.STR_MESTO_ID = INVERTI.OB' +
        'RAT_ID'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo'
      
        'ORDER BY INVERTI.DATUM, INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORIJA' +
        '_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DATUM')
    Left = 70
    Top = 26
    ParamData = <
      item
        Name = 'ObrOd'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end
      item
        Name = 'ObrDo'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        ParamType = ptInput
        Value = '10.07.2014'
      end
      item
        Name = 'DatDO'
        DataType = ftDate
        ParamType = ptInput
        Value = '10.07.2014'
      end
      item
        Name = 'CHECKBLOK'
        ParamType = ptInput
      end
      item
        Name = 'CHECKPONUD'
        ParamType = ptInput
      end
      item
        Name = 'CHECKS_OPCIJA'
        ParamType = ptInput
      end>
    object sqlZasedenostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlZasedenostNAZIV_HOT: TStringField
      FieldName = 'NAZIV_HOT'
      Size = 30
    end
    object sqlZasedenostKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlZasedenostNAZIV_KAT: TStringField
      FieldName = 'NAZIV_KAT'
      Size = 30
    end
    object sqlZasedenostTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlZasedenostNAZIV_TIP: TStringField
      FieldName = 'NAZIV_TIP'
      Size = 30
    end
    object sqlZasedenostDATUM: TDateTimeField
      FieldName = 'DATUM'
      DisplayFormat = 'ddd dd.mm'
    end
    object sqlZasedenostZASED: TFloatField
      FieldName = 'ZASED'
    end
    object sqlZasedenostREZERV: TFloatField
      FieldName = 'REZERV'
    end
    object sqlZasedenostPROSTO: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTO'
      DisplayFormat = '##0'
    end
  end
  object dsZasedenost: TDataSource
    DataSet = sqlZasedenost
    Left = 154
    Top = 26
  end
  object sqlZas_osn_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Naziv_HOT,'
      '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Naziv_KAT, '
      '       INVERTI.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV as Naziv_TIP,'
      
        '       --right(replicate('#39'0'#39',3)+cast(TIP_PROSTOR.SORT_ID as varc' +
        'har(3)), 3) + '#39' '#39' + TIP_PROSTOR.NAZIV as Naziv_TIP,'
      '       INVERTI.DATUM,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) AS Z' +
        'ased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) AS' +
        ' Rezerv,'
      '       Round(INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZ' +
        'ISC))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))), ' +
        '2)'
      '        - coalesce(BLOK.KOLIKO_S,0)'
      '         AS Prosto'
      'FROM INVERTI'
      '     LEFT OUTER JOIN ('
      '                    select BS.OBRAT_ID,'
      '                           DATUM.DATUM,'
      '                           BS.TIP_PROSTOR_ID,'
      
        '                           cast(COUNT(BS.PROSTOR_ID) as float) K' +
        'OLIKO_S'
      '                    from DATUM, BLOKIRANE_SOBE BS'
      '                    where BS.VRSTA_PROSTORA = 0'
      '                      and BS.OBRAT_ID between :ObrOd and :ObrDo'
      '                      and BS.DATUM_KON > :DatOd'
      '                      and BS.DATUM_ZAC <= :DatDo'
      
        '                      and ((BS.OBLIKA=0 AND BS.DATUM_ZAC >= CONV' +
        'ERT(date, GetDate())) OR (BS.OBLIKA=1))'
      
        '                      and DATUM.DATUM between BS.DATUM_ZAC AND B' +
        'S.DATUM_KON-1'
      '                      and DATUM.DATUM between :DatOd AND :DatDo'
      '                      and 1 = :CheckBlok'
      
        '                    group by BS.OBRAT_ID, DATUM.DATUM, BS.TIP_PR' +
        'OSTOR_ID'
      '                      ) BLOK on BLOK.OBRAT_ID = INVERTI.OBRAT_ID'
      '                            AND BLOK.DATUM = INVERTI.DATUM'
      
        '                            AND BLOK.TIP_PROSTOR_ID = INVERTI.TI' +
        'P_PROSTOR_ID'
      
        '     INNER JOIN TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = INVE' +
        'RTI.TIP_PROSTOR_ID'
      '                           AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '     INNER JOIN KATEGORIJA on KATEGORIJA.KATEGORIJA_ID = TIP_PRO' +
        'STOR.KATEGORIJA_ID'
      
        '     INNER JOIN SKUPINA_PROSTOR on SKUPINA_PROSTOR.SKUPINA_ID = ' +
        'TIP_PROSTOR.SKUPINA_ID'
      
        '     INNER JOIN STR_MESTO on STR_MESTO.STR_MESTO_ID = INVERTI.OB' +
        'RAT_ID'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM between :DatOd AND :DatDO AND'
      '      INVERTI.OBRAT_ID between :ObrOd AND :ObrDo AND'
      
        '      (STR_MESTO.FIRMA IN (:DESTINACIJA_ID_replace) OR -1 IN (:D' +
        'ESTINACIJA_ID_replace))'
      
        'ORDER BY INVERTI.OBRAT_ID, TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TI' +
        'P_PROSTOR_ID, INVERTI.DATUM')
    Left = 78
    Top = 88
    ParamData = <
      item
        Name = 'ObrOd'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end
      item
        Name = 'ObrDo'
        DataType = ftInteger
        ParamType = ptInput
        Value = '111001'
      end
      item
        Name = 'DatOd'
        DataType = ftDate
        ParamType = ptInput
        Value = '10.07.2014'
      end
      item
        Name = 'DatDO'
        DataType = ftDate
        ParamType = ptInput
        Value = '10.07.2014'
      end
      item
        Name = 'CHECKBLOK'
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end>
  end
end
