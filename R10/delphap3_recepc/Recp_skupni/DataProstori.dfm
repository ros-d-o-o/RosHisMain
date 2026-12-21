object dmProstori: TdmProstori
  OnCreate = dmProstoriCreate
  Height = 476
  Width = 761
  object sqlMaxDatumInvr: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select Max(DATUM) as MaxDatum from INVERTI'
      'where OBRAT_ID = :Obrat'
      '  AND TIP_PROSTOR_ID = :Tip'
      '  AND PROSTOR_ID = :Soba'
      '  AND DATUM<= :Datum')
    Left = 200
    Top = 24
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Tip'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Soba'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlInverti: TFDQuery
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      'select KLJUCNO_POLJE, DATUM,'
      '       ZASEDENO, ZASEDENO_M, ZASEDENO_Z'
      'from INVERTI'
      'where KLJUCNO_POLJE >= :KljOd and'
      '      KLJUCNO_POLJE <= :KljDo')
    Left = 32
    Top = 24
    ParamData = <
      item
        Name = 'KljOd'
        DataType = ftExtended
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'KljDo'
        DataType = ftExtended
        ParamType = ptInput
        Value = 0.000000000000000000
      end>
    object sqlInvertiKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
    end
    object sqlInvertiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlInvertiZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object sqlInvertiZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object sqlInvertiZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
  end
  object sqlInverti_tip: TFDQuery
    ConnectionName = 'dbRecepc'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      'select KLJUCNO_POLJE, DATUM,'
      '       ZASEDENO, ZASEDENO_M, ZASEDENO_Z'
      'from INVERTI'
      'where KLJUCNO_POLJE >= :KljOd and'
      '      KLJUCNO_POLJE <= :KljDo')
    Left = 104
    Top = 24
    ParamData = <
      item
        Name = 'KljOd'
        DataType = ftExtended
        ParamType = ptInput
      end
      item
        Name = 'KljDo'
        DataType = ftExtended
        ParamType = ptInput
      end>
    object sqlInverti_tipKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
    end
    object sqlInverti_tipDATUM: TDateTimeField
      FieldName = 'DATUM'
      ProviderFlags = [pfInUpdate]
    end
    object sqlInverti_tipZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlInverti_tipZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
      ProviderFlags = [pfInUpdate]
    end
    object sqlInverti_tipZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
      ProviderFlags = [pfInUpdate]
    end
  end
  object sqlInvr_insert: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      'insert into INVERTI'
      '  (KLJUCNO_POLJE,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,DATUM,'
      '   KAPACITETA,ZASEDENO,KAPACITETA_L,ZASEDENO_M,ZASEDENO_Z,'
      '   REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z,'
      '   POTRJENO,POTRJENO_M,POTRJENO_Z)'
      'values'
      
        '  (round(:KLJUCNO_POLJE,0),:OBRAT_ID,:TIP_PROSTOR_ID,:PROSTOR_ID' +
        ',:DATUM,'
      '   :KAPACITETA,0,:KAPACITETA_L,0,0,0,0,0,0,0,0)')
    Left = 32
    Top = 120
    ParamData = <
      item
        Name = 'KLJUCNO_POLJE'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PROSTOR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'KAPACITETA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KAPACITETA_L'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInvr_update: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    Left = 120
    Top = 120
  end
  object sqlStatusSobe: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 32
    Top = 184
  end
  object sqlKategorijaTipa: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select KATEGORIJA_ID'
      'from TIP_PROSTOR'
      'where VRSTA_PROSTORA = :Vrsta and'
      '      TIP_PROSTOR_ID = :Tip'
      '')
    Left = 32
    Top = 248
    ParamData = <
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Tip'
        DataType = ftInteger
      end>
    object sqlKategorijaTipaKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
  object sqlNazivTipa: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select NAZIV'
      'from TIP_PROSTOR'
      'where VRSTA_PROSTORA = :Vrsta and'
      '      TIP_PROSTOR_ID = :Tip'
      '')
    Left = 128
    Top = 248
    ParamData = <
      item
        Name = 'Vrsta'
        DataType = ftInteger
      end
      item
        Name = 'Tip'
        DataType = ftInteger
      end>
    object sqlNazivTipaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object sqlInvertKred: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 32
    Top = 304
  end
  object sqlRezerv_doloc: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select REZERVACIJA_ID,DOLOCILO_ID,DATUM_ZAC,DATUM_KON,'
      '       PARTNER_ID,VRSTA_PROSTORA,TIP_PROSTORA,'
      
        '       STATUS,KOLIKO_SOB,KOLIKO_OSEB,KORISTI_OSEB,ALI_ZASEDA_LEZ' +
        ',SPOL'
      'from REZERV_DOLOCILA'
      'where OBRAT_ID=:Obrat AND'
      '      DATUM_ZAC>=:Datum'
      ''
      '')
    Left = 276
    Top = 188
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlRezerv_dolocREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_dolocDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezerv_dolocDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezerv_dolocDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlRezerv_dolocVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlRezerv_dolocTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlRezerv_dolocSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRezerv_dolocKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object sqlRezerv_dolocKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRezerv_dolocKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object sqlRezerv_dolocALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Size = 1
    end
    object sqlRezerv_dolocSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlRezerv_dolocPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
  end
  object sqlZakupi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select *'
      'from ZAKUP'
      'where OBRAT_ID=:Obrat AND'
      '      DATUM_DO>=:Datum'
      '')
    Left = 276
    Top = 236
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlZakupiPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlZakupiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlZakupiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlZakupiDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlZakupiDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlZakupiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlZakupiSTEVILO: TFloatField
      FieldName = 'STEVILO'
    end
    object sqlZakupiOPCIJA: TFloatField
      FieldName = 'OPCIJA'
    end
  end
  object sqlOcenaAlotma: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select *'
      'from OCENA_ALOTMA'
      'where OBRAT_ID=:Obrat AND'
      '      DATUM_DO>=:Datum'
      '')
    Left = 276
    Top = 284
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlOcenaAlotmaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlOcenaAlotmaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlOcenaAlotmaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlOcenaAlotmaDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlOcenaAlotmaDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlOcenaAlotmaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlOcenaAlotmaSTEVILO: TFloatField
      FieldName = 'STEVILO'
    end
  end
  object sqlZakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select MAX(KOLIKO) as KOLIKO'
      'from ('
      'select DATUM, TIP_PROSTOR_ID, sum(KOLIKO_S) KOLIKO from ('
      'select * from ('
      'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP_inv ' +
        'and inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      ZAKUP.DATUM_DO >= :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.OBRAT_ID = :Obrat AND'
      '      (ZAKUP.TIP_PROSTOR_ID = :TipP OR 0 = :TipP) AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP_inv ' +
        'and inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID' +
        ' from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND in' +
        'verti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERV_DOLOCILA.DATUM_KON >= :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      (REZERV_DOLOCILA.TIP_PROSTORA = :TipP OR 0 = :TipP) AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM'
      ')'
      'group by DATUM, TIP_PROSTOR_ID'
      ') ZAK'
      '')
    Left = 228
    Top = 86
    ParamData = <
      item
        Name = 'TipP_inv'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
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
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZakupKOLIKO: TFloatField
      FieldName = 'KOLIKO'
    end
  end
  object sqlRezerv_prostor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRSTA_PROSTORA, TIP_PROSTOR_ID, PROSTOR_ID, KOLIKO_OSEB, ' +
        'KORISTI_OSEB'
      'from REZERV_PROSTORI'
      'where VRSTA_PROSTORA = 0'
      '  and REZERVACIJA_ID = :Rez'
      '  and DOLOCILO_ID = :Dol')
    Left = 384
    Top = 190
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end
      item
        Name = 'Dol'
        DataType = ftInteger
      end>
    object sqlRezerv_prostorVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
    end
    object sqlRezerv_prostorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlRezerv_prostorPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlRezerv_prostorKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRezerv_prostorKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
  end
  object sqlInvr_Zased: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select KLJUCNO_POLJE, DATUM, KAPACITETA, KAPACITETA_L,'
      '       ZASEDENO, ZASEDENO_M, ZASEDENO_Z,'
      '       REZERVIRANO, REZERVIRANO_M, REZERVIRANO_Z,'
      '       POTRJENO, POTRJENO_M, POTRJENO_Z'
      'from INVERTI'
      'where KLJUCNO_POLJE >= :KljOd and'
      '      KLJUCNO_POLJE <= :KljDo')
    Left = 310
    Top = 24
    ParamData = <
      item
        Name = 'KljOd'
        DataType = ftExtended
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'KljDo'
        DataType = ftExtended
        ParamType = ptInput
        Value = 0.000000000000000000
      end>
    object sqlInvr_ZasedKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
    end
    object sqlInvr_ZasedDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlInvr_ZasedKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object sqlInvr_ZasedKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
    end
    object sqlInvr_ZasedZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object sqlInvr_ZasedZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'
    end
    object sqlInvr_ZasedZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'
    end
    object sqlInvr_ZasedREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'
    end
    object sqlInvr_ZasedREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'
    end
    object sqlInvr_ZasedREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'
    end
    object sqlInvr_ZasedPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
    object sqlInvr_ZasedPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'
    end
    object sqlInvr_ZasedPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'
    end
  end
  object sqlZased_obrat: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select I.DATUM,'
      '       sum(I.KAPACITETA) as KAPACITETA,'
      
        '       sum(round(I.ZASEDENO + ((I.ZASEDENO_M+I.ZASEDENO_Z) / I.K' +
        'APACITETA_L) +'
      
        '                 I.REZERVIRANO + ((I.REZERVIRANO_M+I.REZERVIRANO' +
        '_Z) / I.KAPACITETA_L) +'
      
        '                 I.POTRJENO + ((I.POTRJENO_M+I.POTRJENO_Z) / I.K' +
        'APACITETA_L))'
      '                 + (coalesce(ZAK.ZAKUP,0) * :Zakup_prm)'
      '           ) as Used,'
      '       sum(coalesce(ZAK.ZAKUP,0)) as Used_Z,'
      '       nvl(OB.PROCENT,100) PROCENT,'
      '       OB.TEKST,'
      '       S.KOLIKO_S'
      'from INVERTI I'
      '     left outer join ('
      '        select D.DATUM, PB.TIP_GOST_ID, PB.PROCENT, PB.TEKST'
      '        from DATUM D, OVERBOOKING PB,'
      
        '                   (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) NI' +
        'VO'
      '                    from DATUM D, OVERBOOKING PB'
      
        '                    where D.DATUM between PB.DATUM_OD and PB.DAT' +
        'UM_DO'
      '                      and D.DATUM between :DOd and :DDo'
      '                      and OBRAT_ID = :Obrat'
      '                    group by PB.OBRAT_ID, D.DATUM) NIVO'
      '        where PB.NIVO = NIVO.NIVO'
      '          and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '          and PB.TIP_GOST_ID <> 1'
      '          and D.DATUM = NIVO.DATUM'
      '          and D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '         ) OB on I.DATUM = OB.DATUM'
      '     left outer join'
      '        ('
      '        select DATUM,'
      '               sum(KOLIKO_S) as KOLIKO_S'
      '        from ('
      '         select DATUM.DATUM,'
      
        '                 sum(REZERV_DOLOCILA.KOLIKO_SOB - round (case wh' +
        'en REZERV_DOLOCILA.KOLIKO_OSEB<REZERV_DOLOCILA.KORISTI_OSEB then' +
        ' REZERV_DOLOCILA.KOLIKO_OSEB  else REZERV_DOLOCILA.KORISTI_OSEB ' +
        'end'
      
        '                                                         * REZER' +
        'V_DOLOCILA.KOLIKO_SOB'
      
        '                                                         / case ' +
        'when REZERV_DOLOCILA.KOLIKO_OSEB=0 then 1 else REZERV_DOLOCILA.K' +
        'OLIKO_OSEB end ) ) KOLIKO_S'
      '          from REZERV_DOLOCILA,DATUM'
      '          where REZERV_DOLOCILA.VRSTA_PROSTORA = 0'
      '            and REZERV_DOLOCILA.TIP_GOST_ID <> 1'
      '            and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      
        '            and DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AN' +
        'D REZERV_DOLOCILA.DATUM_KON-1'
      '            and REZERV_DOLOCILA.DATUM_KON > :DOd'
      '            and REZERV_DOLOCILA.DATUM_ZAC <= :DDo'
      '            and REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      '            and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '            and DATUM.datum >= :DOd'
      '            and DATUM.datum <= :DDo'
      '          group by DATUM.DATUM'
      '          union all'
      '          select DATUM.DATUM,'
      
        '                 count(distinct case when DATUM.DATUM = PRIJAVA.' +
        'DAT_ODH then NULL else PREMESTITEV.PROSTOR_ID end) as KOLIKO_S'
      '                from DATUM,PREMESTITEV,PRIJAVA'
      '               where PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '                 and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                          and (DATUM.DATUM between TRUNC (PREMES' +
        'TITEV.DAT_ZAC)'
      
        '                                      and PREMESTITEV.DAT_KON - ' +
        '1  )  )'
      '                      or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                          and (DATUM.DATUM between   TRUNC (PREM' +
        'ESTITEV.DAT_ZAC) + 1'
      
        '                                      and PREMESTITEV.DAT_KON  )' +
        '  )'
      '                      or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                          and (DATUM.DATUM between TRUNC (PREMES' +
        'TITEV.DAT_ZAC)'
      
        '                                      and PREMESTITEV.DAT_KON  )' +
        '  )  )'
      '                 and PRIJAVA.TIP_GOST_ID <> 1'
      '                 and PREMESTITEV.DAT_KON >= :DOd'
      '                 and TRUNC(PREMESTITEV.DAT_ZAC) <= :DDo'
      '                 and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '                 and PREMESTITEV.VRSTA_PROSTORA = 0'
      '                 and PREMESTITEV.VRSTA_STORITVE = 3'
      '                 and PREMESTITEV.OBRAT_ID  = :Obrat'
      '                 and DATUM.DATUM >= :DOd'
      '                 and DATUM.DATUM <= :DDo'
      '              group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      '                 PREMESTITEV.TIP_PROSTOR_ID'
      '              ) group by DATUM'
      '        ) S on OB.DATUM = S.DATUM'
      '     left outer join ('
      '      select DATUM, TIP_PROSTOR_ID, sum(KOLIKO_S) ZAKUP from ('
      '      select * from ('
      '      select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '             sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OP' +
        'CIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '      from ZAKUP, DATUM'
      '      where DATUM.DATUM >= :DOd AND'
      '            DATUM.DATUM <= :DDo AND'
      
        '            DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_D' +
        'O-1 AND'
      '            nvl(ZAKUP.PROSTOR_ID,0) = 0 AND'
      '            ZAKUP.DATUM_DO > :DOd AND'
      '            ZAKUP.DATUM_OD <= :DDo AND'
      '            ZAKUP.OBRAT_ID = :Obrat'
      '      group by ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM'
      '      ) where KOLIKO_S>0'
      '      union all'
      '      select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      '             -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM'
      '      where DATUM.DATUM >= :Dod AND'
      '            DATUM.DATUM <= :DDo AND'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 AND'
      
        '            REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGO' +
        'DBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID ' +
        'AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '            REZERV_DOLOCILA.DATUM_KON > :DOd AND'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DDo AND'
      '            REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '      group by REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM'
      '      )'
      '      group by DATUM, TIP_PROSTOR_ID'
      '      having sum(KOLIKO_S)>0'
      '     ) ZAK on I.DATUM = ZAK.DATUM'
      '          and I.TIP_PROSTOR_ID = ZAK.TIP_PROSTOR_ID'
      'where I.PROSTOR_ID=0'
      '  and I.OBRAT_ID = :Obrat'
      '  and I.DATUM >= :DOd'
      '  and I.DATUM <= :DDo'
      'group by I.DATUM, nvl(OB.PROCENT,100),OB.TEKST,'
      '       S.KOLIKO_S'
      'order by I.DATUM')
    Left = 400
    Top = 22
    ParamData = <
      item
        Name = 'Zakup_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOD'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DDO'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DANES'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object sqlZased_obratDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlZased_obratKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object sqlZased_obratUSED: TFloatField
      FieldName = 'USED'
      Origin = 'USED'
    end
    object sqlZased_obratUSED_Z: TFloatField
      FieldName = 'USED_Z'
      Origin = 'USED_Z'
    end
    object sqlZased_obratPROCENT: TFloatField
      FieldName = 'PROCENT'
      Origin = 'PROCENT'
    end
    object sqlZased_obratKOLIKO_S: TFloatField
      FieldName = 'KOLIKO_S'
      Origin = 'KOLIKO_S'
    end
    object sqlZased_obratTEKST: TStringField
      FieldName = 'TEKST'
      Origin = 'TEKST'
      Size = 500
    end
  end
  object sqlZakupPog: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select MIN(KOLIKO) as KOLIKO, MIN(KOLIKO_ZT) as KOLIKO_ZT, MIN(K' +
        'OLIKO_Z) as KOLIKO_Z'
      'from ('
      
        'select DATUM, sum(KOLIKO_S) KOLIKO, sum(KOLIKO_ZT) KOLIKO_ZT, su' +
        'm(KOLIKO_Z) KOLIKO_Z  from ('
      'select * from ('
      'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '       sum(decode(ZAKUP.TIP_PROSTOR_ID, :TipP, Decode(Sign(INVER' +
        'TI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0), 0)) ' +
        'AS KOLIKO_S,'
      
        '       sum(decode(ZAKUP.TIP_PROSTOR_ID, :TipP, Decode(Sign(INVER' +
        'TI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0), 0)) ' +
        'AS KOLIKO_ZT,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_Z'
      'from ZAKUP,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      ZAKUP.DATUM_DO >= :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.OBRAT_ID = :Obrat AND'
      '      ZAKUP.POGODBA_ID = :Pog AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM'
      ') where KOLIKO_S>0  OR KOLIKO_Z>0'
      'union all'
      'select DATUM.DATUM, :TipP,'
      '       0.0 KOLIKO, 0.0 KOLIKO_ZT, 0.0 KOLIKO_Z'
      'from DATUM'
      'where DATUM.datum >= :Datum AND'
      '      DATUM.datum <= :DatumDo'
      'union all'
      'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S, 0.0  as KOL' +
        'IKO_ZT, 0.0  as KOLIKO_Z'
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      REZERVACIJA.POGODBA_ID = :Pog AND'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERV_DOLOCILA.DATUM_KON >= :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      REZERV_DOLOCILA.TIP_PROSTORA = :TipP AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM'
      ')'
      'group by DATUM'
      ') ZAK'
      '')
    Left = 302
    Top = 86
    ParamData = <
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
      end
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
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlZakupPogKOLIKO: TFloatField
      FieldName = 'KOLIKO'
    end
    object sqlZakupPogKOLIKO_Z: TFloatField
      FieldName = 'KOLIKO_Z'
    end
    object sqlZakupPogKOLIKO_ZT: TFloatField
      FieldName = 'KOLIKO_ZT'
    end
  end
  object sqlZakupPog_AllTP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select MIN(KOLIKO) as KOLIKO, MIN(KOLIKO_ZT) as KOLIKO_ZT, MIN(K' +
        'OLIKO_Z) as KOLIKO_Z'
      'from ('
      
        'select DATUM, sum(KOLIKO_S) KOLIKO, sum(KOLIKO_ZT) KOLIKO_ZT, su' +
        'm(KOLIKO_Z) KOLIKO_Z  from ('
      'select * from ('
      'select INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S,'
      
        '       sum(decode(ZAKUP.TIP_PROSTOR_ID, :TipP, Decode(Sign(INVER' +
        'TI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA+1),1,ZAKUP.STEVILO,0), 0)) ' +
        'AS KOLIKO_ZT,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_Z'
      'from ZAKUP,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      ZAKUP.DATUM_DO >= :Datum AND'
      '      ZAKUP.DATUM_OD <= :DatumDo AND'
      '      nvl(ZAKUP.PROSTOR_ID,0) = 0 and'
      '      ZAKUP.OBRAT_ID = :Obrat AND'
      '      ZAKUP.POGODBA_ID = :Pog AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      'group by ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM'
      ') where KOLIKO_S>0  OR KOLIKO_Z>0'
      'union all'
      'select DATUM.DATUM, :TipP,'
      '       0.0 KOLIKO, 0.0 KOLIKO_ZT, 0.0 KOLIKO_Z'
      'from DATUM'
      'where DATUM.datum >= :Datum AND'
      '      DATUM.datum <= :DatumDo'
      'union all'
      'select INVERTI.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S, 0.0  as KOL' +
        'IKO_ZT, 0.0  as KOLIKO_Z'
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = :Obrat AND'
      '      inverti.datum >= :Datum AND'
      '      inverti.datum <= :DatumDo AND'
      '      REZERVACIJA.POGODBA_ID = :Pog AND'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERV_DOLOCILA.DATUM_KON >= :Datum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      'group by REZERV_DOLOCILA.TIP_PROSTORA,INVERTI.DATUM'
      ')'
      'group by DATUM'
      ') ZAK'
      '')
    Left = 394
    Top = 84
    ParamData = <
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
      end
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
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInvr_updateST: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      
        'UPDATE INVERTI SET ZASEDENO=:Z, ZASEDENO_M=:Z_M, ZASEDENO_Z=:Z_Z' +
        ' WHERE KLJUCNO_POLJE=:KLJUCNO_POLJE')
    Left = 32
    Top = 72
    ParamData = <
      item
        Name = 'Z'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Z_M'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Z_Z'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'KLJUCNO_POLJE'
        DataType = ftExtended
        ParamType = ptInput
        Value = Null
      end>
  end
  object sqlZased_obrat_Prebukiranje_old: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select I.DATUM,'
      '       nvl(PB.PROCENT,100) PROCENT,'
      '       sum(I.KAPACITETA) as KAPACITETA,'
      
        '       round(sum(I.KAPACITETA) * nvl(PB.PROCENT,100) / 100) as K' +
        'ORIG_KAP,'
      
        '       sum(round(I.ZASEDENO + ((I.ZASEDENO_M+I.ZASEDENO_Z) / I.K' +
        'APACITETA_L) +'
      
        '                 I.REZERVIRANO + ((I.REZERVIRANO_M+I.REZERVIRANO' +
        '_Z) / I.KAPACITETA_L) +'
      
        '                 I.POTRJENO + ((I.POTRJENO_M+I.POTRJENO_Z) / I.K' +
        'APACITETA_L))'
      '                 + (nvl(ZAK.ZAKUP,0) * :Zakup_prm)'
      '           ) as Used'
      'from INVERTI I,'
      '     (select DATUM, TIP_PROSTOR_ID, sum(KOLIKO_S) ZAKUP from ('
      '      select * from ('
      '      select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '             sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OP' +
        'CIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '      from ZAKUP, DATUM'
      '      where DATUM.DATUM >= :Datum AND'
      '            DATUM.DATUM <= :DatumDo AND'
      
        '            DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_D' +
        'O-1 AND'
      '            nvl(ZAKUP.PROSTOR_ID,0) = 0 AND'
      '            (ZAKUP.TIP_PROSTOR_ID = :TipP OR 0 = :TipP) AND'
      '            ZAKUP.DATUM_DO > :Datum AND'
      '            ZAKUP.DATUM_OD <= :DatumDo AND'
      '            ZAKUP.OBRAT_ID = :Obrat'
      '      group by ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM'
      '      ) where KOLIKO_S>0'
      '      union all'
      '      select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      '             -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM'
      '      where DATUM.DATUM >= :Datum AND'
      '            DATUM.DATUM <= :DatumDo AND'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 AND'
      
        '            REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGO' +
        'DBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID ' +
        'AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      
        '            (REZERV_DOLOCILA.TIP_PROSTORA = :TipP OR 0 = :TipP) ' +
        'AND'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '            REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '            REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '      group by REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM'
      #9'  )'
      '      group by DATUM, TIP_PROSTOR_ID'
      '      having sum(KOLIKO_S)>0'
      #9' ) ZAK,'
      '     (select PB.OBRAT_ID, D.DATUM, PB.PROCENT'
      '      from DATUM D, PREBUKIRANJE PB,'
      '           (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) NIVO'
      '            from DATUM D, PREBUKIRANJE PB'
      '            where D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '            group by PB.OBRAT_ID, D.DATUM) NIVO'
      '      where PB.NIVO = NIVO.NIVO'
      '        and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '        and D.DATUM = NIVO.DATUM'
      '        and D.DATUM between PB.DATUM_OD and PB.DATUM_DO) PB'
      'where I.OBRAT_ID = PB.OBRAT_ID(+)'
      '  and I.DATUM = PB.DATUM(+)'
      '  and I.DATUM = ZAK.DATUM(+)'
      '  and I.TIP_PROSTOR_ID = ZAK.TIP_PROSTOR_ID(+)'
      '  and I.PROSTOR_ID=0'
      '  and I.OBRAT_ID = :Obrat'
      '  and I.DATUM >= :Datum'
      '  and I.DATUM <= :DatumDo'
      'group by I.DATUM, PB.PROCENT'
      'order by I.DATUM')
    Left = 616
    Top = 70
    ParamData = <
      item
        Name = 'Zakup_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlZased_obrat_OVERBOOKING_old: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select I.DATUM,'
      '       nvl(OB.PROCENT,100) PROCENT,'
      '       sum(I.KAPACITETA) as KAPACITETA,'
      
        '       round(sum(I.KAPACITETA) * nvl(OB.PROCENT,100) / 100) as K' +
        'ORIG_KAP,'
      
        '       sum(round(I.ZASEDENO + ((I.ZASEDENO_M+I.ZASEDENO_Z) / I.K' +
        'APACITETA_L) +'
      
        '                 I.REZERVIRANO + ((I.REZERVIRANO_M+I.REZERVIRANO' +
        '_Z) / I.KAPACITETA_L) +'
      
        '                 I.POTRJENO + ((I.POTRJENO_M+I.POTRJENO_Z) / I.K' +
        'APACITETA_L))'
      '                 + (coalesce(ZAK.ZAKUP,0) * :Zakup_prm)'
      '           ) as Used,'
      '       sum(coalesce(ZAK.ZAKUP,0)) as Used_Z'
      'from INVERTI I'
      '     left outer join ('
      
        '      select PB.OBRAT_ID, D.DATUM, PB.TIP_PROSTOR_ID, PB.TIP_GOS' +
        'T_ID, PB.PROCENT'
      '      from DATUM D, OVERBOOKING PB,'
      '           (select PB.OBRAT_ID, D.DATUM, MAX(PB.NIVO) NIVO'
      '            from DATUM D, OVERBOOKING PB'
      '            where D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '              and D.DATUM between :Datum and :DatumDo'
      '              and OBRAT_ID = :Obrat'
      '            group by PB.OBRAT_ID, D.DATUM) NIVO'
      '      where PB.NIVO = NIVO.NIVO'
      '        and PB.OBRAT_ID = NIVO.OBRAT_ID'
      '        and D.DATUM = NIVO.DATUM'
      '        and D.DATUM between PB.DATUM_OD and PB.DATUM_DO'
      '        and (PB.TIP_PROSTOR_ID = :TP OR PB.TIP_PROSTOR_ID = 0)'
      '        and (PB.TIP_GOST_ID = :TG OR PB.TIP_GOST_ID = 0)'
      '     ) OB on I.OBRAT_ID = OB.OBRAT_ID'
      '         and I.DATUM = OB.DATUM'
      '     left outer join ('
      '      select DATUM, TIP_PROSTOR_ID, sum(KOLIKO_S) ZAKUP from ('
      '      select * from ('
      '      select DATUM.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '             sum(Decode(Sign(DATUM.DATUM-Trunc(SysDate)-ZAKUP.OP' +
        'CIJA+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      '      from ZAKUP, DATUM'
      '      where DATUM.DATUM >= :Datum AND'
      '            DATUM.DATUM <= :DatumDo AND'
      
        '            DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_D' +
        'O-1 AND'
      '            nvl(ZAKUP.PROSTOR_ID,0) = 0 AND'
      '            ZAKUP.DATUM_DO > :Datum AND'
      '            ZAKUP.DATUM_OD <= :DatumDo AND'
      '            ZAKUP.OBRAT_ID = :Obrat'
      '      group by ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM'
      '      ) where KOLIKO_S>0'
      '      union all'
      '      select DATUM.DATUM, REZERV_DOLOCILA.TIP_PROSTORA,'
      '             -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      '      from REZERV_DOLOCILA,REZERVACIJA,DATUM'
      '      where DATUM.DATUM >= :Datum AND'
      '            DATUM.DATUM <= :DatumDo AND'
      
        '            DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND RE' +
        'ZERV_DOLOCILA.DATUM_KON-1 AND'
      
        '            REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGO' +
        'DBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID ' +
        'AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and'
      
        '            REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVA' +
        'CIJA_ID and'
      '            nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '            REZERV_DOLOCILA.DATUM_KON > :Datum AND'
      '            REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo AND'
      '            REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      '      group by REZERV_DOLOCILA.TIP_PROSTORA,DATUM.DATUM'
      #9'  )'
      '      group by DATUM, TIP_PROSTOR_ID'
      '      having sum(KOLIKO_S)>0'
      #9' ) ZAK on I.DATUM = ZAK.DATUM'
      '          and I.TIP_PROSTOR_ID = ZAK.TIP_PROSTOR_ID'
      'where I.PROSTOR_ID=0'
      '  and I.OBRAT_ID = :Obrat'
      '  and I.DATUM >= :Datum'
      '  and I.DATUM <= :DatumDo'
      
        '  and case when coalesce(OB.TIP_PROSTOR_ID,0)=0 then 0 else I.TI' +
        'P_PROSTOR_ID end = coalesce(OB.TIP_PROSTOR_ID,0)'
      'group by I.DATUM, nvl(OB.PROCENT,100)'
      'order by I.DATUM'
      '')
    Left = 616
    Top = 22
    ParamData = <
      item
        Name = 'Zakup_prm'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TG'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object tblProstor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select *'
      'from PROSTOR'
      'where VRSTA_PROSTORA = 0'
      '  and OBRAT_ID = :Obrat'
      'order by TIP_PROSTOR_ID,PROSTOR_ID')
    Left = 584
    Top = 256
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlInverti_obrat: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DISTINCT TIP_PROSTOR_ID, PROSTOR_ID'
      'FROM INVERTI'
      'WHERE OBRAT_ID=:Obrat'
      '  AND DATUM>=:Dan'
      '  AND PROSTOR_ID=0')
    Left = 656
    Top = 256
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAN'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlInverti_obratTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlInverti_obratPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      Required = True
    end
  end
  object sqlInvr_sobatip: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DATUM,KAPACITETA,KAPACITETA_L FROM INVERTI'
      'WHERE  DATUM= (SELECT MAX(DATUM) FROM INVERTI'
      '               WHERE OBRAT_ID=:Obrat AND'
      '                     TIP_PROSTOR_ID=:Tip AND'
      '                     PROSTOR_ID=:Soba)       AND'
      '       OBRAT_ID=:Obrat AND'
      '       TIP_PROSTOR_ID=:Tip AND'
      '       PROSTOR_ID=:Soba')
    Left = 656
    Top = 312
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP'
        ParamType = ptInput
      end
      item
        Name = 'SOBA'
        ParamType = ptInput
      end>
  end
  object tblInvr_polni: TFDQuery
    ConnectionName = 'dbRecepc'
    UpdateOptions.KeyFields = 'KLJUCNO_POLJE'
    SQL.Strings = (
      'select *'
      'from INVERTI'
      'where KLJUCNO_POLJE = :KljucnoPolje')
    Left = 584
    Top = 368
    ParamData = <
      item
        Name = 'KLJUCNOPOLJE'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object tblInvr_polniKLJUCNO_POLJE: TFloatField
      FieldName = 'KLJUCNO_POLJE'
      Origin = 'KLJUCNO_POLJE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object tblInvr_polniKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
      Origin = 'KAPACITETA'
    end
    object tblInvr_polniKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Origin = 'KAPACITETA_L'
    end
  end
  object sqlNeuporabne: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select OBRAT_ID, TIP_PROSTOR_ID, PROSTOR_ID,'
      '       STATUS_PROSTOR, STATUS_Z, STATUS_N,'
      '       DAT_NEUPORAB_OD, DAT_NEUPORAB_DO'
      'from PROSTOR'
      'where VRSTA_PROSTORA = 0'
      '  and STATUS_N = 3'
      '  and OBRAT_ID = :Obrat'
      '  and DAT_NEUPORAB_DO > :Datum'
      'union'
      'select P.OBRAT_ID, P.TIP_PROSTOR_ID, P.PROSTOR_ID,'
      '       P.STATUS_PROSTOR, P.STATUS_Z, P.STATUS_N,'
      '       PS.DATUM_OD DAT_NEUPORAB_OD, PS.DATUM_DO DAT_NEUPORAB_DO'
      'from PROSTOR_STANJE PS'
      
        '     join PROSTOR P on P.VRSTA_PROSTORA=PS.VRSTA_PROSTORA and P.' +
        'PROSTOR_ID=PS.PROSTOR_ID and P.OBRAT_ID=PS.OBRAT_ID'
      'where PS.VRSTA_PROSTORA = 0'
      '  and PS.STATUS = 3'
      '  and PS.OBRAT_ID = :Obrat'
      '  and PS.DATUM_DO > :Datum'
      '')
    Left = 656
    Top = 368
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlNeuporabneOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqlNeuporabneTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
    object sqlNeuporabnePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      Required = True
    end
    object sqlNeuporabneSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Origin = 'STATUS_PROSTOR'
    end
    object sqlNeuporabneSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
      Origin = 'STATUS_Z'
    end
    object sqlNeuporabneSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
      Origin = 'STATUS_N'
    end
    object sqlNeuporabneDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
      Origin = 'DAT_NEUPORAB_OD'
    end
    object sqlNeuporabneDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
      Origin = 'DAT_NEUPORAB_DO'
    end
  end
end
