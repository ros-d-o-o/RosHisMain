object dmOdjava: TdmOdjava
  OnCreate = DataModuleCreate
  Height = 693
  Width = 806
  object dsRacuni_stor: TDataSource
    DataSet = tblRacuni_stor
    Left = 100
    Top = 60
  end
  object dsRacuni_plac: TDataSource
    DataSet = tblRacuni_plac
    Left = 288
    Top = 60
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
    Caption = 'Pregled gostov'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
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
      'SELECT PR.PRIJAVA_ID'
      '  FROM PREMESTITEV PR, PRIJAVA P'
      ' WHERE P.PRIJAVLJEN = '#39'D'#39
      '   AND PR.PRIJAVA_ID = P.PRIJAVA_ID'
      '   AND PR.VRSTA_STORITVE = 3'
      '   AND PR.STATUS = '#39'A'#39
      '   AND PR.OBRAT_ID = :Obrat'
      '   AND PR.PROSTOR_ID = :Soba')
    Left = 128
    Top = 272
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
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
    Top = 156
    ParamData = <
      item
        Name = 'Stat'
        DataType = ftInteger
      end
      item
        Name = 'VrsOd'
        DataType = ftInteger
      end
      item
        Name = 'VrsDo'
        DataType = ftInteger
      end
      item
        Name = 'Rac'
        DataType = ftInteger
      end
      item
        Name = 'Zap'
        DataType = ftInteger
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
      'select PRIJAVA.PRIJAVA_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH'
      'from PRIJAVA'
      
        '     inner join REZERV_DOLOCILA on REZERV_DOLOCILA.REZERVACIJA_I' +
        'D = PRIJAVA.REZERVACIJA_ID'
      
        '                                    and REZERV_DOLOCILA.DOLOCILO' +
        '_ID = PRIJAVA.POSTAVKA_ID'
      
        '     inner join REZERVACIJA on REZERVACIJA.REZERVACIJA_ID = PRIJ' +
        'AVA.REZERVACIJA_ID'
      'where PRIJAVA.OBRAT_ID=:Obrat and'
      '      PRIJAVA.SKUPINA_ID=:Skup and'
      '      PRIJAVA.REZERVACIJA_ID=:Rez and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.GOST_ID <> 0 and'
      
        '      (0=:Placnik OR coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZ' +
        'ERVACIJA.NAR_PARTNER_ID,REZERVACIJA.PARTNER_ID)=:Placnik)')
    Left = 32
    Top = 272
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SKUP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PLACNIK'
        DataType = ftInteger
        ParamType = ptInput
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
    Left = 264
    Top = 220
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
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
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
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
        Name = 'Prijava'
        DataType = ftInteger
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
        Name = 'Prijava'
        DataType = ftInteger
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
    Left = 334
    Top = 266
    ParamData = <
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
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
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
      end
      item
        Name = 'Soba'
        DataType = ftInteger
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
        Name = 'Obrat'
        DataType = ftInteger
        Value = 2101011
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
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
      '  and coalesce(POPUST.NEAKTIVNO,'#39'0'#39')<>'#39'1'#39
      'order by POPUST.NAZIV')
    Left = 506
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
    Left = 560
    Top = 18
    ParamData = <
      item
        Name = 'TipG'
      end
      item
        Name = 'Obrat'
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
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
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
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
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
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Pog'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Stor'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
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
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;POZICIJA'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, min(POZICIJA) as POZICIJA,'
      
        '       VRSTA_STORITVE, STORITEV_ID, round(CENA_SIT,3) as CENA_SI' +
        'T, round(CENA_VLT,3) as CENA_VLT, sum(KOLICINA) as KOLICINA, VAL' +
        'UTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC, VREDNOST_POPUSTA,'
      
        '       CENIK_AI, min(DATUM) as DATUM, IZPIS_DANE, VEZA_ID, STR_M' +
        'ESTO_ID, BON_ID, round(CENA_ORG,3) as CENA_ORG, DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, KORISTI_' +
        'CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, min(PRIJA' +
        'VA_ID) as PRIJAVA_ID'
      'from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      '  and VRSTA_STORITVE in (3,4)'
      'group by'
      '        RACUN_ID, RACUN_ZAP,'
      
        '       VRSTA_STORITVE, STORITEV_ID, round(CENA_SIT,3), round(CEN' +
        'A_VLT,3), VALUTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC, VREDNOST_POPUSTA,'
      
        '       CENIK_AI, IZPIS_DANE, VEZA_ID, STR_MESTO_ID, BON_ID, roun' +
        'd(CENA_ORG,3), DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, KORISTI_' +
        'CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1'
      'union all'
      'select RACUN_ID, RACUN_ZAP, POZICIJA,'
      
        '       VRSTA_STORITVE, STORITEV_ID, CENA_SIT, CENA_VLT, KOLICINA' +
        ', VALUTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC, VREDNOST_POPUSTA,'
      
        '       CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID, STR_MESTO_ID, BON_I' +
        'D, CENA_ORG, DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, KORISTI_' +
        'CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, PRIJAVA_I' +
        'D'
      'from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      '  and VRSTA_STORITVE not in (3,4)'
      'order by'
      '  VRSTA_STORITVE,STORITEV_ID,CENA_SIT')
    Left = 100
    Top = 16
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblRacuni_storRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuni_storRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuni_storSTATUS: TFloatField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblRacuni_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblRacuni_storCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_storCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_storKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storCENA_TAKSE: TFloatField
      FieldName = 'CENA_TAKSE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storPOZICIJA: TFloatField
      FieldName = 'POZICIJA'
    end
    object tblRacuni_storTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storNazivStoritve: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivStoritve'
      ProviderFlags = [pfInUpdate]
      Size = 60
      Calculated = True
    end
    object tblRacuni_storZnesekStoritve: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekStoritve'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
      Calculated = True
    end
    object tblRacuni_storZnesekStor_VLT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekStor_VLT'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
      Calculated = True
    end
    object tblRacuni_storTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVREDNOST_POPUSTA: TFloatField
      FieldName = 'VREDNOST_POPUSTA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storDATUM: TDateTimeField
      FieldName = 'DATUM'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVEZA_ID: TFloatField
      FieldName = 'VEZA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storStrMesto: TStringField
      FieldKind = fkCalculated
      FieldName = 'StrMesto'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_storBON_ID: TStringField
      FieldName = 'BON_ID'
      ProviderFlags = [pfInUpdate]
      Size = 24
    end
    object tblRacuni_storCENA_ORG: TFloatField
      FieldName = 'CENA_ORG'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVRED_CRM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VRED_CRM'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storCENA_CRM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CENA_CRM'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblRacuni_storKORISTI_CRM: TFloatField
      FieldName = 'KORISTI_CRM'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_storWLAN_ID: TFloatField
      FieldName = 'WLAN_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      Origin = 'IZPIS_DANE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storHK_RACUN_ID: TFloatField
      FieldName = 'HK_RACUN_ID'
      Origin = 'HK_RACUN_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      Origin = 'OBLIKA_STORITVE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_storVREDNOST_POPUSTA_1: TFloatField
      FieldName = 'VREDNOST_POPUSTA_1'
      Origin = 'VREDNOST_POPUSTA_1'
      ProviderFlags = [pfInUpdate]
    end
  end
  object tblPrijave: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID'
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Prij'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblPrijaveOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijaveGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijavePOSTAVKA_ID: TFloatField
      FieldName = 'POSTAVKA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijaveTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijaveALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijaveOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijaveFIKSNA_CENA: TStringField
      FieldName = 'FIKSNA_CENA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijaveTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveOPOMBA: TStringField
      FieldName = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object tblPrijaveDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveDATUM_ODHODA: TDateTimeField
      FieldName = 'DATUM_ODHODA'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijavePLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveDATUM_PRIHODA: TDateTimeField
      FieldName = 'DATUM_PRIHODA'
      Origin = 'DATUM_PRIHODA'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveZAPORED_DT_ID: TFloatField
      FieldName = 'ZAPORED_DT_ID'
      Origin = 'ZAPORED_DT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Origin = 'TIP_PK_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveSTOP_PAY_TV: TStringField
      FieldName = 'STOP_PAY_TV'
      Origin = 'STOP_PAY_TV'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object tblPrijaveSTOP_VIEW_BILL: TStringField
      FieldName = 'STOP_VIEW_BILL'
      Origin = 'STOP_VIEW_BILL'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijavePRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
      Origin = 'PRIPADNOST'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object tblPrijaveNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
      Origin = 'NOSILEC_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijaveKK_1: TStringField
      FieldName = 'KK_1'
      Origin = 'KK_1'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object tblPrijaveKK_2: TStringField
      FieldName = 'KK_2'
      Origin = 'KK_2'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblPrijaveKK_VELJ: TStringField
      FieldName = 'KK_VELJ'
      Origin = 'KK_VELJ'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblPrijavePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
      ProviderFlags = [pfInUpdate]
    end
  end
  object tblPrijave_gib: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;PREMESTITEV_ID'
    SQL.Strings = (
      'select * from PREMESTITEV'
      'where PRIJAVA_ID=:Prij'
      'order by PRIJAVA_ID,PREMESTITEV_ID'
      '')
    Left = 96
    Top = 210
    ParamData = <
      item
        Name = 'Prij'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblPrijave_gibPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijave_gibPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
    end
    object tblPrijave_gibOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibSTATUS: TStringField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijave_gibDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibAG_POPUST_ID: TFloatField
      FieldName = 'AG_POPUST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibAG_POPUST_ODS: TFloatField
      FieldName = 'AG_POPUST_ODS'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblPrijave_gibKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibOBROKI: TStringField
      FieldName = 'OBROKI'
      ProviderFlags = [pfInUpdate]
      Size = 3
    end
    object tblPrijave_gibRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblPrijave_gibWLAN_ID: TFloatField
      FieldName = 'WLAN_ID'
      Origin = 'WLAN_ID'
      ProviderFlags = [pfInUpdate]
    end
  end
  object wtblTip_placil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select * from PLACILO where ZAVEZANEC in (0,1) order by TIP_PLAC' +
        'ILO')
    Left = 560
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
    Left = 416
    Top = 216
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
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
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;POZICIJA;TIP_PLACILO_ID'
    SQL.Strings = (
      'SELECT * FROM RACUNI_PLACILA'
      'WHERE RACUN_ID=:Rac AND RACUN_ZAP=:Zap'
      'ORDER BY TIP_PLACILO_ID,PARTNER_ID,POZICIJA')
    Left = 286
    Top = 12
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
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
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuni_placZNESEK: TFloatField
      FieldName = 'ZNESEK'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placSTATUS: TFloatField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuni_placDEVIZNI_NETO_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_NETO_ZNESEK'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuni_placVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placDATUM_UPDATE: TDateTimeField
      FieldName = 'DATUM_UPDATE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placOznakaValute: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'OznakaValute'
      ProviderFlags = [pfInUpdate]
      Size = 5
      Calculated = True
    end
    object tblRacuni_placNazivPartnerja: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivPartnerja'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivPlacila: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'NazivPlacila'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object tblRacuni_placPopust_id: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Popust_id'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object tblRacuni_placSTEVILKA_RACUNA_EMA: TFloatField
      FieldName = 'STEVILKA_RACUNA_EMA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placDatumObroka: TDateField
      DisplayLabel = ' '
      FieldKind = fkCalculated
      FieldName = 'DatumObroka'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object tblRacuni_placPREJEMEK: TFloatField
      FieldName = 'PREJEMEK'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placTECAJ: TFloatField
      FieldName = 'TECAJ'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placRCP_PLACILO_ID: TFloatField
      FieldName = 'RCP_PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placVRSTA_REKLAME: TFloatField
      FieldName = 'VRSTA_REKLAME'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placSTR_MESTO: TFloatField
      FieldName = 'STR_MESTO'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placLIKVIDATOR: TFloatField
      FieldName = 'LIKVIDATOR'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placSTAT_NALOG: TFloatField
      FieldName = 'STAT_NALOG'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placNazivVrstaReklame: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivVrstaReklame'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStrMesto: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivStrMesto'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivLikvidator: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivLikvidator'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_placNazivStatNalog: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivStatNalog'
      ProviderFlags = [pfInUpdate]
      Size = 30
      Calculated = True
    end
    object tblRacuni_placPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placZNESEK_1: TFloatField
      FieldName = 'ZNESEK_1'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placMetoda: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Metoda'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object tblRacuni_placCMP_GOST_ID: TFloatField
      FieldName = 'CMP_GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placRACUN_AVANSI_ID: TFloatField
      FieldName = 'RACUN_AVANSI_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placF_PLAC: TStringField
      FieldKind = fkCalculated
      FieldName = 'F_PLAC'
      ProviderFlags = [pfInUpdate]
      Size = 5
      Calculated = True
    end
    object tblRacuni_placNazivAkcije: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivAkcije'
      ProviderFlags = [pfInUpdate]
      Calculated = True
    end
    object tblRacuni_placTRAN_ID: TFloatField
      FieldName = 'TRAN_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placF_STATUS: TStringField
      FieldName = 'F_STATUS'
      Origin = 'F_STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblRacuni_placF_VEZA: TStringField
      FieldName = 'F_VEZA'
      Origin = 'F_VEZA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placCMP_GOST_NAZIV: TStringField
      FieldName = 'CMP_GOST_NAZIV'
      Origin = 'CMP_GOST_NAZIV'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object tblRacuni_placCMP_VR_AWARD: TFloatField
      FieldName = 'CMP_VR_AWARD'
      Origin = 'CMP_VR_AWARD'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placCMP_TOCKE: TFloatField
      FieldName = 'CMP_TOCKE'
      Origin = 'CMP_TOCKE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuni_placPRIZE_ID: TStringField
      FieldName = 'PRIZE_ID'
      Origin = 'PRIZE_ID'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object tblRacuni_placM_REF: TStringField
      FieldName = 'M_REF'
      Origin = 'M_REF'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object tblRacuni_placNAPITNINA: TFloatField
      FieldName = 'NAPITNINA'
      Origin = 'NAPITNINA'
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
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object tblRacuni_pom: TFDQuery
    ConnectionName = 'DBRECEPC'
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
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
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object tblRacuni_pomRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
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
      'union'
      'select POPUST.POPUST_ID, POPUST.NAZIV,'
      '       POGODBA_POPUSTI.ODSTOTEK,'
      '       VRSTA_STORITVE.NAZIV as STATUS'
      'from POGODBA_POPUSTI,POPUST,VRSTA_STORITVE'
      'where POGODBA_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '  and POPUST.STATUS = VRSTA_STORITVE.VRSTA_STORITVE'
      '  and POPUST.VRSTA = '#39'R'#39
      '  and POGODBA_POPUSTI.POG_REZ_ID = :Pog'
      'order by NAZIV'
      '')
    Left = 620
    Top = 18
    ParamData = <
      item
        Name = 'Obrat'
        ParamType = ptInput
      end
      item
        Name = 'POG'
        ParamType = ptInput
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
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36642d
      end
      item
        Name = 'Stat'
        DataType = ftString
        ParamType = ptInput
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
    Connection = dmBazeRos.dbRecepcija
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
      
        '       PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID, PREMESTI' +
        'TEV.PAKET_DS,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V'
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
      
        '       PREMESTITEV.POGODBA_ID, PREMESTITEV.RECEPTOR_ID, PREMESTI' +
        'TEV.PAKET_DS,'
      
        '       PREMESTITEV.KUHINJA_ID, PREMESTITEV.KUHINJA_ID_K, PREMEST' +
        'ITEV.KUHINJA_ID_V'
      'from PREMESTITEV'
      'where PRIJAVA_ID=:Prij'
      '  and VRSTA_STORITVE<>3'
      'order by PRIJAVA_ID,PREMESTITEV_ID')
    Left = 178
    Top = 208
    ParamData = <
      item
        Name = 'Prij'
        DataType = ftInteger
        ParamType = ptInput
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
    object sqlPremest_obrPAKET_DS: TFloatField
      FieldName = 'PAKET_DS'
      Origin = 'PAKET_DS'
    end
    object sqlPremest_obrKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlPremest_obrKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlPremest_obrKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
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
    Left = 402
    Top = 14
    ParamData = <
      item
        Name = 'Valuta'
        DataType = ftInteger
      end
      item
        Name = 'R_id'
        DataType = ftInteger
      end
      item
        Name = 'R_zap'
        DataType = ftInteger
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
    Left = 404
    Top = 68
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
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
    Left = 414
    Top = 112
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'Oblika'
        ParamType = ptInput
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
  object sqlD_P_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.VRSTA_STORITVE, A.STORITEV_ID, A.TARIFA_ID, TARIFA.DAVE' +
        'K_PROC, sum(A.Vr_ZA_VPIS) as CENA'
      'from ('
      
        'select case when CENIK_SEST.IZPIS_DANE=0 then CENIK_SEST.VRSTA_S' +
        'TORITVE else CENIK.VRSTA_STORITVE end as VRSTA_STORITVE,'
      
        '       case when CENIK_SEST.IZPIS_DANE=0 then CENIK_SEST.STORITE' +
        'V_ID else CENIK.STORITEV_ID end as STORITEV_ID,'
      '       STORITEV.TARIFA_ID,'
      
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
    Left = 474
    Top = 110
    ParamData = <
      item
        Name = 'VrPaket'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'Oblika'
        ParamType = ptInput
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
      
        '       CASE WHEN COALESCE (RACUN_STORITVE.KORISTI_CRM,0)<>0 THEN' +
        ' '#39'D'#39' ELSE '#39#39' END as INTERNI_POPUST_L,'
      '       SkupVred.VREDNOST, SkupVred.VREDNOST as VREDNOSTAll,'
      
        '       SkupVred.VREDNOST as VREDNOSTSM5, SkupVred.VREDNOST as Vr' +
        'ednostSM5_ID, 0.0 PlacBU, 0.0 as Pop_BU, 0.0 PlacBU_All'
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
      '                END'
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
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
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
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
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
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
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
        Name = 'G_id'
        DataType = ftFloat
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
        Name = 'Zaokrozi_gor'
        ParamType = ptInput
      end
      item
        Name = 'VR_dolg'
        ParamType = ptInput
      end
      item
        Name = 'VR_racuna'
        ParamType = ptInput
      end
      item
        Name = 'VR_plac'
        ParamType = ptInput
      end
      item
        Name = 'Rac_id'
        ParamType = ptInput
      end
      item
        Name = 'Rac_zap'
        ParamType = ptInput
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
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Soba'
        DataType = ftInteger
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
        Name = 'Rac_id'
      end
      item
        Name = 'Rac_zap'
      end>
  end
  object sqlStor_prize: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 188
    Top = 468
  end
  object tblRacuni: TFDQuery
    BeforePost = tblRacuniBeforePost
    OnCalcFields = tblRacuniCalcFields
    OnEditError = tblRacuniPostError
    OnNewRecord = tblRacuniNewRecord
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP'
    SQL.Strings = (
      
        'select  RACUN_ID, RACUN_ZAP, HOTEL_PROST, STATUS, PRIJAVA_ID, GO' +
        'ST_ID, OBRAT_ID, OSEBA_ID,'
      '        DATUM_OD, DATUM_DO, DATUM_RACUNA,'
      
        '        POPUST_ID_1, PROC_POPUST_1, VR_PROC_POPUST_1, ZNESEK_POP' +
        'UST_1,'
      
        '        POPUST_ID_2, PROC_POPUST_2, VR_PROC_POPUST_2, ZNESEK_POP' +
        'UST_2,'
      
        '        POPUST_ID_3, PROC_POPUST_3, VR_PROC_POPUST_3, ZNESEK_POP' +
        'UST_3,'
      
        '        POPUST_ID_4, PROC_POPUST_4, VR_PROC_POPUST_4, ZNESEK_POP' +
        'UST_4,'
      '        VRED_DAJATEV, STARI_DOLG, DOLG_RACUNA, ZNESEK_RACUNA,'
      '        TIP_PLACILO_ID, PARTNER_ID, NAZIV_GOST, DAVCNASTEVILKA,'
      
        '        NAZIV_PARTNER, NASLOV_PARTNER, KRAJ_PARTNER, SKUPINA_ID,' +
        ' OPOMBA,'
      '        F_STATUS, F_VEZA, DOKUMENT_ID, DAVCNAST,'
      '        NOSILEC_ID, VRSTA, ROK_PLACILA, DATUM_DDV, F_AI,'
      '        DATUM_OD_IZP, DATUM_DO_IZP, PROSTOR_ID,'
      '        CRM_ID, VRSTA_PROMETA_ID, JEZIK_SK,'
      
        '        F_POS_ID, F_OZNAKA_DU, F_POSLOVNI_PROSTOR_ID, F_PODPIS, ' +
        'F_STEVILKA_RACUNA,'
      '        LYONESS_ID,'
      
        '        F_DATUMIZDAJE_VKR, F_STEVILKA_VKR, F_SET_VKR, F_SERIAL_V' +
        'KR,'
      
        '        STKOPIJ, STORNO_RACUN_ID, STORNO_RACUN_ZAP, FISKALIZACIJ' +
        'A, CMP_TOCKE,TUJA_SIFRA,'
      '        CRM_TOCKE, CRM_KORISTI, CRM_STANJE, CRM_DELITEV_TOCK,'
      '        N_DATUMURA, N_ZNESEK, N_PLACILO, N_POTRDITEV'
      'from RACUNI'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap')
    Left = 20
    Top = 28
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object tblRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PRIJAVA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      ProviderFlags = [pfInUpdate]
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuniDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      ProviderFlags = [pfInUpdate]
      EditMask = '!99/99/0000;1; '
    end
    object tblRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
      ProviderFlags = [pfInUpdate]
      EditMask = '!99/99/00;1;_'
    end
    object tblRacuniPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##0.00'
    end
    object tblRacuniVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##0.00'
    end
    object tblRacuniVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##0.00'
    end
    object tblRacuniVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##0.00'
    end
    object tblRacuniVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniVRED_DAJATEV: TFloatField
      FieldName = 'VRED_DAJATEV'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniSTARI_DOLG: TFloatField
      FieldName = 'STARI_DOLG'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniImeGosta: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'ImeGosta'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblRacuniSobaGosta: TFloatField
      Alignment = taLeftJustify
      FieldKind = fkInternalCalc
      FieldName = 'SobaGosta'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPlacano: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'Placano'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniSkupajStoritve: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'SkupajStoritve'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniVmesZn_Pop_1: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'VmesZn_Pop_1'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniVmesZn_Pop_2: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'VmesZn_Pop_2'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniVmesZn_Pop_3: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'VmesZn_Pop_3'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniVmesZn_Pop_4: TFloatField
      FieldKind = fkInternalCalc
      FieldName = 'VmesZn_Pop_4'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
    end
    object tblRacuniNazivPopusta_1: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NazivPopusta_1'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniNazivPopusta_2: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NazivPopusta_2'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniNazivPopusta_3: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NazivPopusta_3'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniNazivPopusta_4: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NazivPopusta_4'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniStatusPopusta_1: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'StatusPopusta_1'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniStatusPopusta_2: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'StatusPopusta_2'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniStatusPopusta_3: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'StatusPopusta_3'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniStatusPopusta_4: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'StatusPopusta_4'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniBivaOd: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'BivaOd'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniBivaDo: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'BivaDo'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniJezikovnaSkupina: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'JezikovnaSkupina'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniValutaObracuna: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'ValutaObracuna'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniOpisRac_Dob: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'OpisRac_Dob'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniOpisGosta: TStringField
      DisplayWidth = 90
      FieldKind = fkInternalCalc
      FieldName = 'OpisGosta'
      ProviderFlags = [pfInUpdate]
      Size = 90
    end
    object tblRacuniOpisH_P: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'OpisH_P'
    end
    object tblRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniImeSkupine: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'ImeSkupine'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniOpombaGosta: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'OpombaGosta'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object tblRacuniDAVCNASTEVILKA: TFloatField
      FieldName = 'DAVCNASTEVILKA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniNAZIV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV_PARTNER'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object tblRacuniNASLOV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NASLOV_PARTNER'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object tblRacuniKRAJ_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'KRAJ_PARTNER'
      ProviderFlags = [pfInUpdate]
      Size = 80
    end
    object tblRacuniNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object tblRacuniSKUPINA_ID: TFloatField
      FieldName = 'SKUPINA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniTipGosta: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'TipGosta'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniOPOMBA: TStringField
      FieldName = 'OPOMBA'
      ProviderFlags = [pfInUpdate]
      Size = 150
    end
    object tblRacuniDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniTipPrograma: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'TipPrograma'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniDAVCNAST: TStringField
      FieldName = 'DAVCNAST'
      ProviderFlags = [pfInUpdate]
      Size = 24
    end
    object tblRacuniNOSILEC_ID: TFloatField
      FieldName = 'NOSILEC_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniROK_PLACILA: TFloatField
      FieldName = 'ROK_PLACILA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniVRSTA: TStringField
      FieldName = 'VRSTA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblRacuniDATUM_DDV: TDateTimeField
      FieldName = 'DATUM_DDV'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniDATUM_OD_IZP: TDateTimeField
      FieldName = 'DATUM_OD_IZP'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniDATUM_DO_IZP: TDateTimeField
      FieldName = 'DATUM_DO_IZP'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniCRM_ID: TStringField
      FieldName = 'CRM_ID'
      ProviderFlags = [pfInUpdate]
      Size = 24
    end
    object tblRacuniVRSTA_PROMETA_ID: TFloatField
      DisplayLabel = 'Pavsal'
      FieldName = 'VRSTA_PROMETA_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniProdajniKanal: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'ProdajniKanal'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniDrzava: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'Drzava'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniJeCRM: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'JeCRM'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniCrmRazred: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'CrmRazred'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_POS_ID: TFloatField
      FieldName = 'F_POS_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_OZNAKA_DU: TStringField
      FieldName = 'F_OZNAKA_DU'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object tblRacuniF_POSLOVNI_PROSTOR_ID: TFloatField
      FieldName = 'F_POSLOVNI_PROSTOR_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_PODPIS: TStringField
      FieldName = 'F_PODPIS'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
    object tblRacuniF_STEVILKA_RACUNA: TFloatField
      FieldName = 'F_STEVILKA_RACUNA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniLYONESS_ID: TStringField
      FieldName = 'LYONESS_ID'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object tblRacuniF_DATUMIZDAJE_VKR: TDateTimeField
      FieldName = 'F_DATUMIZDAJE_VKR'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_STEVILKA_VKR: TStringField
      FieldName = 'F_STEVILKA_VKR'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_SET_VKR: TStringField
      FieldName = 'F_SET_VKR'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object tblRacuniF_SERIAL_VKR: TStringField
      FieldName = 'F_SERIAL_VKR'
      ProviderFlags = [pfInUpdate]
      Size = 12
    end
    object tblRacuniFISKALIZACIJA: TFloatField
      FieldName = 'FISKALIZACIJA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniSTORNO_RACUN_ID: TFloatField
      FieldName = 'STORNO_RACUN_ID'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniSTORNO_RACUN_ZAP: TFloatField
      FieldName = 'STORNO_RACUN_ZAP'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniCMP_TOCKE: TFloatField
      FieldName = 'CMP_TOCKE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_STATUS: TStringField
      FieldName = 'F_STATUS'
      Origin = 'F_STATUS'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object tblRacuniF_VEZA: TStringField
      FieldName = 'F_VEZA'
      Origin = 'F_VEZA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniF_AI: TFloatField
      FieldName = 'F_AI'
      Origin = 'F_AI'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniSTKOPIJ: TFloatField
      FieldName = 'STKOPIJ'
      Origin = 'STKOPIJ'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniTUJA_SIFRA: TStringField
      FieldName = 'TUJA_SIFRA'
      Origin = 'TUJA_SIFRA'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object tblRacuniCRM_TOCKE: TFloatField
      FieldName = 'CRM_TOCKE'
      Origin = 'CRM_TOCKE'
      ProviderFlags = [pfInUpdate]
      EditFormat = '#######0.00'
    end
    object tblRacuniCRM_KORISTI: TFloatField
      FieldName = 'CRM_KORISTI'
      Origin = 'CRM_KORISTI'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniCRM_STANJE: TFloatField
      FieldName = 'CRM_STANJE'
      Origin = 'CRM_STANJE'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniCRM_DELITEV_TOCK: TFloatField
      FieldName = 'CRM_DELITEV_TOCK'
      Origin = 'CRM_DELITEV_TOCK'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniN_DATUMURA: TDateTimeField
      FieldName = 'N_DATUMURA'
      Origin = 'N_DATUMURA'
      ProviderFlags = [pfInUpdate]
    end
    object tblRacuniN_ZNESEK: TFloatField
      FieldName = 'N_ZNESEK'
      Origin = 'N_ZNESEK'
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '##,###,##0.00'
      EditFormat = '#######0.00'
    end
    object tblRacuniN_PLACILO: TStringField
      FieldName = 'N_PLACILO'
      Origin = 'N_PLACILO'
      ProviderFlags = [pfInUpdate]
      Size = 2
    end
    object tblRacuniN_POTRDITEV: TStringField
      FieldName = 'N_POTRDITEV'
      Origin = 'N_POTRDITEV'
      ProviderFlags = [pfInUpdate]
      Size = 40
    end
  end
  object sqlSR_TockeCRM: TFDQuery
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
        ' NI_POPUST, '#39'D'#39' as INTERNI_POPUST_L,'
      
        '       SkupVred.VREDNOST, AllVred.VREDNOSTAll, SkupVred.VREDNOST' +
        ' as VREDNOSTSM5,'
      '       SkupVred.VREDNOST as VrednostSM5_ID, 0.0 PlacBU,'
      
        '       case when case when RACUN_STORITVE.VRSTA_STORITVE= 3 then' +
        ' :CRM_biv else CENIK_VR.CENA end <> 0'
      
        '            then RACUN_STORITVE.KORISTI_CRM / case when RACUN_ST' +
        'ORITVE.VRSTA_STORITVE= 3 then :CRM_biv else CENIK_VR.CENA end * ' +
        'RACUN_STORITVE.CENA_SIT'
      '            else 0 end'
      
        '       / case when (STORITEV.CENA_NA_SOBO=1) and (coalesce(PR.CN' +
        'T_PRIJAV,1)>1) then coalesce(PR.CNT_PRIJAV,1) else 1 end as Pop_' +
        'BU,'
      '       0.0 PlacBU_All'
      'from RACUN_STORITVE'
      
        '       LEFT OUTER JOIN PREMESTITEV PR1 ON PR1.PRIJAVA_ID = RACUN' +
        '_STORITVE.PRIJAVA_ID'
      '                                      AND PR1.VRSTA_STORITVE = 3'
      '                                      AND PR1.STATUS = '#39'A'#39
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
      
        '       LEFT OUTER JOIN CENIK_VR on CENIK_VR.SES_CENIK_AI = RACUN' +
        '_STORITVE.CENIK_AI and CENIK_VR.VALUTA_ID = :CRM_val'
      
        '       LEFT OUTER JOIN (SELECT RS.RACUN_ID, RS.RACUN_ZAP, coales' +
        'ce(S.CENA_NA_SOBO,0) CENA_NA_SOBO,'
      
        '                               PR.PROSTOR_ID, count(distinct RS.' +
        'PRIJAVA_ID) CNT_PRIJAV'
      '                          FROM RACUN_STORITVE RS'
      
        '                               inner join STORITEV S on S.VRSTA_' +
        'STORITVE = RS.VRSTA_STORITVE'
      
        '                                                    and S.STORIT' +
        'EV_ID = RS.STORITEV_ID'
      
        '                                                    and S.VRSTA_' +
        'STORITVE = 3'
      
        '                               inner join PRIJAVA P on P.PRIJAVA' +
        '_ID = RS.PRIJAVA_ID'
      
        '                               inner join PREMESTITEV PR ON PR.P' +
        'RIJAVA_ID = P.PRIJAVA_ID'
      
        '                                                        AND PR.V' +
        'RSTA_STORITVE = 3'
      
        '                                                        AND PR.S' +
        'TATUS = '#39'A'#39
      
        '                               inner join GOST G on G.GOST_ID = ' +
        'p.GOST_ID'
      
        '                                                and G.DAT_ROJSTV' +
        'A <= Trunc(SysDate)-365*15'
      '                         WHERE RS.RACUN_ID=:Rac and'
      '                              RS.RACUN_ZAP=:Zap'
      
        '                        group by RS.RACUN_ID, RS.RACUN_ZAP, S.CE' +
        'NA_NA_SOBO, PR.PROSTOR_ID'
      
        '       ) PR on PR.RACUN_ID = RACUN_STORITVE.RACUN_ID and PR.RACU' +
        'N_ZAP = RACUN_STORITVE.RACUN_ZAP'
      
        '           and PR.CENA_NA_SOBO = coalesce(STORITEV.CENA_NA_SOBO,' +
        '0)'
      '           and PR.PROSTOR_ID = PR1.PROSTOR_ID'
      '     ,'
      '     (select CASE'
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
      '      from RACUN_STORITVE'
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
      '      where RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '      group by'
      '             CASE'
      '                WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '                THEN '#39'3'#39
      '                WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                               TO_CHAR (STORITEV.VRSTA_STORITVE)' +
        ') = '#39'7'#39
      '                THEN '#39'6'#39
      
        '                ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR (ST' +
        'ORITEV.VRSTA_STORITVE))'
      '             END ) SkupVred,'
      '     (select SUM ('
      '                CASE'
      
        '                   WHEN COALESCE (CENIK_SEST.DOVOLJEN_POPUST, ST' +
        'ORITEV.NI_POPUST) = 1'
      '                   THEN 0'
      
        '                   ELSE RACUN_STORITVE.KOLICINA * (  RACUN_STORI' +
        'TVE.CENA_SIT - COALESCE (RACUN_STORITVE.CENA_TAKSE, 0))'
      '                END) VrednostAll'
      '      from RACUN_STORITVE'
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
      '      where RACUN_STORITVE.VRSTA_STORITVE<>4 and'
      '            RACUN_STORITVE.RACUN_ID=:Rac and'
      '            RACUN_STORITVE.RACUN_ZAP=:Zap'
      '     ) AllVred'
      'where CASE'
      '          WHEN RACUN_STORITVE.IZPIS_DANE = 1'
      '          THEN '#39'3'#39
      '          WHEN COALESCE (STORITEV.POPUST_VRSTA,'
      
        '                         TO_CHAR (STORITEV.VRSTA_STORITVE)) = '#39'7' +
        #39
      '          THEN '#39'6'#39
      
        '          ELSE COALESCE (STORITEV.POPUST_VRSTA,TO_CHAR (STORITEV' +
        '.VRSTA_STORITVE))'
      '      END = SkupVred.POPUST_VRSTA and'
      '      RACUN_STORITVE.RACUN_ID=:Rac and'
      '      RACUN_STORITVE.RACUN_ZAP=:Zap'
      
        'order by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D')
    Left = 406
    Top = 452
    ParamData = <
      item
        Name = 'CRM_biv'
        ParamType = ptInput
      end
      item
        Name = 'CRM_val'
        ParamType = ptInput
      end
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField1: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object FloatField2: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object FloatField3: TFloatField
      FieldName = 'KOLICINA'
    end
    object FloatField4: TFloatField
      FieldName = 'CENA_SIT'
    end
    object FloatField5: TFloatField
      FieldName = 'CENA_TAKSE'
    end
    object FloatField6: TFloatField
      FieldName = 'POZICIJA'
    end
    object StringField1: TStringField
      FieldName = 'POPUST_VRSTA'
      Size = 2
    end
    object FloatField7: TFloatField
      FieldName = 'NI_POPUST'
    end
    object FloatField8: TFloatField
      FieldName = 'VREDNOST'
    end
    object FloatField9: TFloatField
      FieldName = 'VREDNOSTALL'
    end
    object FloatField10: TFloatField
      FieldName = 'VREDNOSTSM5'
    end
    object StringField2: TStringField
      FieldName = 'INTERNI_POPUST_L'
      FixedChar = True
      Size = 1
    end
    object FloatField11: TFloatField
      FieldName = 'VREDNOSTSM5_ID'
    end
    object FloatField12: TFloatField
      FieldName = 'PLACBU'
    end
    object FloatField13: TFloatField
      FieldName = 'POP_BU'
    end
    object FloatField14: TFloatField
      FieldName = 'PLACBU_ALL'
    end
  end
  object sqlNeplacDS: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select P.PRIJAVA_ID, G.NAZIV, P_SOBA.PROSTOR_ID'
      '  from PRIJAVA P'
      '       inner join GOST G'
      '          on G.GOST_ID = P.GOST_ID'
      '       inner join (select PS.PRIJAVA_ID, PS.PROSTOR_ID'
      '                     from PREMESTITEV PS'
      
        '                    where PS.VRSTA_STORITVE = 3 and PS.STATUS = ' +
        #39'A'#39') P_SOBA'
      '          on P_SOBA.PRIJAVA_ID = P.PRIJAVA_ID'
      '       inner join (select distinct PRIJAVA_ID'
      '                     from PREMESTITEV'
      '                    where     NAC_OBR_STORITEV = 1'
      
        '                          and (   (    (   VRSTA_STORITVE in (3,' +
        ' 4)'
      '                                        or OBLIKA_STORITVE = 1)'
      
        '                                   and (CENA_SIT <> 0 or CENA_VL' +
        'T <> 0)'
      
        '                                   and TRUNC (DAT_ZAC) <> TRUNC ' +
        '(DAT_KON))'
      '                               or (    VRSTA_STORITVE > 4'
      
        '                                   and (   KOLICINA * CENA_SIT <' +
        '> 0'
      
        '                                        or KOLICINA * CENA_VLT <' +
        '> 0)))'
      '                          and IZPIS_DANE = 0'
      '                          and RACUN_ZAP_PLACILO is null) P_STOR'
      '          on P_STOR.PRIJAVA_ID = P.PRIJAVA_ID'
      '       inner join (select PRIJAVA_ID'
      '                     from RACUN_PRIJAVE'
      '                    where RACUN_ID = :R_ID'
      '                   union'
      '                   select distinct PRIJAVA_ID'
      '                     from RACUNI'
      '                    where RACUN_ID = :R_ID) PRIJ'
      '       on PRIJ.PRIJAVA_ID = P.PRIJAVA_ID')
    Left = 512
    Top = 472
    ParamData = <
      item
        Name = 'R_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 178937
      end>
    object sqlNeplacDSPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijava'
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlNeplacDSNAZIV: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlNeplacDSPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
  end
  object dsNeplacDS: TDataSource
    DataSet = sqlNeplacDS
    Left = 624
    Top = 472
  end
  object sqlNeplacDS_ms: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select P.PRIJAVA_ID, G.NAZIV, P_SOBA.PROSTOR_ID'
      '  from PRIJAVA P'
      '       inner join GOST G'
      '          on G.GOST_ID = P.GOST_ID'
      '       inner join (select PS.PRIJAVA_ID, PS.PROSTOR_ID'
      '                     from PREMESTITEV PS'
      
        '                    where PS.VRSTA_STORITVE = 3 and PS.STATUS = ' +
        #39'A'#39') P_SOBA'
      '          on P_SOBA.PRIJAVA_ID = P.PRIJAVA_ID'
      '       inner join (select distinct PRIJAVA_ID'
      '                     from PREMESTITEV'
      '                    where     NAC_OBR_STORITEV = 1'
      
        '                          and (   (    (   VRSTA_STORITVE in (3,' +
        ' 4)'
      '                                        or OBLIKA_STORITVE = 1)'
      
        '                                   and (CENA_SIT <> 0 or CENA_VL' +
        'T <> 0)'
      
        '                                   and CAST(ROUND(CAST(DAT_ZAC A' +
        'S FLOAT),0,1) AS DATETIME) <> CAST(ROUND(CAST(DAT_KON AS FLOAT),' +
        '0,1) AS DATETIME))'
      '                               or (    VRSTA_STORITVE > 4'
      
        '                                   and (   KOLICINA * CENA_SIT <' +
        '> 0'
      
        '                                        or KOLICINA * CENA_VLT <' +
        '> 0)))'
      '                          and IZPIS_DANE = 0'
      '                          and RACUN_ZAP_PLACILO is null) P_STOR'
      '          on P_STOR.PRIJAVA_ID = P.PRIJAVA_ID'
      '       inner join (select PRIJAVA_ID'
      '                     from RACUN_PRIJAVE'
      '                    where RACUN_ID = :R_ID'
      '                   union'
      '                   select distinct PRIJAVA_ID'
      '                     from RACUNI'
      '                    where RACUN_ID = :R_ID) PRIJ'
      '       on PRIJ.PRIJAVA_ID = P.PRIJAVA_ID')
    Left = 568
    Top = 472
    ParamData = <
      item
        Name = 'R_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 178937
      end>
  end
  object SQLEMA: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'INSERT INTO SLIP_EMA '
      
        '(STEVILKA_RACUNA, STEVILKA_KARTICE, AVTORIZACIJA, USPELO, SLIP_P' +
        'RINT, POZICIJA_ID, PROJEKT_ID, SLIP_PRINTS, DATUM_TRANSAKCIJE, S' +
        'TRM_ID)'
      'VALUES'
      
        '(:STEVILKA_RACUNA, :STEVILKA_KARTICE, :AVTORIZACIJA, :USPELO, :S' +
        'LIP_PRINT, :POZICIJA_ID, :PROJEKT_ID, :SLIP_PRINTS,:DATUM_TRANSA' +
        'KCIJE,:STRM_ID)')
    Left = 624
    Top = 192
    ParamData = <
      item
        Name = 'STEVILKA_RACUNA'
        ParamType = ptInput
      end
      item
        Name = 'STEVILKA_KARTICE'
        ParamType = ptInput
      end
      item
        Name = 'AVTORIZACIJA'
        ParamType = ptInput
      end
      item
        Name = 'USPELO'
        ParamType = ptInput
      end
      item
        Name = 'SLIP_PRINT'
        ParamType = ptInput
      end
      item
        Name = 'POZICIJA_ID'
        ParamType = ptInput
      end
      item
        Name = 'PROJEKT_ID'
        ParamType = ptInput
      end
      item
        Name = 'SLIP_PRINTS'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_TRANSAKCIJE'
        ParamType = ptInput
      end
      item
        Name = 'STRM_ID'
        ParamType = ptInput
      end>
  end
  object sqlRazbijPaket: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select  distinct'
      '  cast(nivo as float) as n,'
      '  s.*'
      
        '  ,case when nivo = max(nivo) over (partition by 1) then 1.0 + s' +
        '.kolicina - nivo else 1.0 end x'
      'from'
      '('
      'select S.TARIFA_ID as Tarifa_B,'
      '       CS.KOLICINA Kol_paket,'
      
        '       CSD.VRSTA_STORITVE, CSD.STORITEV_ID, CSD.KOLICINA , CSD.P' +
        'ER_STAY, CSD.PAKET, CSD.IZPIS_DANE,'
      '       CSD_VR.CENA,'
      '       DSS.TARIFA_ID,'
      #9'   enum.I as nivo'
      'from CENIK'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CENIK.VRSTA_STO' +
        'RITVE'
      '                          and S.STORITEV_ID = CENIK.STORITEV_ID'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      '     inner join CENIK_SEST CSD on CSD.CENIK_AI = CENIK.CENIK_AI'
      '                                   and CSD.VRSTA_STORITVE >= 5'
      
        '     inner join CENIK_SESTAV_VR CSD_VR on CSD_VR.SES_CENIK_AI = ' +
        'CSD.SES_CENIK_AI'
      
        '                                     and CSD_VR.VALUTA_ID = :Val' +
        '_id'
      
        '     inner join STORITEV DSS on DSS.VRSTA_STORITVE = CSD.VRSTA_S' +
        'TORITVE'
      
        '                            and DSS.STORITEV_ID = CSD.STORITEV_I' +
        'D'
      
        '     inner join enum on enum.I > 0 and enum.I <= CS.KOLICINA and' +
        ' enum.I <= CSD.KOLICINA'
      'where CENIK.CENIK_AI = :C_AI'
      '  and S.TARIFA_ID <> DSS.TARIFA_ID'
      'UNION'
      'select S.TARIFA_ID as Tarifa_B,'
      '       CS.KOLICINA Kol_paket,'
      
        '       CSD.VRSTA_STORITVE, CSD.STORITEV_ID, CSD.KOLICINA , CSD.P' +
        'ER_STAY, CSD.PAKET, CSD.IZPIS_DANE,'
      '       CSD_VR.CENA,'
      '       DSS.TARIFA_ID,'
      #9'   enum.I as nivo'
      'from CENIK'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CENIK.VRSTA_STO' +
        'RITVE'
      '                          and S.STORITEV_ID = CENIK.STORITEV_ID'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      '     inner join CENIK_SEST CSD on CSD.CENIK_AI = CENIK.CENIK_AI'
      '                                   and CSD.VRSTA_STORITVE >= 5'
      
        '     inner join CENIK_SESTAV_VR CSD_VR on CSD_VR.SES_CENIK_AI = ' +
        'CSD.SES_CENIK_AI'
      
        '                                     and CSD_VR.VALUTA_ID = :Val' +
        '_id'
      
        '     inner join STORITEV DSS on DSS.VRSTA_STORITVE = CSD.VRSTA_S' +
        'TORITVE'
      
        '                            and DSS.STORITEV_ID = CSD.STORITEV_I' +
        'D'
      
        '     inner join enum on enum.I > 0 and enum.I <= CS.KOLICINA and' +
        ' enum.I <= CSD.KOLICINA'
      'where CENIK.CENIK_AI = :C_AI'
      '  and CSD.IZPIS_DANE=0'
      ') s'
      'order by n')
    Left = 36
    Top = 550
    ParamData = <
      item
        Name = 'VAL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRazbijPaketN: TFloatField
      FieldName = 'N'
      Origin = 'N'
    end
    object sqlRazbijPaketTARIFA_B: TFloatField
      FieldName = 'TARIFA_B'
      Origin = 'TARIFA_B'
    end
    object sqlRazbijPaketKOL_PAKET: TFloatField
      FieldName = 'KOL_PAKET'
      Origin = 'KOL_PAKET'
    end
    object sqlRazbijPaketVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlRazbijPaketSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlRazbijPaketKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlRazbijPaketPER_STAY: TFloatField
      FieldName = 'PER_STAY'
      Origin = 'PER_STAY'
    end
    object sqlRazbijPaketPAKET: TFloatField
      FieldName = 'PAKET'
      Origin = 'PAKET'
    end
    object sqlRazbijPaketIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'
      Origin = 'IZPIS_DANE'
    end
    object sqlRazbijPaketCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlRazbijPaketTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
      Origin = 'TARIFA_ID'
    end
    object sqlRazbijPaketX: TFloatField
      FieldName = 'X'
      Origin = 'X'
    end
  end
  object tblRS_org: TFDQuery
    OnCalcFields = tblRacuni_storCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;POZICIJA'
    SQL.Strings = (
      'select * from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      'order by'
      '  VRSTA_STORITVE,STORITEV_ID,CENA_SIT')
    Left = 180
    Top = 16
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object tblRS_sint: TFDQuery
    OnCalcFields = tblRacuni_storCalcFields
    Connection = dmBazeRos.dbRecepcija
    FetchOptions.AssignedValues = [evItems]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateMode]
    UpdateOptions.KeyFields = 'RACUN_ID;RACUN_ZAP;VRSTA_STORITVE;STORITEV_ID;POZICIJA'
    SQL.Strings = (
      'select RACUN_ID, RACUN_ZAP, min(POZICIJA) as POZICIJA,'
      
        '       VRSTA_STORITVE, STORITEV_ID, round(CENA_SIT,3) as CENA_SI' +
        'T, round(CENA_VLT,3) as CENA_VLT, sum(KOLICINA) as KOLICINA, VAL' +
        'UTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC, sum(VREDNOST_POPUSTA) as VREDNOST_POPUSTA,'
      
        '       CENIK_AI, min(DATUM) as DATUM, IZPIS_DANE, VEZA_ID, STR_M' +
        'ESTO_ID, BON_ID, round(CENA_ORG,3) as CENA_ORG, DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, sum(KORI' +
        'STI_CRM) as KORISTI_CRM, HK_RACUN_ID, OBLIKA_STORITVE,'
      
        '       sum(VREDNOST_POPUSTA_1) as VREDNOST_POPUSTA_1, min(PRIJAV' +
        'A_ID) as PRIJAVA_ID'
      'from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      '  and VRSTA_STORITVE in (3,4)'
      'group by'
      '        RACUN_ID, RACUN_ZAP,'
      
        '       VRSTA_STORITVE, STORITEV_ID, round(CENA_SIT,3), round(CEN' +
        'A_VLT,3), VALUTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC,'
      
        '       CENIK_AI, IZPIS_DANE, VEZA_ID, STR_MESTO_ID, BON_ID, roun' +
        'd(CENA_ORG,3), DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, HK_RACUN' +
        '_ID, OBLIKA_STORITVE'
      'union all'
      'select RACUN_ID, RACUN_ZAP, POZICIJA,'
      
        '       VRSTA_STORITVE, STORITEV_ID, CENA_SIT, CENA_VLT, KOLICINA' +
        ', VALUTA_ID,'
      
        '       CENA_TAKSE, OBRAT_ID, STATUS, TIP_PLACILO_ID, TARIFA_ID, ' +
        'DAVEK_PROC, VREDNOST_POPUSTA,'
      
        '       CENIK_AI, DATUM, IZPIS_DANE, VEZA_ID, STR_MESTO_ID, BON_I' +
        'D, CENA_ORG, DRZAVA_ID,'
      
        '       TIP_GOST_ID, TIP_PROGRAM_ID, TIP_PK_ID, WLAN_ID, KORISTI_' +
        'CRM, HK_RACUN_ID, OBLIKA_STORITVE, VREDNOST_POPUSTA_1, PRIJAVA_I' +
        'D'
      'from RACUN_STORITVE'
      'where RACUN_ID=:Rac'
      '  and RACUN_ZAP=:Zap'
      '  and VRSTA_STORITVE not in (3,4)'
      'order by'
      '  VRSTA_STORITVE,STORITEV_ID,CENA_SIT')
    Left = 180
    Top = 64
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object tblGostiTB1: TFDMemTable
    OnNewRecord = tblGostiTBNewRecord
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 424
    Top = 568
    object StringField3: TStringField
      DisplayLabel = 'Emso'
      FieldName = 'emso'
      Size = 13
    end
    object StringField4: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'ime'
    end
    object StringField5: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'priimek'
    end
    object CurrencyField1: TCurrencyField
      DisplayLabel = 'Vrednost TB'
      FieldName = 'Vr_TB'
    end
    object CurrencyField2: TCurrencyField
      DisplayLabel = 'Znesek'
      FieldName = 'znesek'
    end
    object StringField6: TStringField
      DisplayLabel = 'Docnumber'
      FieldName = 'docnumber'
    end
    object tblGostiTB1Vr_TB21: TCurrencyField
      DisplayLabel = 'Vrednost TB'
      FieldName = 'Vr_TB21'
    end
    object tblGostiTB1znesek21: TCurrencyField
      DisplayLabel = 'Znesek'
      FieldName = 'znesek21'
    end
    object tblGostiTB1docnumber21: TStringField
      DisplayLabel = 'Docnumber'
      FieldName = 'docnumber21'
    end
    object BooleanField1: TBooleanField
      FieldName = 'IsDonor'
    end
    object IntegerField1: TIntegerField
      FieldName = 'prijava_id'
      Visible = False
    end
    object FloatField15: TFloatField
      FieldName = 'gost_id'
      Visible = False
    end
    object IntegerField2: TIntegerField
      FieldName = 'IdNO'
      Visible = False
    end
    object tblGostiTB1DatOd: TDateField
      FieldName = 'DatOd'
      Visible = False
    end
    object tblGostiTB1DatDo: TDateField
      FieldName = 'DatDo'
      Visible = False
    end
    object tblGostiTB1master_id: TIntegerField
      FieldName = 'master_id'
    end
  end
  object tblGostiTB2: TFDMemTable
    OnNewRecord = tblGostiTBNewRecord
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 492
    Top = 568
    object StringField7: TStringField
      DisplayLabel = 'Emso'
      FieldName = 'emso'
      Size = 13
    end
    object StringField8: TStringField
      DisplayLabel = 'Ime'
      FieldName = 'ime'
    end
    object StringField9: TStringField
      DisplayLabel = 'Priimek'
      FieldName = 'priimek'
    end
    object CurrencyField3: TCurrencyField
      DisplayLabel = 'Vrednost TB'
      FieldName = 'Vr_TB'
    end
    object CurrencyField4: TCurrencyField
      DisplayLabel = 'Znesek'
      FieldName = 'znesek'
    end
    object StringField10: TStringField
      DisplayLabel = 'Docnumber'
      FieldName = 'docnumber'
    end
    object tblGostiTB2Vr_TB21: TCurrencyField
      DisplayLabel = 'Vrednost TB'
      FieldName = 'Vr_TB21'
    end
    object tblGostiTB2znesek21: TCurrencyField
      DisplayLabel = 'Znesek'
      FieldName = 'znesek21'
    end
    object tblGostiTB2docnumber21: TStringField
      DisplayLabel = 'Docnumber'
      FieldName = 'docnumber21'
    end
    object BooleanField2: TBooleanField
      FieldName = 'IsDonor'
    end
    object IntegerField3: TIntegerField
      FieldName = 'prijava_id'
      Visible = False
    end
    object FloatField16: TFloatField
      FieldName = 'gost_id'
      Visible = False
    end
    object IntegerField4: TIntegerField
      FieldName = 'IdNO'
      Visible = False
    end
    object tblGostiTB2DatOd: TDateField
      FieldName = 'DatOd'
      Visible = False
    end
    object tblGostiTB2DatDo: TDateField
      FieldName = 'DatDo'
      Visible = False
    end
    object tblGostiTB2master_id: TIntegerField
      FieldName = 'master_id'
    end
  end
  object dsGostiTB: TDataSource
    DataSet = tblGostiTB1
    Left = 578
    Top = 560
  end
  object tblP_obr_save: TFDQuery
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
    Left = 684
    Top = 26
    ParamData = <
      item
        Name = 'Obrat'
      end>
  end
  object sqlRazbijPaket_org: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select  distinct'
      '  level as n,'
      '  s.*'
      
        '  ,case when level = max(level) over (partition by 1) then 1 + s' +
        '.kolicina - level else 1 end x'
      'from'
      '('
      'select S.TARIFA_ID as Tarifa_B,'
      '       CS.KOLICINA Kol_paket,'
      
        '       CSD.VRSTA_STORITVE, CSD.STORITEV_ID, CSD.KOLICINA , CSD.P' +
        'ER_STAY,'
      '       CSD_VR.CENA,'
      '       DSS.TARIFA_ID'
      'from CENIK'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CENIK.VRSTA_STO' +
        'RITVE'
      '                          and S.STORITEV_ID = CENIK.STORITEV_ID'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_SEST CSD on CSD.CENIK_AI = CENIK.CENI' +
        'K_AI'
      '                                   and CSD.VRSTA_STORITVE >= 5'
      
        '     inner join CENIK_SESTAV_VR CSD_VR on CSD_VR.SES_CENIK_AI = ' +
        'CSD.SES_CENIK_AI'
      
        '                                     and CSD_VR.VALUTA_ID = :Val' +
        '_id'
      
        '     inner join STORITEV DSS on DSS.VRSTA_STORITVE = CSD.VRSTA_S' +
        'TORITVE'
      
        '                            and DSS.STORITEV_ID = CSD.STORITEV_I' +
        'D'
      'where CENIK.CENIK_AI = :C_AI'
      '  and S.TARIFA_ID <> DSS.TARIFA_ID'
      ') s'
      'connect by level <= s.kol_paket and level <= s.KOLICINA'
      'order by n'
      '')
    Left = 36
    Top = 610
    ParamData = <
      item
        Name = 'VAL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'C_AI'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
end
