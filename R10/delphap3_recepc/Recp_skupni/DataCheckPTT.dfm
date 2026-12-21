object dmCheckPTT: TdmCheckPTT
  OnCreate = dmCheckPTTCreate
  Height = 293
  Width = 364
  object sqlTelSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TEL'
      'from PROSTOR'
      'where PROSTOR_ID = :Soba'
      '  and OBRAT_ID = :Obrat'
      'union'
      'select TEL'
      'from PROSTOR_TEL'
      'where PROSTOR_ID = :Soba'
      '  and OBRAT_ID = :Obrat')
    Left = 72
    Top = 24
    ParamData = <
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlTelSobeTEL: TFloatField
      FieldName = 'TEL'
    end
  end
  object sqlFacility: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PRIJAVA.OBRAT_ID,'
      '       PRIJAVA.REZERVACIJA_ID,'
      '       PRIJAVA.POSTAVKA_ID AS DOLOCILO_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC as Prihod_rez,'
      '       REZERV_DOLOCILA.DATUM_KON as Odhod_rez,'
      '       PRIJAVA.PRIJAVA_ID,'
      '       TRUNC(PRIJAVA.DAT_PRI) as Prihod,'
      '       PRIJAVA.DAT_ODH as Odhod,'
      '       GOST.GOST_ID,'
      '       GOST.PRIIMEK,'
      '       GOST.IME,'
      '       DRZAVA.OZNAKA Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as Status,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV as Skupina,'
      '       GOST.DAT_ROJSTVA as Dat_Rojen,'
      
        '       case when Trunc(Trunc(SysDate) - GOST.DAT_ROJSTVA) /365 <' +
        '12 then 0 else 1 end as Odrasli,'
      
        '       case when Trunc(Trunc(SysDate) - GOST.DAT_ROJSTVA) /365 <' +
        '12 then 1 else 0 end as Otrok,'
      '       REZERV_DOLOCILA.OPOMBA_G'
      
        'from PRIJAVA left outer join PARTNER on PRIJAVA.SKUPINA_ID=PARTN' +
        'ER.PARTNER_ID'
      
        '             left outer join REZERV_DOLOCILA on PRIJAVA.REZERVAC' +
        'IJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID and PRIJAVA.POSTAVKA_ID=RE' +
        'ZERV_DOLOCILA.DOLOCILO_ID'
      
        '             left outer join GOST on PRIJAVA.GOST_ID=GOST.GOST_I' +
        'D'
      
        '             left outer join STATUS_GOSTA on GOST.STALNOST=STATU' +
        'S_GOSTA.STATUS_GOSTA_ID'
      
        '             left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID'
      ''
      '')
    Left = 42
    Top = 88
    object sqlFacilityOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlFacilityREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlFacilityDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlFacilityPRIHOD_REZ: TDateTimeField
      FieldName = 'PRIHOD_REZ'
    end
    object sqlFacilityODHOD_REZ: TDateTimeField
      FieldName = 'ODHOD_REZ'
    end
    object sqlFacilityPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlFacilityPRIHOD: TDateTimeField
      FieldName = 'PRIHOD'
    end
    object sqlFacilityODHOD: TDateTimeField
      FieldName = 'ODHOD'
    end
    object sqlFacilityPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlFacilityIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlFacilityDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlFacilitySTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlFacilityPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlFacilitySKUPINA: TStringField
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlFacilityDAT_ROJEN: TDateTimeField
      FieldName = 'DAT_ROJEN'
    end
    object sqlFacilityODRASLI: TFloatField
      FieldName = 'ODRASLI'
    end
    object sqlFacilityOTROK: TFloatField
      FieldName = 'OTROK'
    end
    object sqlFacilityGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlFacilityOPOMBA_G: TStringField
      FieldName = 'OPOMBA_G'
      Size = 1000
    end
  end
  object SqlF_prij: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '
      'PRIJAVA.OBRAT_ID,'
      'PRIJAVA.REZERVACIJA_ID,'
      'PRIJAVA.POSTAVKA_ID as DOLOCILO_ID,'
      'TRUNC(PRIJAVA.DAT_PRI) as Prihod_rez,'
      'PRIJAVA.DAT_ODH as Odhod_rez,'
      'PRIJAVA.PRIJAVA_ID,'
      'PRIJAVA.DATUM_PRIHODA as Prihod,'
      'PRIJAVA.DATUM_ODHODA as Odhod,'
      'GOST.GOST_ID,'
      'GOST.PRIIMEK,'
      'GOST.IME,'
      'DRZAVA.OZNAKA Drzava,'
      
        'case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' then nul' +
        'l else STATUS_GOSTA.NAZIV end as Status,'
      'PARTNER.PARTNER_ID, PARTNER.NAZIV as Skupina,'
      'GOST.DAT_ROJSTVA as Dat_Rojen,'
      
        'case when Trunc(SysDate - GOST.DAT_ROJSTVA) /365 <:OtrokStar the' +
        'n 0 else 1 end as Odrasli,'
      
        'case when Trunc(SysDate - GOST.DAT_ROJSTVA) /365 <:OtrokStar the' +
        'n 1 else 0 end as Otrok,'
      'REZERV_DOLOCILA.OPOMBA_G'
      'from PRIJAVA '
      'left outer join PARTNER on PRIJAVA.SKUPINA_ID=PARTNER.PARTNER_ID'
      
        'left outer join REZERV_DOLOCILA on PRIJAVA.REZERVACIJA_ID=REZERV' +
        '_DOLOCILA.REZERVACIJA_ID and PRIJAVA.POSTAVKA_ID=REZERV_DOLOCILA' +
        '.DOLOCILO_ID'
      'left outer join GOST on PRIJAVA.GOST_ID=GOST.GOST_ID'
      
        'left outer join STATUS_GOSTA on GOST.STALNOST=STATUS_GOSTA.STATU' +
        'S_GOSTA_ID'
      'left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prij')
    Left = 140
    Top = 90
    ParamData = <
      item
        Name = 'OtrokStar'
        ParamType = ptInput
      end
      item
        Name = 'Prij'
        ParamType = ptInput
      end>
  end
  object SqlF_rez: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZERV_DOLOCILA.OBRAT_ID,'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '       REZERV_DOLOCILA.DOLOCILO_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC as Prihod_rez,'
      '       REZERV_DOLOCILA.DATUM_KON as Odhod_rez,'
      '       0.0 as PRIJAVA_ID,'
      '       SysDate as Prihod,'
      '       SysDate as Odhod,'
      
        '       coalesce(GOST.PRIIMEK, REZERV_PROSTORI.NAZIV_OSEBA, REZER' +
        'V_DOLOCILA.NAZIV_OSEBA) as PRIIMEK,'
      '       GOST.GOST_ID,'
      '       GOST.IME,'
      '       DRZAVA.OZNAKA Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as Status,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV as Skupina,'
      '       GOST.DAT_ROJSTVA as Dat_Rojen,'
      
        '       case when REZERV_DOLOCILA.KOLIKO_OSEB=REZERV_PROSTORI.KOL' +
        'IKO_OSEB'
      
        '            then REZERV_DOLOCILA.KOLIKO_OSEB-coalesce(REZERV_DOL' +
        'OCILA.KOLIKO_OTROK,0)-coalesce(KOLIKO_OTROK_1,0)-coalesce(KOLIKO' +
        '_OTROK_2,0)'
      '            else REZERV_PROSTORI.KOLIKO_OSEB end as Odrasli,'
      
        '       case when REZERV_DOLOCILA.KOLIKO_OSEB=REZERV_PROSTORI.KOL' +
        'IKO_OSEB'
      
        '            then coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0)+coales' +
        'ce(KOLIKO_OTROK_1,0)+coalesce(KOLIKO_OTROK_2,0)'
      '            else 0.0 end as Otrok,'
      '       REZERV_DOLOCILA.OPOMBA_G'
      'from REZERV_PROSTORI,'
      
        '     REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID=PARTNER.PARTNER_ID'
      
        '                     left outer join GOST on REZERV_DOLOCILA.GOS' +
        'T_ID=GOST.GOST_ID'
      
        '                     left outer join STATUS_GOSTA on GOST.STALNO' +
        'ST=STATUS_GOSTA.STATUS_GOSTA_ID'
      
        '                     left outer join DRZAVA on REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and REZERV_PROSTORI.REZERVACIJA_ID = :Rez'
      '  and REZERV_PROSTORI.DOLOCILO_ID = :Dol'
      '  and REZERV_PROSTORI.PROSTOR_ID = :Soba')
    Left = 206
    Top = 92
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object SqlF_prijMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PRIJAVA.OBRAT_ID,'
      '       PRIJAVA.REZERVACIJA_ID,'
      '       PRIJAVA.POSTAVKA_ID as DOLOCILO_ID,'
      
        '       CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIM' +
        'E) as Prihod_rez,'
      '       PRIJAVA.DAT_ODH as Odhod_rez,'
      '       PRIJAVA.PRIJAVA_ID,'
      '       PRIJAVA.DATUM_PRIHODA as Prihod,'
      '       PRIJAVA.DATUM_ODHODA as Odhod,'
      '       GOST.GOST_ID,'
      '       GOST.PRIIMEK,'
      '       GOST.IME,'
      '       DRZAVA.OZNAKA Drzava,'
      '   '#9'   TIP_STALNOSTI.NAZIV as Status,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV as Skupina,'
      '       GOST.DAT_ROJSTVA as Dat_Rojen,'
      
        '       case when ROUND(CAST(GETDATE() AS FLOAT),0,1) - CAST(GOST' +
        '.DAT_ROJSTVA AS FLOAT) /365 <:OtrokStar then 0.0 else 1.0 end as' +
        ' Odrasli,'
      
        '       case when ROUND(CAST(GETDATE() AS FLOAT),0,1) - CAST(GOST' +
        '.DAT_ROJSTVA AS FLOAT) /365 <:OtrokStar then 1.0 else 0.0 end as' +
        ' Otrok,'
      '       REZERV_DOLOCILA.OPOMBA_G'
      
        'from PRIJAVA left outer join PARTNER on PRIJAVA.SKUPINA_ID=PARTN' +
        'ER.PARTNER_ID'
      
        '             left outer join REZERV_DOLOCILA on PRIJAVA.REZERVAC' +
        'IJA_ID=REZERV_DOLOCILA.REZERVACIJA_ID and PRIJAVA.POSTAVKA_ID=RE' +
        'ZERV_DOLOCILA.DOLOCILO_ID'
      
        '             left outer join GOST on PRIJAVA.GOST_ID=GOST.GOST_I' +
        'D'
      
        '             left outer join TIP_STALNOSTI on GOST.TIP_STALNOSTI' +
        '_ID = TIP_STALNOSTI.TIP_STALNOSTI_ID and TIP_STALNOSTI.TIP_STALN' +
        'OSTI_ID <> 0'
      
        '             left outer join DRZAVA on GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID'
      'where PRIJAVA.PRIJAVA_ID = :Prij')
    Left = 140
    Top = 148
    ParamData = <
      item
        Name = 'OtrokStar'
        ParamType = ptInput
      end
      item
        Name = 'Prij'
        ParamType = ptInput
      end>
  end
  object sqlFacilitySinhro: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39'1'#39' || Cast(PROSTOR_ID as VarChar2(10)) || Cast(PRIJAVA_I' +
        'D as VarChar2(10)) SORT,'
      '       1 as Operacija, PROSTOR_ID Soba, PRIJAVA_ID ID, 0.0 ID_D'
      '   from PREMESTITEV'
      '  where VRSTA_PROSTORA = 0'
      '    and VRSTA_STORITVE = 3'
      '    and STATUS = '#39'A'#39
      '    and PRIJAVLJEN = '#39'D'#39
      '    and OBRAT_ID = :Obrat'
      'union'
      
        'select '#39'2'#39' || Cast(PR.PROSTOR_ID as VarChar2(10)) || Cast(PR.PRI' +
        'JAVA_ID as VarChar2(10)) SORT,'
      
        '       2 as Operacija, PR.PROSTOR_ID Soba, PR.PRIJAVA_ID ID, 0.0' +
        ' ID_D'
      '   from PRIJAVA P, PREMESTITEV PR'
      '  where PR.VRSTA_PROSTORA = 0'
      '    and PR.VRSTA_STORITVE = 3'
      '    and PR.STATUS = '#39'A'#39
      '    and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '    and P.PRIJAVLJEN <> '#39'D'#39
      '    and trunc(P.DATUM_ODHODA) >= trunc(sysdate)'
      '    and P.OBRAT_ID = :Obrat'
      'union all'
      
        'select '#39'3'#39' || Cast(RD.REZERVACIJA_ID as VarChar2(10)) || Cast(RP' +
        '.PROSTOR_ID as VarChar2(10)) SORT,'
      
        '       3 as Operacija, RP.PROSTOR_ID Soba,  RD.REZERVACIJA_ID ID' +
        ', RD.DOLOCILO_ID ID_D'
      'from REZERV_DOLOCILA RD, REZERV_PROSTORI RP'
      'where RD.REZERVACIJA_ID = RP.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RP.DOLOCILO_ID'
      '  and RP.KORISTI_OSEB = 0'
      '  and RD.DATUM_ZAC >= trunc(sysdate)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and RD.OBRAT_ID = :Obrat'
      'order by SORT'
      '')
    Left = 50
    Top = 208
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlFacilitySinhroSORT: TStringField
      FieldName = 'SORT'
      Size = 21
    end
    object sqlFacilitySinhroOPERACIJA: TFloatField
      FieldName = 'OPERACIJA'
    end
    object sqlFacilitySinhroSOBA: TFloatField
      FieldName = 'SOBA'
    end
    object sqlFacilitySinhroID: TFloatField
      FieldName = 'ID'
    end
    object sqlFacilitySinhroID_D: TFloatField
      FieldName = 'ID_D'
    end
  end
  object sqlFacilitySinhroMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select '#39'1'#39' + Cast(PROSTOR_ID as VarChar(10)) + Cast(PRIJAVA_ID a' +
        's VarChar(15)) SORT,'
      
        '       1.0 as Operacija, PROSTOR_ID Soba, PRIJAVA_ID ID, 0.0 ID_' +
        'D'
      '   from PREMESTITEV'
      '  where VRSTA_PROSTORA = 0'
      '    and VRSTA_STORITVE = 3'
      '    and STATUS = '#39'A'#39
      '    and PRIJAVLJEN = '#39'D'#39
      '    and OBRAT_ID = :Obrat'
      'union'
      
        'select '#39'2'#39' + Cast(PR.PROSTOR_ID as VarChar(10)) + Cast(PR.PRIJAV' +
        'A_ID as VarChar(15)) SORT,'
      
        '       2 as Operacija, PR.PROSTOR_ID Soba, PR.PRIJAVA_ID ID, 0.0' +
        ' ID_D'
      '   from PRIJAVA P, PREMESTITEV PR'
      '  where PR.VRSTA_PROSTORA = 0'
      '    and PR.VRSTA_STORITVE = 3'
      '    and PR.STATUS = '#39'A'#39
      '    and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '    and P.PRIJAVLJEN <> '#39'D'#39
      
        '    and ROUND(CAST(P.DATUM_ODHODA AS FLOAT),0,1) >= ROUND(CAST(G' +
        'ETDATE() AS FLOAT),0,1)'
      '    and P.OBRAT_ID = :Obrat'
      'union'
      
        'select '#39'3'#39' + Cast(cast(RD.REZERVACIJA_ID as int) as VarChar(15))' +
        ' + Cast(RP.PROSTOR_ID as VarChar(10)) SORT,'
      
        '       3.0 as Operacija, RP.PROSTOR_ID Soba,  RD.REZERVACIJA_ID ' +
        'ID, RD.DOLOCILO_ID ID_D'
      'from REZERV_DOLOCILA RD, REZERV_PROSTORI RP'
      'where RD.REZERVACIJA_ID = RP.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RP.DOLOCILO_ID'
      '  and RP.KORISTI_OSEB = 0'
      '  and RD.DATUM_ZAC >= ROUND(CAST(GETDATE() AS FLOAT),0,1)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and RD.OBRAT_ID = :Obrat'
      'order by SORT')
    Left = 164
    Top = 208
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlNeuporabna: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID, PROSTOR_ID,'
      '       DAT_NEUPORAB_OD DATUM_OD, DAT_NEUPORAB_DO DATUM_DO,'
      '       OPOMBA'
      'from PROSTOR'
      'where STATUS_N = 3'
      '  and OBRAT_ID = :Obrat'
      '')
    Left = 272
    Top = 204
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlNeuporabnaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlNeuporabnaPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlNeuporabnaDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlNeuporabnaDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlNeuporabnaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 100
    end
  end
  object SqlF_rezMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZERV_DOLOCILA.OBRAT_ID,'
      '       REZERV_DOLOCILA.REZERVACIJA_ID,'
      '       REZERV_DOLOCILA.DOLOCILO_ID,'
      '       REZERV_DOLOCILA.DATUM_ZAC as Prihod_rez,'
      '       REZERV_DOLOCILA.DATUM_KON as Odhod_rez,'
      '       0.0 as PRIJAVA_ID,'
      '       SysDate as Prihod,'
      '       SysDate as Odhod,'
      
        '       coalesce(GOST.PRIIMEK, REZERV_PROSTORI.NAZIV_OSEBA, REZER' +
        'V_DOLOCILA.NAZIV_OSEBA) as PRIIMEK,'
      '       GOST.GOST_ID,'
      '       GOST.IME,'
      '       DRZAVA.OZNAKA Drzava,'
      '   '#9'   TIP_STALNOSTI.NAZIV as Status,'
      '       PARTNER.PARTNER_ID, PARTNER.NAZIV as Skupina,'
      '       GOST.DAT_ROJSTVA as Dat_Rojen,'
      
        '       case when REZERV_DOLOCILA.KOLIKO_OSEB=REZERV_PROSTORI.KOL' +
        'IKO_OSEB'
      
        '            then REZERV_DOLOCILA.KOLIKO_OSEB-coalesce(REZERV_DOL' +
        'OCILA.KOLIKO_OTROK,0)-coalesce(KOLIKO_OTROK_1,0)-coalesce(KOLIKO' +
        '_OTROK_2,0)'
      '            else REZERV_PROSTORI.KOLIKO_OSEB end as Odrasli,'
      
        '       case when REZERV_DOLOCILA.KOLIKO_OSEB=REZERV_PROSTORI.KOL' +
        'IKO_OSEB'
      
        '            then coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0)+coales' +
        'ce(KOLIKO_OTROK_1,0)+coalesce(KOLIKO_OTROK_2,0)'
      '            else 0.0 end as Otrok,'
      '       REZERV_DOLOCILA.OPOMBA_G'
      'from REZERV_PROSTORI,'
      
        '     REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID=PARTNER.PARTNER_ID'
      
        '                     left outer join GOST on REZERV_DOLOCILA.GOS' +
        'T_ID=GOST.GOST_ID'
      
        '                     left outer join TIP_STALNOSTI on GOST.TIP_S' +
        'TALNOSTI_ID = TIP_STALNOSTI.TIP_STALNOSTI_ID and TIP_STALNOSTI.T' +
        'IP_STALNOSTI_ID <> 0'
      
        '                     left outer join DRZAVA on REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and REZERV_PROSTORI.REZERVACIJA_ID = :Rez'
      '  and REZERV_PROSTORI.DOLOCILO_ID = :Dol'
      '  and REZERV_PROSTORI.PROSTOR_ID = :Soba')
    Left = 214
    Top = 148
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
