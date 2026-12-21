object dmListe: TdmListe
  OnCreate = dmListeCreate
  Height = 514
  Width = 799
  object dsPrijave: TwwDataSource
    DataSet = tblPrijave
    Left = 16
    Top = 56
  end
  object dsPrijave_obr: TDataSource
    DataSet = tblPrijave_obr
    Left = 160
    Top = 56
  end
  object dsRezerv_doloc: TDataSource
    DataSet = sqlRezerv_doloc
    Left = 474
    Top = 56
  end
  object dsProstor_L: TDataSource
    DataSet = tblProstor_L
    Left = 368
    Top = 160
  end
  object tblSQL_gibanje: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select premestitev.prijava_id, premestitev.storitev_id, premesti' +
        'tev.prijavljen, premestitev.dat_kon'
      'from premestitev'
      'where (premestitev.prijavljen='#39'D'#39' or'
      
        '       (premestitev.prijavljen='#39'N'#39' and premestitev.dat_placilo>=' +
        ':DatOd and premestitev.dat_placilo<=:DatDo)'
      '       ) and'
      '      premestitev.dat_kon >= :DatOd and'
      '      premestitev.dat_zac < :DatDo and'
      '      premestitev.status='#39'A'#39' and'
      '      premestitev.vrsta_storitve=3 and'
      '      premestitev.obrat_id = :Obrat and'
      '      premestitev.prostor_id = :Soba'
      'order by premestitev.prijava_id,premestitev.status'
      '')
    Left = 88
    Top = 8
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35915d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35915d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object tblSQL_gibanjePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblSQL_gibanjeSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblSQL_gibanjePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object tblSQL_gibanjeDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
  end
  object tblSQL_PrijaveABC: TFDQuery
    OnCalcFields = tblSQL_PrijaveABCCalcFields
    OnFilterRecord = tblSQL_PrijaveABCFilterRecord
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT decode(Sign( Trunc(SysDate) - GOST.DAT_ROJSTVA - (12*365)' +
        ' ),-1,1,0) as Je_otrok,'
      
        '       PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA, GOST.SPOL,'
      
        '       case when (GOST.STALNOST = 1) OR (STATUS_GOSTA.NAZIV = '#39'O' +
        'trok'#39') then null else STATUS_GOSTA.NAZIV end as Status,'
      '       TIP_STALNOSTI.NAZIV as Pomembnost,'
      '       PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV as STORITEV,'
      
        '       case when PREMESTITEV.VALUTA_ID = :VValuta then PREMESTIT' +
        'EV.CENA_SIT else PREMESTITEV.CENA_VLT end as CenaStor,'
      '       VALUTA.OZNAKA as Valuta,'
      '       DRZAVA.OZNAKA, PARTNER.NAZIV as SKUPINA,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       TIP_GOST.NAZIV as TIPGOSTA,'
      '       TIP_PROGRAM.NAZIV as TIPPROGRAMA,'
      '       PREMESTITEV.OBRAT_ID,STR_MESTO.NAZIV as OBRAT,'
      '       PREMESTITEV.POGODBA_ID,'
      
        '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST' +
        ', GOST.CRM, GOST.NIVO_CLANSTVA,'
      
        '       PRIJAVA.REZERVACIJA_ID as Rezervacija, POGODBA.POGODBA_ID' +
        ' as Pogodba, POGODBA.KON_OSEBA as Opis_pog,'
      '       OSEBJE.NAZIV as Nosilec, PRIJAVA.REGTABLICA,'
      
        '       case when GOST.KREDIT_KARD is not null then '#39'G'#39' else '#39#39' e' +
        'nd ||'
      
        '       case when PRIJAVA.KK_1 is not null then '#39'P'#39' else '#39#39' end |' +
        '|'
      
        '       case when REZERVACIJA.KK_1 is not null then '#39'R'#39' else '#39#39' e' +
        'nd KK'
      'FROM PRIJAVA'
      
        '     left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = REZ' +
        'ERVACIJA.REZERVACIJA_ID'
      
        '     left outer join POGODBA on POGODBA.POGODBA_ID = REZERVACIJA' +
        '.POGODBA_ID'
      
        '     left outer join PARTNER on PRIJAVA.SKUPINA_ID = PARTNER.PAR' +
        'TNER_ID'
      '     left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        '     left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GOST' +
        'A.STATUS_GOSTA_ID'
      
        '     left outer join TIP_STALNOSTI on GOST.TIP_STALNOSTI_ID = TI' +
        'P_STALNOSTI.TIP_STALNOSTI_ID'
      '     left outer join DRZAVA on GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     inner join PREMESTITEV on PRIJAVA.PRIJAVA_ID = PREMESTITEV.' +
        'PRIJAVA_ID AND'
      
        '                               PRIJAVA.OBRAT_ID = PREMESTITEV.OB' +
        'RAT_ID AND'
      
        '                               PREMESTITEV.VRSTA_PROSTORA = 0 AN' +
        'D'
      
        '                               PREMESTITEV.VRSTA_STORITVE = 3 AN' +
        'D'
      '                               PREMESTITEV.STATUS = '#39'A'#39
      
        '     left outer join STORITEV on PREMESTITEV.STORITEV_ID = STORI' +
        'TEV.STORITEV_ID AND'
      
        '                                         PREMESTITEV.VRSTA_STORI' +
        'TVE = STORITEV.VRSTA_STORITVE'
      
        '     left outer join VALUTA on PREMESTITEV.VALUTA_ID = VALUTA.VA' +
        'LUTA_ID'
      
        '     inner join STR_MESTO on PRIJAVA.OBRAT_ID = STR_MESTO.STR_ME' +
        'STO_ID'
      
        '     inner join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_G' +
        'OST_ID'
      
        '     inner join TIP_PROGRAM on PRIJAVA.TIP_PROGRAM_ID = TIP_PROG' +
        'RAM.TIP_PROGRAM_ID'
      
        '     left outer join OSEBJE on OSEBJE.OSEBA_ID = coalesce(POGODB' +
        'A.OSEBA_ID, REZERVACIJA.NOSILEC_ID, PRIJAVA.NOSILEC_ID)'
      'WHERE PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      PRIJAVA.TIP_GOST_ID >=:OdTip AND'
      '      PRIJAVA.TIP_GOST_ID <=:DoTip AND'
      '      PRIJAVA.TIP_PROGRAM_ID >=:OdProg AND'
      '      PRIJAVA.TIP_PROGRAM_ID <=:DoProg AND'
      '      GOST.DRZAVA_ID >=:OdDrz AND'
      '      GOST.DRZAVA_ID <=:DoDrz AND'
      '      PREMESTITEV.OBRAT_ID >=:OdObrat AND'
      '      PREMESTITEV.OBRAT_ID <=:DoObrat'
      'ORDER BY PREMESTITEV.OBRAT_ID,GOST.NAZIV')
    Left = 88
    Top = 72
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 978
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'OdTip'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoTip'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'OdProg'
        DataType = ftInteger
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'DoProg'
        DataType = ftInteger
        ParamType = ptInput
        Value = '999999'
      end
      item
        Name = 'OdDrz'
        DataType = ftInteger
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'DoDrz'
        DataType = ftInteger
        ParamType = ptInput
        Value = '999'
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
      end>
    object tblSQL_PrijaveABCIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object tblSQL_PrijaveABCOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblSQL_PrijaveABCPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object tblSQL_PrijaveABCOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Size = 30
    end
    object tblSQL_PrijaveABCDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DAT_PRI'
    end
    object tblSQL_PrijaveABCDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DAT_ODH'
    end
    object tblSQL_PrijaveABCSTORITEV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'STORITEV'
      Size = 30
    end
    object tblSQL_PrijaveABCCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object tblSQL_PrijaveABCCENASTOR: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENASTOR'
      DisplayFormat = '##,###,##0.00'
    end
    object tblSQL_PrijaveABCVALUTA: TStringField
      DisplayLabel = 'Valuta'
      FieldName = 'VALUTA'
      Size = 5
    end
    object tblSQL_PrijaveABCREZERVACIJA: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA'
      Origin = 'REZERVACIJA'
    end
    object tblSQL_PrijaveABCSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'SKUPINA'
      Size = 80
    end
    object tblSQL_PrijaveABCDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Datum rojstva'
      FieldName = 'DAT_ROJSTVA'
    end
    object tblSQL_PrijaveABCSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Visible = False
      Size = 30
    end
    object tblSQL_PrijaveABCSTATUS_CRM: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'STATUS_CRM'
      Size = 40
      Calculated = True
    end
    object tblSQL_PrijaveABCKK: TStringField
      FieldName = 'KK'
      FixedChar = True
      Size = 2
    end
    object tblSQL_PrijaveABCTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object tblSQL_PrijaveABCTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object tblSQL_PrijaveABCSPOL: TStringField
      DisplayLabel = 'Spol'
      FieldName = 'SPOL'
      Size = 1
    end
    object tblSQL_PrijaveABCPRIJAVLJEN: TStringField
      DisplayLabel = 'Prijavljen'
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object tblSQL_PrijaveABCOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblSQL_PrijaveABCPOGODBA: TFloatField
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA'
      Origin = 'POGODBA'
    end
    object tblSQL_PrijaveABCOPIS_POG: TStringField
      DisplayLabel = 'Opis pogodbe'
      FieldName = 'OPIS_POG'
      Origin = 'OPIS_POG'
      Size = 200
    end
    object tblSQL_PrijaveABCNOSILEC: TStringField
      DisplayLabel = 'Nosilec'
      FieldName = 'NOSILEC'
      Origin = 'NOSILEC'
      Size = 50
    end
    object tblSQL_PrijaveABCTelefon: TIntegerField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Telefon'
      Calculated = True
    end
    object tblSQL_PrijaveABCOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblSQL_PrijaveABCPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object tblSQL_PrijaveABCJE_OTROK: TFloatField
      FieldName = 'JE_OTROK'
      Visible = False
    end
    object tblSQL_PrijaveABCPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object tblSQL_PrijaveABCPRIPADNOST: TStringField
      DisplayLabel = 'Pripadnost'
      FieldName = 'PRIPADNOST'
      Size = 10
    end
    object tblSQL_PrijaveABCCRM: TFloatField
      FieldName = 'CRM'
      Visible = False
    end
    object tblSQL_PrijaveABCNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
      Visible = False
    end
    object tblSQL_PrijaveABCPOMEMBNOST: TStringField
      FieldName = 'POMEMBNOST'
      Origin = 'POMEMBNOST'
      Size = 30
    end
    object tblSQL_PrijaveABCREGTABLICA: TStringField
      DisplayLabel = 'Reg. oznaka'
      DisplayWidth = 20
      FieldName = 'REGTABLICA'
      Origin = 'REGTABLICA'
      Size = 100
    end
  end
  object dsSQL_PrijaveABC: TDataSource
    DataSet = tblSQL_PrijaveABC
    Left = 88
    Top = 120
  end
  object dsSqlInverti: TwwDataSource
    DataSet = sqlInverti
    Left = 612
    Top = 60
  end
  object sqlInverti: TFDQuery
    OnCalcFields = sqlInvertiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,' +
        ' TIP_PROSTOR.SORT_ID,'
      
        '        TIP_PROSTOR.NAZIV as NAZIVTIPA, INVERTI.KAPACITETA, INVE' +
        'RTI.KAPACITETA_L,'
      
        '        (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASED' +
        'ENO_Z) / INVERTI.KAPACITETA_L)) as Z_S,'
      '        INVERTI.ZASEDENO_M as Z_M, INVERTI.ZASEDENO_Z as Z_Z,'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / INVERTI.KAPACITETA_L)) AS P_S,'
      '        INVERTI.POTRJENO_M as P_M, INVERTI.POTRJENO_Z as P_Z,'
      
        '        (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) as R_S,'
      
        '        INVERTI.REZERVIRANO_M as R_M, INVERTI.REZERVIRANO_Z as R' +
        '_Z,'
      '        INVERTI.KAPACITETA -'
      
        '         ( (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZA' +
        'SEDENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '           (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / INVERTI.KAPACITETA_L)) ) AS F_S,'
      '        0.0 as F_M, 0.0 as F_Z, 0.0 as Z, 0.0 as PON, 0.0 as B'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO')
    Left = 612
    Top = 12
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DAT_OD'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DAT_DO'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_OD'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_DO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlInvertiTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352'ifra'
      DisplayWidth = 6
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlInvertiNAZIVTIPA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPA'
      Size = 30
    end
    object sqlInvertiDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 14
      FieldName = 'DATUM'
    end
    object sqlInvertiKAPACITETA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kapaciteta'
      DisplayWidth = 10
      FieldName = 'KAPACITETA'
    end
    object sqlInvertiStZasedeno: TStringField
      DisplayLabel = 'Zasedeno'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StZasedeno'
      Calculated = True
    end
    object sqlInvertiStPotrjeno: TStringField
      DisplayLabel = 'Potrjeno'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StPotrjeno'
      Calculated = True
    end
    object sqlInvertiStZas_rez: TStringField
      DisplayLabel = 'Zased. + potrj.'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StZas_rez'
      Calculated = True
    end
    object sqlInvertiStRezervirano: TStringField
      DisplayLabel = 'Rezervirano'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StRezervirano'
      Calculated = True
    end
    object sqlInvertiBLOKIRANE: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Blokirane'
      FieldKind = fkCalculated
      FieldName = 'BLOKIRANE'
      Calculated = True
    end
    object sqlInvertiZAKUP: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      FieldKind = fkCalculated
      FieldName = 'ZAKUP'
      Calculated = True
    end
    object sqlInvertiPONUDBE: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Ponudbe'
      FieldKind = fkCalculated
      FieldName = 'PONUDBE'
      Calculated = True
    end
    object sqlInvertiStProsto: TStringField
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'StProsto'
      Calculated = True
    end
    object sqlInvertiOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlInvertiZ_S: TFloatField
      FieldName = 'Z_S'
      Visible = False
    end
    object sqlInvertiZ_M: TFloatField
      FieldName = 'Z_M'
      Visible = False
    end
    object sqlInvertiZ_Z: TFloatField
      FieldName = 'Z_Z'
      Visible = False
    end
    object sqlInvertiP_S: TFloatField
      FieldName = 'P_S'
      Visible = False
    end
    object sqlInvertiP_M: TFloatField
      FieldName = 'P_M'
      Visible = False
    end
    object sqlInvertiP_Z: TFloatField
      FieldName = 'P_Z'
      Visible = False
    end
    object sqlInvertiR_S: TFloatField
      FieldName = 'R_S'
      Visible = False
    end
    object sqlInvertiR_M: TFloatField
      FieldName = 'R_M'
      Visible = False
    end
    object sqlInvertiR_Z: TFloatField
      FieldName = 'R_Z'
      Visible = False
    end
    object sqlInvertiF_S: TFloatField
      FieldName = 'F_S'
      Visible = False
    end
    object sqlInvertiF_M: TFloatField
      FieldName = 'F_M'
      Visible = False
    end
    object sqlInvertiF_Z: TFloatField
      FieldName = 'F_Z'
      Visible = False
    end
    object sqlInvertiKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'
      Visible = False
    end
    object sqlInvertiZ: TFloatField
      FieldName = 'Z'
      Visible = False
    end
    object sqlInvertiSORT_ID: TFloatField
      FieldName = 'SORT_ID'
      Visible = False
    end
    object sqlInvertiPON: TFloatField
      FieldName = 'PON'
      Origin = 'PON'
      Visible = False
    end
    object sqlInvertiB: TFloatField
      FieldName = 'B'
      Origin = 'B'
      Visible = False
    end
  end
  object SqlAvansRezerv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sum(RACUNI_PLACILA.ZNESEK) as ZNESEK,'
      '       REZERV_DOLOCILA.DOLOCILO_ID as DOLOCILO'
      'from RACUNI_PLACILA,REZERV_DOLOCILA'
      'where nvl(RACUNI_PLACILA.STATUS,0) <> 3 and'
      '      RACUNI_PLACILA.REZERVACIJA_ID = :Rezervacija and'
      '      REZERV_DOLOCILA.REZERVACIJA_ID = :Rezervacija and'
      '      REZERV_DOLOCILA.DOLOCILO_ID ='
      #9'  (select MIN(REZERV_DOLOCILA.DOLOCILO_ID) from REZERV_DOLOCILA'
      
        #9'   where nvl(REZERV_DOLOCILA.STATUS,'#39' '#39')<>'#39'S'#39' and REZERV_DOLOCI' +
        'LA.REZERVACIJA_ID = :Rezervacija)'
      'group by REZERV_DOLOCILA.DOLOCILO_ID')
    Left = 474
    Top = 200
    ParamData = <
      item
        Name = 'Rezervacija'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object SqlAvansRezervZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object SqlAvansRezervDOLOCILO: TFloatField
      FieldName = 'DOLOCILO'
    end
  end
  object tblSQL_Odhodi: TFDQuery
    OnCalcFields = tblSQL_OdhodiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV, PREMESTITEV.PROSTOR_ID, P' +
        'REMESTITEV.TIP_PROSTOR_ID,'
      
        '       STORITEV.NAZIV as N_STORITEV, DRZAVA.OZNAKA, PARTNER.NAZI' +
        'V , PRIJAVA.REZERVACIJA_ID, PREMESTITEV.OBROKI,'
      
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_O, PR' +
        'IJAVA.PRIJAVLJEN'
      
        'FROM PRIJAVA, PREMESTITEV, STORITEV, TIP_GOST, GOST,DRZAVA, PART' +
        'NER'
      'WHERE PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0  AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3  AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PRIJAVA.PRIJAVLJEN <> :Stat AND'
      '      PRIJAVA.OBRAT_ID =:Obrat AND'
      '      PRIJAVA.DAT_ODH =:Datum AND'
      '      TIP_GOST.NAC_OBR_STORITEV<>:Tip'
      'ORDER BY PREMESTITEV.PROSTOR_ID')
    Left = 32
    Top = 248
    ParamData = <
      item
        Name = 'Stat'
        DataType = ftString
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end
      item
        Name = 'Tip'
        DataType = ftInteger
      end>
    object tblSQL_OdhodiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblSQL_OdhodiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblSQL_OdhodiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblSQL_OdhodiOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblSQL_OdhodiNAZIV_1: TStringField
      FieldName = 'NAZIV_1'
      Size = 80
    end
    object tblSQL_OdhodiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object tblSQL_OdhodiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object tblSQL_OdhodiTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object tblSQL_OdhodiPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object tblSQL_OdhodiVmesnoPlacilo: TStringField
      FieldKind = fkCalculated
      FieldName = 'VmesnoPlacilo'
      Calculated = True
    end
    object tblSQL_OdhodiDatumPrih: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumPrih'
      Calculated = True
    end
    object tblSQL_OdhodiZnes_posamicnih: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znes_posamicnih'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblSQL_OdhodiREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblSQL_OdhodiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblSQL_OdhodiOBROKI: TStringField
      FieldName = 'OBROKI'
      Size = 3
    end
    object tblSQL_OdhodiPostrezba: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Postrezba'
      Size = 5
      Calculated = True
    end
    object tblSQL_OdhodiN_STORITEV: TStringField
      FieldName = 'N_STORITEV'
      Size = 30
    end
  end
  object dsSQL_Odhodi: TDataSource
    DataSet = tblSQL_Odhodi
    Left = 32
    Top = 304
  end
  object SQL_Racuni: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUNI'
      'where HOTEL_PROST = 0 and'
      '      STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava')
    Left = 32
    Top = 376
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
  end
  object SQL_Racuni_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUN_PRIJAVE'
      'where STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 112
    Top = 376
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
  end
  object SQL_Posamicne_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT sum(decode(OBLIKA_STORITVE,'
      '                  1, Trunc(DAT_KON) - Trunc(DAT_ZAC),'
      '                  decode(VRSTA_STORITVE,'
      '                         4, Trunc(DAT_KON) - Trunc(DAT_ZAC),'
      '                         KOLICINA))'
      
        '           * decode(VALUTA_ID,:VValuta,CENA_SIT,CENA_VLT)) as Vr' +
        'ednost,'
      '       VALUTA_ID'
      'FROM PREMESTITEV'
      'WHERE PRIJAVA_ID = :Prijava AND'
      '      NAC_OBR_STORITEV = 1  AND'
      '      IZPIS_DANE = 0 AND'
      '      RACUN_ZAP_PLACILO is Null AND'
      '      VRSTA_STORITVE >= 4'
      'GROUP BY VALUTA_ID'
      '')
    Left = 224
    Top = 328
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
      end
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object SQL_Posamicne_prijVREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
    object SQL_Posamicne_prijVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
  end
  object sqlPrijave_obr_Z: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.STORITEV_ID_Z, STORITEV.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_Z) as Kolicina'
      'FROM PRIJAVA_OBROKI, PROSTOR, TIP_PROSTOR, STORITEV'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and '
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.STORITEV_ID_Z = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_Z <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum and'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_Z, STORITEV.NAZIV'
      '')
    Left = 248
    Top = 8
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoObrat'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end>
    object sqlPrijave_obr_ZSTORITEV_ID_Z: TFloatField
      FieldName = 'STORITEV_ID_Z'
    end
    object sqlPrijave_obr_ZNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPrijave_obr_ZKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
  end
  object dsSqlPrijave_obr_Z: TDataSource
    DataSet = sqlPrijave_obr_Z
    Left = 248
    Top = 56
  end
  object sqlPrijave_obr_K: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.STORITEV_ID_K, STORITEV.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_K) as Kolicina,'
      '       0.0 as CENA       '
      'FROM PRIJAVA_OBROKI, PROSTOR, TIP_PROSTOR, STORITEV'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and '
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.STORITEV_ID_K = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_K <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_K, STORITEV.NAZIV'
      '')
    Left = 248
    Top = 104
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end>
    object sqlPrijave_obr_KSTORITEV_ID_K: TFloatField
      FieldName = 'STORITEV_ID_K'
    end
    object sqlPrijave_obr_KNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPrijave_obr_KKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijave_obr_KCENA: TFloatField
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsSqlPrijave_obr_K: TDataSource
    DataSet = sqlPrijave_obr_K
    Left = 248
    Top = 152
  end
  object sqlPrijave_obr_V: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.STORITEV_ID_V, STORITEV.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_V) as Kolicina,'
      '       0.0 as CENA'
      'FROM PRIJAVA_OBROKI, PROSTOR, TIP_PROSTOR, STORITEV'
      'WHERE (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.STORITEV_ID_V = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_V <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_V, STORITEV.NAZIV'
      '')
    Left = 246
    Top = 202
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35815d
      end>
    object sqlPrijave_obr_VSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
    end
    object sqlPrijave_obr_VNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPrijave_obr_VKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijave_obr_VCENA: TFloatField
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsSqlPrijave_obr_V: TDataSource
    DataSet = sqlPrijave_obr_V
    Left = 248
    Top = 248
  end
  object sqlRezerv_doloc: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      '       REZERVACIJA.POGODBA_ID, POGODBA.KON_OSEBA as OpisPogodbe,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA,'
      '       STR_MESTO.NAZIV as Obrat,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,DRZAV' +
        'A.OZNAKA,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA, TIP_PROSTOR.NAZIV as NazivT' +
        'ipProstor,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as NAZIV_TG,'
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as NAZIV_P' +
        'K,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as NAZA' +
        'V_TP,'
      '       REZERV_DOLOCILA.PARTNER_ID,'
      '       PARTNER.NAZIV as ImeSkupine,'
      '       PLACNIK.NAZIV as Placnik,'
      '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,'
      
        '       coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0) + coalesce(REZER' +
        'V_DOLOCILA.KOLIKO_OTROK_1,0) + coalesce(REZERV_DOLOCILA.KOLIKO_O' +
        'TROK_2,0) as KOLIKO_OTROK,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PR' +
        'OC as POPUST_PROC_1,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_' +
        'PROC_1 as POPUST_PROC_2,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_' +
        'PROC_2 as POPUST_PROC_3 ,'
      '       REZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.OPOMBA2,REZERVACIJ' +
        'A.OPOMBA as OPOMBA_R, REZERVACIJA.RELACIJA, REZERVACIJA.PREVOZ,'
      '       REZERVACIJA.OSEBA_ID, OSEBJE.NAZIV as NazivOsebe,'
      '       REZERV_DOLOCILA.AKONTACIJA,'
      
        '       REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.STATUS_GOS' +
        'TA, coalesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PART' +
        'NER_ID) NAR_PARTNER_ID,'
      '       REZERV_DOLOCILA.GOST_ID, REZERV_DOLOCILA.OBRAT_ID,'
      
        '       REZERV_DOLOCILA.PROMO_KODA, REZERVACIJA.NAS_ULICA, REZERV' +
        'ACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, REZERVACIJA.TEL, REZERVAC' +
        'IJA.TEL_GSM,'
      
        '       REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z, REZER' +
        'V_DOLOCILA.OPOMBA_Z2,'
      
        '       cast(RP.PROSTOR_ID as char(15)) as FizicnaSoba, coalesce(' +
        'PROSTOR.STATUS_PROSTOR,-1) as StatusSoba,'
      '       LTRIM(RTRIM('
      '       case when coalesce(REZERV_DOLOCILA.KOLIKO_OTROK,0)<>0'
      
        '            then RTRIM(cast(REZERV_DOLOCILA.KOLIKO_OTROK as char' +
        '(10))) || '#39' x '#39' || P1.NAZIV || '#39' '#39' || RTRIM(cast(REZERV_DOLOCILA' +
        '.POPUST_PROC as char(10))) || '#39' %; '#39
      '            else '#39#39
      '       end'
      '       ||'
      '       case when coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)<>0'
      
        '            then RTRIM(cast(REZERV_DOLOCILA.KOLIKO_OTROK_1 as ch' +
        'ar(10))) || '#39' x '#39' || P2.NAZIV || '#39' '#39' || RTRIM(cast(REZERV_DOLOCI' +
        'LA.POPUST_PROC_1 as char(10))) || '#39' %; '#39
      '            else '#39#39
      '       end'
      '       ||'
      '       case when coalesce(REZERV_DOLOCILA.KOLIKO_OTROK_2,0)<>0'
      
        '            then RTRIM(cast(REZERV_DOLOCILA.KOLIKO_OTROK_2 as ch' +
        'ar(10))) || '#39' x '#39' || P3.NAZIV || '#39' '#39' || RTRIM(cast(REZERV_DOLOCI' +
        'LA.POPUST_PROC_1 as char(10))) || '#39' %; '#39
      '            else '#39#39
      '       end'
      '       ||'
      '       LTRIM(RTRIM(REZERV_DOLOCILA.OPOMBA)))) as OPOMBA1,'
      '        AVANS.ZNESEK as ZnesekAvansa,'
      
        '        coalesce(VRSTA_CENIKA.NAZIV, case when coalesce(REZERVAC' +
        'IJA.POGODBA_ID,0)<>0 then cast(REZERVACIJA.POGODBA_ID as varchar' +
        '2(10))  || '#39' '#39' || POGODBA.KON_OSEBA end) as NAZIV_CENIKA,'
      '        STORITEV.NAZIV as NAZIV_STORITVE'
      'from REZERV_DOLOCILA'
      
        '     inner join REZERVACIJA on REZERV_DOLOCILA.REZERVACIJA_ID = ' +
        'REZERVACIJA.REZERVACIJA_ID'
      
        '     inner join STR_MESTO on REZERV_DOLOCILA.OBRAT_ID = STR_MEST' +
        'O.STR_MESTO_ID'
      
        '     inner join TIP_GOST on REZERV_DOLOCILA.TIP_GOST_ID = TIP_GO' +
        'ST.TIP_GOST_ID'
      
        '     inner join TIP_PROGRAM on REZERV_DOLOCILA.TIP_PROGRAM_ID = ' +
        'TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '     left outer join TIP_PRODKANAL on REZERV_DOLOCILA.TIP_PK_ID=' +
        'TIP_PRODKANAL.TIP_PK_ID'
      
        '     left outer join DRZAVA on REZERV_DOLOCILA.DRZAVA_ID=DRZAVA.' +
        'DRZAVA_ID'
      
        '     left outer join PARTNER on REZERV_DOLOCILA.PARTNER_ID=PARTN' +
        'ER.PARTNER_ID'
      
        '     left outer join PARTNER PLACNIK on PLACNIK.PARTNER_ID = coa' +
        'lesce(REZERV_DOLOCILA.NAR_PARTNER_ID,REZERVACIJA.NAR_PARTNER_ID)'
      
        '     left outer join POGODBA on REZERVACIJA.POGODBA_ID = POGODBA' +
        '.POGODBA_ID'
      
        '     left outer join OSEBJE on OSEBJE.OSEBA_ID = REZERVACIJA.OSE' +
        'BA_ID'
      
        '     left outer join TIP_PROSTOR on REZERV_DOLOCILA.TIP_PROSTORA' +
        '=TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '                                and REZERV_DOLOCILA.VRSTA_PROSTO' +
        'RA=TIP_PROSTOR.VRSTA_PROSTORA'
      
        '     left outer join (select REZERVACIJA_ID, DOLOCILO_ID, min(PR' +
        'OSTOR_ID) PROSTOR_ID from REZERV_PROSTORI'
      
        '                      group by REZERVACIJA_ID, DOLOCILO_ID) RP o' +
        'n REZERV_DOLOCILA.REZERVACIJA_ID = RP.REZERVACIJA_ID AND'
      
        '                                                                ' +
        '  REZERV_DOLOCILA.DOLOCILO_ID = RP.DOLOCILO_ID'
      
        '     left outer join PROSTOR on REZERV_DOLOCILA.OBRAT_ID = PROST' +
        'OR.OBRAT_ID and'
      
        '                                RP.PROSTOR_ID = PROSTOR.PROSTOR_' +
        'ID'
      
        '     left outer join POPUST P1 ON REZERV_DOLOCILA.POPUST_ID=P1.P' +
        'OPUST_ID'
      
        '     left outer join POPUST P2 ON REZERV_DOLOCILA.POPUST_ID_1=P2' +
        '.POPUST_ID'
      
        '     left outer join POPUST P3 ON REZERV_DOLOCILA.POPUST_ID_2=P3' +
        '.POPUST_ID'
      
        '     left outer join (select REZERVACIJA_ID, sum(ZNESEK) ZNESEK,' +
        ' sum(case when RACUN_ID=0 then ZNESEK else 0 end) ZNESEK_O'
      
        '                            from RACUNI_PLACILA where STATUS <> ' +
        '3 and coalesce(REZERVACIJA_ID,0)<>0'
      
        '                            group by REZERVACIJA_ID) AVANS on AV' +
        'ANS.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      
        '     left outer join (SELECT REZERVACIJA_ID, DOLOCILO_ID, DATUM,' +
        ' POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, CENA'
      '                        FROM REZERV_STORITVE_DNEVNI'
      '                       WHERE VRSTA_STORITVE = 3'
      
        '                         AND ID_PROFIL=1) REZERV_STOR on REZERV_' +
        'DOLOCILA.REZERVACIJA_ID = REZERV_STOR.REZERVACIJA_ID'
      
        '                                                     and REZERV_' +
        'DOLOCILA.DOLOCILO_ID = REZERV_STOR.DOLOCILO_ID'
      
        '                                                     and REZERV_' +
        'DOLOCILA.DATUM_ZAC = REZERV_STOR.DATUM'
      
        '     left outer join STORITEV ON STORITEV.VRSTA_STORITVE = REZER' +
        'V_STOR.VRSTA_STORITVE'
      
        '                                   AND STORITEV.STORITEV_ID = RE' +
        'ZERV_STOR.STORITEV_ID'
      
        '     left outer join VRSTA_CENIKA on VRSTA_CENIKA.CENIK_ID = coa' +
        'lesce(REZERV_STOR.POGODBA_ID, REZERV_DOLOCILA.POGODBA_ID)'
      
        '                                       AND VRSTA_CENIKA.REC_ZDR ' +
        '= 1'
      'where REZERVACIJA.STATUS not in ('#39'W'#39','#39'X'#39','#39'L'#39','#39'Y'#39') AND'
      '      --coalesce(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '--      REZERV_DOLOCILA.OBRAT_ID :VezaniObrazi_replace'
      '')
    Left = 476
    Top = 8
    ParamData = <
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end>
    object sqlRezerv_dolocREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacije'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_dolocDOLOCILO_ID: TFloatField
      DisplayLabel = 'Dolocilo'
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezerv_dolocStat_Rez: TStringField
      DisplayLabel = 'Status'
      FieldKind = fkCalculated
      FieldName = 'Stat_Rez'
      Calculated = True
    end
    object sqlRezerv_dolocSTATUS: TStringField
      DisplayLabel = 'Storno'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRezerv_dolocNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezerv_dolocOpisStatG: TStringField
      DisplayLabel = 'Status gosta'
      FieldKind = fkCalculated
      FieldName = 'OpisStatG'
      Calculated = True
    end
    object sqlRezerv_dolocOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlRezerv_dolocPARTNER_ID: TFloatField
      DisplayLabel = 'Partner_id'
      FieldName = 'PARTNER_ID'
    end
    object sqlRezerv_dolocIMESKUPINE: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'IMESKUPINE'
      Size = 80
    end
    object sqlRezerv_dolocDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezerv_dolocDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
    end
    object sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'NAZIVTIPPROSTOR'
      Size = 30
    end
    object sqlRezerv_dolocFizicnaSoba: TStringField
      DisplayLabel = 'Soba'
      FieldName = 'FizicnaSoba'
      Size = 15
    end
    object sqlRezerv_dolocKOLIKO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. sob'
      FieldName = 'KOLIKO_SOB'
    end
    object sqlRezerv_dolocKOLIKO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. oseb'
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlRezerv_dolocKOLIKO_OTROK: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. otrok'
      FieldName = 'KOLIKO_OTROK'
    end
    object sqlRezerv_dolocSteviloOseb: TStringField
      DisplayLabel = 'Oseb(otrok)'
      FieldKind = fkCalculated
      FieldName = 'SteviloOseb'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocKORISTI_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kori'#353#269'eno'
      FieldName = 'KORISTI_OSEB'
    end
    object sqlRezerv_dolocNAZIV_TG: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlRezerv_dolocNAZAV_TP: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'NAZAV_TP'
      Size = 30
    end
    object sqlRezerv_dolocNAZIV_PK: TStringField
      DisplayLabel = 'Prodajni kanal'
      FieldName = 'NAZIV_PK'
      Size = 30
    end
    object sqlRezerv_dolocOsnovnaStoritev: TStringField
      DisplayLabel = 'Osnovna storitev'
      FieldKind = fkCalculated
      FieldName = 'OsnovnaStoritev'
      Size = 50
      Calculated = True
    end
    object sqlRezerv_dolocTIP_OBROK_P: TStringField
      DisplayLabel = 'Za'#269'etni obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlRezerv_dolocTIP_OBROK_O: TStringField
      DisplayLabel = 'Kon'#269'ni obrok'
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object sqlRezerv_dolocPOGODBA_ID: TFloatField
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'
    end
    object sqlRezerv_dolocOpisPogodbe: TStringField
      DisplayLabel = 'Opis pogodbe'
      FieldName = 'OpisPogodbe'
    end
    object sqlRezerv_dolocPlacnik: TStringField
      DisplayLabel = 'Pla'#269'nik'
      FieldName = 'Placnik'
    end
    object sqlRezerv_dolocZnesekAvansa: TFloatField
      DisplayLabel = 'Znesek avansa'
      FieldName = 'ZnesekAvansa'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRezerv_dolocNazivOsebe: TStringField
      DisplayLabel = 'Prvi vpis rezervacije'
      FieldName = 'NazivOsebe'
    end
    object sqlRezerv_dolocOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlRezerv_dolocTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
      Visible = False
    end
    object sqlRezerv_dolocTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlRezerv_dolocSTATUS_R: TStringField
      FieldName = 'STATUS_R'
      Visible = False
      Size = 1
    end
    object sqlRezerv_dolocSif_OsnStoritev: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Sif_OsnStoritev'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocPogodbaID: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'PogodbaID'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocValutaID: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'ValutaID'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocOznakaValute: TStringField
      FieldKind = fkCalculated
      FieldName = 'OznakaValute'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocCenik_ai: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Cenik_ai'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocAktivnih_sob: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. sob'
      FieldKind = fkCalculated
      FieldName = 'Aktivnih_sob'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocAktivnih_oseb: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. oseb'
      FieldKind = fkCalculated
      FieldName = 'Aktivnih_oseb'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocAktivnih_otrok: TIntegerField
      Alignment = taLeftJustify
      FieldKind = fkCalculated
      FieldName = 'Aktivnih_otrok'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlRezerv_dolocPromet: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Promet'
      Visible = False
      Calculated = True
    end
    object sqlRezerv_dolocOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlRezerv_dolocALI_ZASEDA_LEZ: TStringField
      FieldName = 'ALI_ZASEDA_LEZ'
      Visible = False
      Size = 1
    end
    object sqlRezerv_dolocSTATUS_GOSTA: TStringField
      FieldName = 'STATUS_GOSTA'
      Visible = False
      Size = 3
    end
    object sqlRezerv_dolocNAR_PARTNER_ID: TFloatField
      FieldName = 'NAR_PARTNER_ID'
      Visible = False
    end
    object sqlRezerv_dolocTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      LookupDataSet = sql_Obr_vse_sobe
      Visible = False
    end
    object sqlRezerv_dolocGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRezerv_dolocInfo: TStringField
      FieldKind = fkCalculated
      FieldName = 'Info'
      Calculated = True
    end
    object sqlRezerv_dolocOPOMBA1: TStringField
      DisplayWidth = 220
      FieldName = 'OPOMBA1'
      LookupDataSet = sql_Obr_vse_sobe
      Size = 500
    end
    object sqlRezerv_dolocKOLIKO_OTROK_1: TFloatField
      FieldName = 'KOLIKO_OTROK_1'
    end
    object sqlRezerv_dolocPOPUST_PROC_1: TFloatField
      FieldName = 'POPUST_PROC_1'
    end
    object sqlRezerv_dolocKOLIKO_OTROK_2: TFloatField
      FieldName = 'KOLIKO_OTROK_2'
    end
    object sqlRezerv_dolocPOPUST_PROC_2: TFloatField
      FieldName = 'POPUST_PROC_2'
    end
    object sqlRezerv_dolocKOLIKO_OTROK_3: TFloatField
      FieldName = 'KOLIKO_OTROK_3'
    end
    object sqlRezerv_dolocPOPUST_PROC_3: TFloatField
      FieldName = 'POPUST_PROC_3'
    end
    object sqlRezerv_dolocJeCRM: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'JeCRM'
      Calculated = True
    end
    object sqlRezerv_dolocAKONTACIJA: TFloatField
      FieldName = 'AKONTACIJA'
    end
    object sqlRezerv_dolocOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 2000
    end
    object sqlRezerv_dolocOPOMBA_R: TStringField
      FieldName = 'OPOMBA_R'
      Size = 500
    end
    object sqlRezerv_dolocStBivanj: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = #352't. Bivanj'
      FieldKind = fkCalculated
      FieldName = 'StBivanj'
      Calculated = True
    end
    object sqlRezerv_dolocOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlRezerv_dolocStatusSoba: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StatusSoba'
      Calculated = True
    end
    object sqlRezerv_dolocOBRAT: TStringField
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlRezerv_dolocPROMO_KODA: TStringField
      FieldName = 'PROMO_KODA'
      Origin = 'PROMO_KODA'
      Size = 30
    end
    object sqlRezerv_dolocNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Origin = 'NAS_ULICA'
      Size = 30
    end
    object sqlRezerv_dolocPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Origin = 'POSTA_ID'
      Size = 9
    end
    object sqlRezerv_dolocNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Origin = 'NAS_POSTA'
      Size = 30
    end
    object sqlRezerv_dolocTEL: TStringField
      FieldName = 'TEL'
      Origin = 'TEL'
      Size = 50
    end
    object sqlRezerv_dolocTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Origin = 'TEL_GSM'
      Size = 50
    end
    object sqlRezerv_dolocOPOMBA_G: TStringField
      FieldName = 'OPOMBA_G'
      Origin = 'OPOMBA_G'
      Size = 1000
    end
    object sqlRezerv_dolocOPOMBA_Z: TStringField
      FieldName = 'OPOMBA_Z'
      Origin = 'OPOMBA_Z'
      Size = 150
    end
    object sqlRezerv_dolocOPOMBA_Z2: TStringField
      FieldName = 'OPOMBA_Z2'
      Origin = 'OPOMBA_Z2'
      Size = 1000
    end
    object sqlRezerv_dolocRELACIJA: TStringField
      FieldName = 'RELACIJA'
      Origin = 'RELACIJA'
      Size = 200
    end
    object sqlRezerv_dolocPREVOZ: TFloatField
      FieldName = 'PREVOZ'
      Origin = 'PREVOZ'
    end
    object sqlRezerv_dolocNAZIV_CENIKA: TStringField
      FieldName = 'NAZIV_CENIKA'
      Origin = 'NAZIV_CENIKA'
      Size = 211
    end
    object sqlRezerv_dolocNAZIV_STORITVE: TStringField
      FieldName = 'NAZIV_STORITVE'
      Origin = 'NAZIV_STORITVE'
      Size = 45
    end
  end
  object sqlRezerv_stor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_STORITVE.VRSTA_STORITVE, REZERV_STORITVE.STORITEV_' +
        'ID,'
      
        '       REZERV_STORITVE.OBLIKA_STORITVE, REZERV_STORITVE.POGODBA_' +
        'ID,'
      
        '       REZERV_STORITVE.KOLICINA, REZERV_STORITVE.CENA, REZERV_ST' +
        'ORITVE.VALUTA_ID ,REZERV_STORITVE.CENIK_AI,'
      '       STORITEV.CENA_NA_SOBO,'
      
        '       decode(REZERV_STORITVE.VRSTA_STORITVE,3,REZERV_STORITVE.C' +
        'ENA/nvl(CENIK_SEST.KOLICINA,1),REZERV_STORITVE.CENA) CENA_DAN'
      'from REZERV_STORITVE,STORITEV,CENIK_SEST'
      'where REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI(+)'
      '  and nvl(CENIK_SEST.VRSTA_STORITVE,1) = 1'
      '  and REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and REZERV_STORITVE.REZERVACIJA_ID = :Rezervacija'
      '  and REZERV_STORITVE.DOLOCILO_ID = :Dolocilo'
      '')
    Left = 474
    Top = 104
    ParamData = <
      item
        Name = 'Rezervacija'
        DataType = ftInteger
      end
      item
        Name = 'Dolocilo'
        DataType = ftInteger
      end>
    object sqlRezerv_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlRezerv_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlRezerv_storPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlRezerv_storVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlRezerv_storCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlRezerv_storCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlRezerv_storOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlRezerv_storKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlRezerv_storCENA_NA_SOBO: TFloatField
      FieldName = 'CENA_NA_SOBO'
    end
    object sqlRezerv_storCENA_DAN: TFloatField
      FieldName = 'CENA_DAN'
    end
  end
  object sqlRezerv_sobe: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select R.PROSTOR_ID, P.STATUS_PROSTOR'
      'from REZERV_PROSTORI R, PROSTOR P'
      'where R.VRSTA_PROSTORA = P.VRSTA_PROSTORA AND'
      '      R.PROSTOR_ID = P.PROSTOR_ID AND'
      '      P.OBRAT_ID = :Obrat AND'
      '      R.REZERVACIJA_ID = :Rezervacija AND'
      '      R.DOLOCILO_ID = :Dolocilo')
    Left = 474
    Top = 152
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Rezervacija'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dolocilo'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRezerv_sobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlRezerv_sobeSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Origin = 'STATUS_PROSTOR'
    end
  end
  object sqlAktivRez: TFDQuery
    OnCalcFields = sqlAktivRezCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,'
      '       REZERVACIJA.NAZIV_OSEBA,REZERVACIJA.PARTNER_ID,'
      '       REZERVACIJA.STATUS,REZERV_DOLOCILA.STATUS,'
      '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,'
      '       REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB'
      'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR'
      
        'where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat'
      'order by REZERV_DOLOCILA.TIP_PROSTORA,REZERVACIJA.NAZIV_OSEBA')
    Left = 474
    Top = 264
    ParamData = <
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        Value = 35797d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end>
    object sqlAktivRezREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlAktivRezDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlAktivRezNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlAktivRezPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlAktivRezSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlAktivRezSTATUS_1: TStringField
      FieldName = 'STATUS_1'
      Size = 1
    end
    object sqlAktivRezDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlAktivRezDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlAktivRezTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlAktivRezIMESKUPINE: TStringField
      FieldName = 'IMESKUPINE'
      Size = 40
    end
    object sqlAktivRezNAZIVTIPPROSTOR: TStringField
      FieldName = 'NAZIVTIPPROSTOR'
      Size = 30
    end
    object sqlAktivRezKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object sqlAktivRezKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlAktivRezKORISTI_OSEB: TFloatField
      FieldName = 'KORISTI_OSEB'
    end
    object sqlAktivRezZnesekAvansa: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZnesekAvansa'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsAktivRez: TDataSource
    DataSet = sqlAktivRez
    Left = 474
    Top = 312
  end
  object sqlPopustGosta: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select POPUST_ID,POPUST_ODS'
      'from PREMESTITEV'
      'where PRIJAVA_ID = :Prijava AND'
      '      VRSTA_STORITVE = 3 AND'
      '      STATUS = '#39'A'#39)
    Left = 160
    Top = 104
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlPopustGostaPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object sqlPopustGostaPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
    end
  end
  object sqlOdhodi_rez: TFDQuery
    OnCalcFields = sqlOdhodi_rezCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT A.Odhod, A.Tip, A.Naziv, A.Oznaka, sum(A.Oseb) as Oseb, s' +
        'um(A.Sob) as Sob'
      'FROM ('
      'SELECT PRIJAVA.DAT_ODH as Odhod,'
      
        '       PREMESTITEV.TIP_PROSTOR_ID as Tip, TIP_PROSTOR.NAZIV as N' +
        'aziv,'
      '       '#39'P'#39' as Oznaka,'
      '       COUNT(DISTINCT PRIJAVA.PRIJAVA_ID) as Oseb,'
      '       COUNT(DISTINCT PREMESTITEV.PROSTOR_ID) as Sob'
      'FROM PRIJAVA, PREMESTITEV, TIP_PROSTOR'
      'WHERE PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID  and'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.STATUS <> '#39'N'#39' and'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA.DAT_ODH >= :DatOd and'
      '      PRIJAVA.DAT_ODH <= :DatDo and'
      '      PRIJAVA.OBRAT_ID = :Obrat'
      
        'GROUP BY PRIJAVA.DAT_ODH,PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR' +
        '.NAZIV'
      'UNION'
      'select REZERV_DOLOCILA.DATUM_KON as Odhod,'
      
        '       REZERV_DOLOCILA.TIP_PROSTORA as Tip, TIP_PROSTOR.NAZIV as' +
        ' Naziv,'
      '       '#39'R'#39' as Oznaka,'
      
        '       SUM(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      
        '       SUM(REZERV_DOLOCILA.KOLIKO_SOB - Round(REZERV_DOLOCILA.KO' +
        'RISTI_OSEB /'
      
        #9#9#9#9'              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.K' +
        'OLIKO_SOB))) as Sob'
      'from REZERV_DOLOCILA,TIP_PROSTOR'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd and'
      '      REZERV_DOLOCILA.DATUM_KON <= :DatDo and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes and'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      
        'group by REZERV_DOLOCILA.DATUM_KON,REZERV_DOLOCILA.TIP_PROSTORA,' +
        'TIP_PROSTOR.NAZIV'
      ') A'
      'group by A.Odhod, A.Tip, A.Naziv, A.Oznaka'
      'order by A.Odhod, A.Tip, A.Oznaka')
    Left = 120
    Top = 248
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36636d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36677d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36650d
      end>
    object sqlOdhodi_rezODHOD: TDateTimeField
      FieldName = 'ODHOD'
    end
    object sqlOdhodi_rezTIP: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TIP'
    end
    object sqlOdhodi_rezNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlOdhodi_rezOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 1
    end
    object sqlOdhodi_rezOSEB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'OSEB'
    end
    object sqlOdhodi_rezSOB: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SOB'
    end
    object sqlOdhodi_rezOpis: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis'
      Calculated = True
    end
  end
  object dsOdhodi_rez: TDataSource
    DataSet = sqlOdhodi_rez
    Left = 120
    Top = 304
  end
  object tblPrijave: TFDQuery
    OnCalcFields = tblPrijaveCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PRIJAVA.OBRAT_ID,PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID,'
      
        '       PRIJAVA.DAT_PRI,Trunc(PRIJAVA.DATUM_ODHODA) as DAT_ODH, P' +
        'REMESTITEV.PROSTOR_ID as SobaGosta,'
      '       DRZAVA.OZNAKA as DrzavaGosta, GOST.NAZIV as ImeGosta,'
      '       GOST.PRIIMEK, GOST.IME,'
      '       GOST.KRAJ_ROJSTVA, GOST.DAT_ROJSTVA as DatumRojstva'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA'
      'where PRIJAVA.GOST_ID=GOST.GOST_ID AND'
      
        '      decode(GOST.DRZAVLJAN_ID,null,GOST.DRZAVA_ID,GOST.DRZAVLJA' +
        'N_ID)=DRZAVA.DRZAVA_ID(+) AND'
      '      GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) AND'
      '      nvl(STATUS_GOSTA.NAZIV,'#39' '#39')<>:BrezUNZ AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVLJEN<>'#39'S'#39' AND'
      '      PRIJAVA.OBRAT_ID>=:OdObr AND'
      '      PRIJAVA.OBRAT_ID<=:DoObr AND'
      '      PRIJAVA.OBRAT_ID not in (:SM_Izloci) AND'
      '      PRIJAVA.DATUM_SPREMEMBE>=:OdDat AND'
      '      PRIJAVA.DATUM_SPREMEMBE<=:DoDat'
      'order by PRIJAVA.OBRAT_ID')
    Left = 16
    Top = 106
    ParamData = <
      item
        Name = 'BREZUNZ'
        ParamType = ptInput
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'SM_Izloci'
        DataType = ftString
        ParamType = ptInput
        Value = '0'
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 41640d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 41669d
      end>
    object tblPrijavePriimek_G: TStringField
      DisplayLabel = 'Priimek'
      DisplayWidth = 23
      FieldKind = fkCalculated
      FieldName = 'Priimek_G'
      Calculated = True
    end
    object tblPrijaveIme_G: TStringField
      DisplayLabel = 'Ime'
      DisplayWidth = 23
      FieldKind = fkCalculated
      FieldName = 'Ime_G'
      Calculated = True
    end
    object tblPrijaveSOBAGOSTA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      DisplayWidth = 9
      FieldName = 'SOBAGOSTA'
    end
    object tblPrijaveDATUMROJSTVA: TDateTimeField
      DisplayLabel = 'Datum rojstva'
      DisplayWidth = 10
      FieldName = 'DATUMROJSTVA'
    end
    object tblPrijaveKrajRojstva: TStringField
      DisplayLabel = 'Kraj rojstva'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'KrajRojstva'
      Size = 60
      Calculated = True
    end
    object tblPrijaveDRZAVAGOSTA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'DRZAVAGOSTA'
      Size = 5
    end
    object tblPrijaveDatumPrihoda: TDateField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'DatumPrihoda'
      Calculated = True
    end
    object tblPrijaveDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'DAT_ODH'
    end
    object tblPrijaveOBRAT_ID: TFloatField
      DisplayLabel = 'Obrat'
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
    end
    object tblPrijavePRIJAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIJAVA_ID'
      Visible = False
    end
    object tblPrijaveGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Visible = False
    end
    object tblPrijaveDAT_PRI: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_PRI'
      Visible = False
    end
    object tblPrijaveIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Visible = False
      Size = 50
    end
    object tblPrijavePRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Visible = False
      Size = 40
    end
    object tblPrijaveIME: TStringField
      FieldName = 'IME'
      Visible = False
      Size = 40
    end
    object tblPrijaveKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Visible = False
      Size = 60
    end
    object tblPrijaveErr: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Err'
      Visible = False
      Calculated = True
    end
  end
  object sqlPrispeli: TFDQuery
    OnCalcFields = sqlPrispeliCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.PROSTOR_ID, STORI' +
        'TEV.NAZIV as STORITEV,'
      
        '       DRZAVA.OZNAKA,NVL(PRIJAVA.SKUPINA_ID,0) as SKUPINA_ID,PAR' +
        'TNER.NAZIV as SKUPINA,'
      '       NVL(PRIJAVA.REZERVACIJA_ID,0) as REZERVACIJA_ID,'
      '       PRIJAVA.POSTAVKA_ID as DOLOCILO,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_P,'
      
        '       TIP_GOST.NAZIV as TIPGOSTA, TIP_PROGRAM.NAZIV as TIPPROGR' +
        'AMA, TIP_PRODKANAL.NAZIV as PRODAJNIKANAL,'
      
        '       decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.CENA_SI' +
        'T,PREMESTITEV.CENA_VLT) as CenaStor,'
      
        '       VALUTA.OZNAKA as Valuta,PREMESTITEV.POPUST_ODS,PREMESTITE' +
        'V.POGODBA_ID,PREMESTITEV.OBROKI,'
      
        '       PRIJAVA.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA, GOST.TIP_S' +
        'TALNOSTI_ID, GOST.EMAIL, OSEBJE.NAZIV Gostitelj'
      
        'FROM PRIJAVA,PREMESTITEV,GOST,STATUS_GOSTA,OSEBJE,DRZAVA,PARTNER' +
        ',STORITEV,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,VALUTA'
      'WHERE GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      PRIJAVA.NOSILEC_ID = OSEBJE.OSEBA_ID(+) AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) AND'
      '      PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID(+) AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 3 AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      PRIJAVA.DAT_PRI >= :OdDatum AND'
      '      PRIJAVA.DAT_PRI <= :DoDatum AND'
      '      PRIJAVA.OBRAT_ID =:Obrat'
      
        'ORDER BY PARTNER.NAZIV,PRIJAVA.REZERVACIJA_ID,PREMESTITEV.PROSTO' +
        'R_ID,PRIJAVA.PRIJAVA_ID')
    Left = 372
    Top = 312
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 705
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36708d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36819d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2101011
      end>
    object sqlPrispeliPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijava'
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrispeliIMEGOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlPrispeliPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlPrispeliSTORITEV: TStringField
      DisplayLabel = 'Naziv storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrispeliOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlPrispeliSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlPrispeliDAT_PRI: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DAT_PRI'
    end
    object sqlPrispeliDAT_ODH: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DAT_ODH'
    end
    object sqlPrispeliTIP_OBROK_P: TStringField
      DisplayLabel = 'Za'#269'. obrok'
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlPrispeliStatusG: TStringField
      DisplayLabel = 'Status'
      FieldKind = fkCalculated
      FieldName = 'StatusG'
      Size = 30
      Calculated = True
    end
    object sqlPrispeliSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Visible = False
      Size = 30
    end
    object sqlPrispeliTIPGOSTA: TStringField
      DisplayLabel = 'Tip gosta'
      FieldName = 'TIPGOSTA'
      Size = 30
    end
    object sqlPrispeliTIPPROGRAMA: TStringField
      DisplayLabel = 'Tip programa'
      FieldName = 'TIPPROGRAMA'
      Size = 30
    end
    object sqlPrispeliPRODAJNIKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      FieldName = 'PRODAJNIKANAL'
      Size = 30
    end
    object sqlPrispeliVALUTA: TStringField
      DisplayLabel = 'Valuta'
      FieldName = 'VALUTA'
      Size = 5
    end
    object sqlPrispeliCena: TStringField
      Alignment = taRightJustify
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      Calculated = True
    end
    object sqlPrispeliREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlPrispeliDOLOCILO: TFloatField
      DisplayLabel = 'Dolo'#269'ilo'
      FieldName = 'DOLOCILO'
    end
    object sqlPrispeliSKUPINA_ID: TFloatField
      DisplayLabel = 'Skupina ID'
      FieldName = 'SKUPINA_ID'
    end
    object sqlPrispeliCENASTOR: TFloatField
      FieldName = 'CENASTOR'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrispeliPOGODBA_ID: TFloatField
      DisplayLabel = 'Pogodba'
      FieldName = 'POGODBA_ID'
    end
    object sqlPrispeliOBROKI: TStringField
      FieldName = 'OBROKI'
      Size = 3
    end
    object sqlPrispeliPostrezba: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'Postrezba'
      Size = 5
      Calculated = True
    end
    object sqlPrispeliTIP_PROSTOR_ID: TFloatField
      DisplayLabel = 'Tip prostora ID'
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlPrispeliPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
      Visible = False
    end
    object sqlPrispeliProcentPop: TStringField
      DisplayLabel = 'Popust'
      FieldKind = fkCalculated
      FieldName = 'ProcentPop'
      Calculated = True
    end
    object sqlPrispeliDAT_ROJSTVA: TDateTimeField
      DisplayLabel = 'Rojen'
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlPrispeliAstro_simbol: TStringField
      FieldKind = fkCalculated
      FieldName = 'Astro_simbol'
      Calculated = True
    end
    object sqlPrispeliPlacilo: TStringField
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Calculated = True
    end
    object sqlPrispeliCenik: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Cenik'
      Size = 30
      Calculated = True
    end
    object sqlPrispeliGOST_ID: TFloatField
      DisplayLabel = 'Gost ID'
      FieldName = 'GOST_ID'
    end
    object sqlPrispeliEMAIL: TStringField
      DisplayLabel = 'e-mail'
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlPrispeliNosilec: TStringField
      FieldKind = fkCalculated
      FieldName = 'Nosilec'
      Calculated = True
    end
    object sqlPrispeliGOSTITELJ: TStringField
      DisplayLabel = 'Gostitelj'
      FieldName = 'GOSTITELJ'
      Size = 50
    end
    object sqlPrispeliCRM: TFloatField
      FieldName = 'CRM'
      Origin = 'CRM'
      Visible = False
    end
    object sqlPrispeliNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
      Origin = 'NIVO_CLANSTVA'
      Visible = False
    end
    object sqlPrispeliTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
      Origin = 'TIP_STALNOSTI_ID'
      Visible = False
    end
  end
  object dsPrispeli: TDataSource
    DataSet = sqlPrispeli
    Left = 372
    Top = 368
  end
  object tblPrijave_obr: TFDQuery
    OnCalcFields = tblPrijave_obrCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select PRIJAVA_OBROKI.OBRAT_ID, PRIJAVA_OBROKI.DATUM, '
      '       PRIJAVA_OBROKI.PRIJAVA_ID, '
      '       PRIJAVA_OBROKI.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS,'
      '       TIP_STALNOSTI.NAZIV as Pomembnost,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       PRIJAVA_OBROKI.KOLICINA_Z, PRIJAVA_OBROKI.KOLICINA_K, PRI' +
        'JAVA_OBROKI.KOLICINA_V,'
      
        '       PRIJAVA_OBROKI.STORITEV_ID_Z, PRIJAVA_OBROKI.STORITEV_ID_' +
        'K, PRIJAVA_OBROKI.STORITEV_ID_V,'
      
        '       PRIJAVA_OBROKI.DIETA, PRIJAVA_OBROKI.FLAMBE, PRIJAVA_OBRO' +
        'KI.DIETA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID,'
      '       SZ.NAZIV Naziv_Z,SK.NAZIV Naziv_K,SV.NAZIV Naziv_V'
      'from PRIJAVA_OBROKI '
      
        '       left outer join STORITEV SZ on PRIJAVA_OBROKI.STORITEV_ID' +
        '_Z = SZ.STORITEV_ID and'
      '                                      SZ.VRSTA_STORITVE = 2'
      
        '       left outer join STORITEV SK on PRIJAVA_OBROKI.STORITEV_ID' +
        '_K = SK.STORITEV_ID and'
      '                                      SK.VRSTA_STORITVE = 2'
      
        '       left outer join STORITEV SV on PRIJAVA_OBROKI.STORITEV_ID' +
        '_V = SV.STORITEV_ID and'
      '                                      SV.VRSTA_STORITVE = 2'
      
        '       left outer join PRIJAVA on PRIJAVA_OBROKI.PRIJAVA_ID = PR' +
        'IJAVA.PRIJAVA_ID'
      
        '       left outer join PARTNER on PRIJAVA.SKUPINA_ID = PARTNER.P' +
        'ARTNER_ID'
      '       left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        '       left outer join DRZAVA on GOST.DRZAVA_ID = DRZAVA.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GO' +
        'STA.STATUS_GOSTA_ID '
      
        '       left outer join TIP_STALNOSTI on TIP_STALNOSTI.TIP_STALNO' +
        'STI_ID = GOST.TIP_STALNOSTI_ID'
      
        '                                    and GOST.TIP_STALNOSTI_ID >=' +
        ' 1'
      '    ,PROSTOR, TIP_PROSTOR'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat and'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat and'
      '      PRIJAVA_OBROKI.DATUM = :Datum and'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'order by PRIJAVA_OBROKI.PROSTOR_ID,PRIJAVA_OBROKI.PRIJAVA_ID')
    Left = 162
    Top = 8
    ParamData = <
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36526d
      end>
    object tblPrijave_obrOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblPrijave_obrDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object tblPrijave_obrPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object tblPrijave_obrPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblPrijave_obrKOLICINA_Z: TFloatField
      FieldName = 'KOLICINA_Z'
    end
    object tblPrijave_obrKOLICINA_K: TFloatField
      FieldName = 'KOLICINA_K'
    end
    object tblPrijave_obrKOLICINA_V: TFloatField
      FieldName = 'KOLICINA_V'
    end
    object tblPrijave_obrSTORITEV_ID_Z: TFloatField
      FieldName = 'STORITEV_ID_Z'
    end
    object tblPrijave_obrSTORITEV_ID_K: TFloatField
      FieldName = 'STORITEV_ID_K'
    end
    object tblPrijave_obrSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
    end
    object tblPrijave_obrImeGosta: TStringField
      FieldName = 'ImeGosta'
      Size = 30
    end
    object tblPrijave_obrDatumPrih: TDateTimeField
      FieldName = 'DatumPrih'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object tblPrijave_obrDatumOdh: TDateTimeField
      FieldName = 'DatumOdh'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object tblPrijave_obrRojstniDan: TStringField
      FieldKind = fkCalculated
      FieldName = 'RojstniDan'
      Size = 10
      Calculated = True
    end
    object tblPrijave_obrJeOtrok: TStringField
      FieldKind = fkCalculated
      FieldName = 'JeOtrok'
      Size = 10
      Calculated = True
    end
    object tblPrijave_obrJeOtrokOpis: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'JeOtrokOpis'
      Size = 10
      Calculated = True
    end
    object tblPrijave_obrProcent: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Procent'
      Calculated = True
    end
    object tblPrijave_obrDrzava: TStringField
      FieldName = 'Drzava'
      Size = 5
    end
    object tblPrijave_obrRestavracija: TStringField
      FieldKind = fkCalculated
      FieldName = 'Restavracija'
      Calculated = True
    end
    object tblPrijave_obrDIETA: TStringField
      FieldName = 'DIETA'
      Size = 1
    end
    object tblPrijave_obrFLAMBE: TStringField
      FieldName = 'FLAMBE'
      Size = 1
    end
    object tblPrijave_obrDietaOpis: TStringField
      FieldKind = fkCalculated
      FieldName = 'DietaOpis'
      Calculated = True
    end
    object tblPrijave_obrNAZIV_Z: TStringField
      FieldName = 'NAZIV_Z'
      Size = 30
    end
    object tblPrijave_obrNAZIV_K: TStringField
      FieldName = 'NAZIV_K'
      Size = 30
    end
    object tblPrijave_obrNAZIV_V: TStringField
      FieldName = 'NAZIV_V'
      Size = 30
    end
    object tblPrijave_obrDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
    end
    object tblPrijave_obrPostrezba: TStringField
      FieldKind = fkCalculated
      FieldName = 'Postrezba'
      Size = 5
      Calculated = True
    end
    object tblPrijave_obrStatus: TStringField
      FieldName = 'Status'
      Visible = False
      Size = 30
    end
    object tblPrijave_obrStatusG: TStringField
      DisplayLabel = 'Status'
      FieldKind = fkCalculated
      FieldName = 'StatusG'
      Size = 30
      Calculated = True
    end
    object tblPrijave_obrTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblPrijave_obrSkupina: TStringField
      DisplayWidth = 30
      FieldName = 'Skupina'
      Size = 30
    end
    object tblPrijave_obrDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
      Origin = 'DAT_ROJSTVA'
    end
    object tblPrijave_obrPOMEMBNOST: TStringField
      FieldName = 'POMEMBNOST'
      Origin = 'POMEMBNOST'
      Size = 30
    end
  end
  object tblProstor_L: TFDQuery
    OnCalcFields = tblProstor_LCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select distinct PROSTOR.OBRAT_ID,PROSTOR.PROSTOR_ID,PROSTOR.TIP_' +
        'PROSTOR_ID,PROSTOR.RAJON,'
      '       PROSTOR.STATUS_PROSTOR, PROSTOR.OPIS_LEGE,'
      
        '       PROSTOR.STATUS_N, PROSTOR.DAT_NEUPORAB_OD, PROSTOR.DAT_NE' +
        'UPORAB_DO, PROSTOR.OPOMBA OPOMBA_N,'
      
        '       decode(PREMESTITEV.DAT_KON,null,0,1) as Zasedena, 0.0 as ' +
        'Rezervirana,0.0 as K_N'
      'from PROSTOR,PREMESTITEV'
      'where PROSTOR.OBRAT_ID=PREMESTITEV.OBRAT_ID(+) and'
      '      PROSTOR.VRSTA_PROSTORA=PREMESTITEV.VRSTA_PROSTORA(+) and'
      '      PROSTOR.PROSTOR_ID=PREMESTITEV.PROSTOR_ID(+) and'
      '      PREMESTITEV.DAT_KON(+) > :Datum   AND'
      '      '#39'A'#39'=PREMESTITEV.STATUS(+) and'
      '      3=PREMESTITEV.VRSTA_STORITVE(+) and'
      '      PROSTOR.OBRAT_ID=:Obrat'
      '')
    Left = 370
    Top = 112
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object tblProstor_LOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblProstor_LPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblProstor_LTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblProstor_LRAJON: TStringField
      FieldName = 'RAJON'
      Size = 5
    end
    object tblProstor_LSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
    end
    object tblProstor_LZASEDENA: TFloatField
      FieldName = 'ZASEDENA'
    end
    object tblProstor_LREZERVIRANA: TFloatField
      FieldName = 'REZERVIRANA'
    end
    object tblProstor_LImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object tblProstor_LOznaka: TStringField
      FieldKind = fkCalculated
      FieldName = 'Oznaka'
      Size = 15
      Calculated = True
    end
    object tblProstor_LStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'Status'
      Size = 10
      Calculated = True
    end
    object tblProstor_LProsta: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'Prosta'
      Calculated = True
    end
    object tblProstor_LZasedenaDo: TDateField
      FieldKind = fkCalculated
      FieldName = 'ZasedenaDo'
      Calculated = True
    end
    object tblProstor_LNazivTipa: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivTipa'
      Size = 30
      Calculated = True
    end
    object tblProstor_LOpisKapacit: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisKapacit'
      Calculated = True
    end
    object tblProstor_LOdhod: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'Odhod'
      Calculated = True
    end
    object tblProstor_LRezerviranaOd: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'RezerviranaOd'
      Calculated = True
    end
    object tblProstor_LRezerviranaDo: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'RezerviranaDo'
      Calculated = True
    end
    object tblProstor_LRezerviranaIme: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'RezerviranaIme'
      Size = 30
      Calculated = True
    end
    object tblProstor_LDatumRojstva: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumRojstva'
      Calculated = True
    end
    object tblProstor_LLetoRojstva: TStringField
      FieldKind = fkCalculated
      FieldName = 'LetoRojstva'
      Size = 4
      Calculated = True
    end
    object tblProstor_LK_N: TFloatField
      FieldName = 'K_N'
    end
    object tblProstor_LOPIS_LEGE: TStringField
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object tblProstor_LOpomba: TStringField
      DisplayWidth = 100
      FieldKind = fkCalculated
      FieldName = 'Opomba'
      Size = 250
      Calculated = True
    end
    object tblProstor_LSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
    end
    object tblProstor_LDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
    end
    object tblProstor_LDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
    end
    object tblProstor_LOPOMBA_N: TStringField
      FieldName = 'OPOMBA_N'
      Size = 100
    end
  end
  object sqlFizSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC,REZE' +
        'RV_DOLOCILA.DATUM_KON,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA as Naziv_dol,REZERV_PROSTORI.' +
        'NAZIV_OSEBA as Naziv_sob '
      'from REZERV_PROSTORI,REZERV_DOLOCILA'
      
        'where REZERV_PROSTORI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACI' +
        'JA_ID'
      '  and REZERV_PROSTORI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID'
      '  and nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39
      '  and REZERV_PROSTORI.KOLIKO_OSEB > REZERV_PROSTORI.KORISTI_OSEB'
      '  and REZERV_DOLOCILA.DATUM_ZAC >= :Datum'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      'order by REZERV_PROSTORI.PROSTOR_ID,REZERV_DOLOCILA.DATUM_ZAC')
    Left = 368
    Top = 216
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlFizSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlFizSobeDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlFizSobeDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlFizSobeNAZIV_DOL: TStringField
      FieldName = 'NAZIV_DOL'
      Size = 50
    end
    object sqlFizSobeNAZIV_SOB: TStringField
      FieldName = 'NAZIV_SOB'
      Size = 50
    end
  end
  object sqlNapovedKuh: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'
      '       sum(OSEB) as Oseb,'
      '       sum(KOLICINA_Z) as KOLICINA_Z,'
      '       sum(KOLICINA_K) as KOLICINA_K,'
      '       sum(KOLICINA_V) as KOLICINA_V,'
      '       sum(KOLICINA_Z_D) as KOLICINA_Z_D,'
      '       sum(KOLICINA_K_D) as KOLICINA_K_D,'
      '       sum(KOLICINA_V_D) as KOLICINA_V_D,'
      '       sum(KOLICINA_Z_F) as KOLICINA_Z_F,'
      '       sum(KOLICINA_K_F) as KOLICINA_K_F,'
      '       sum(KOLICINA_V_F) as KOLICINA_V_F,'
      
        '       0.0 as Kolicina_Z_O, 0.0 as Kolicina_K_O, 0.0 as Kolicina' +
        '_V_O'
      'from ('
      'select PRIJAVA_OBROKI.DATUM,'
      '       PARTNER.NAZIV as Skupina, '
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then trunc(PRIJAVA.DAT_PR' +
        'I) else null end PRIHOD,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH else' +
        ' null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '       count(1) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_Z,0)) as KOLICINA_Z_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_K,0)) as KOLICINA_K_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_V,0)) as KOLICINA_V_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_Z,0)) as KOLICINA_Z_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_K,0)) as KOLICINA_K_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_V,0)) as KOLICINA_V_F'
      
        'from PRIJAVA_OBROKI,PRIJAVA left outer join PARTNER on PRIJAVA.S' +
        'KUPINA_ID = PARTNER.PARTNER_ID'
      '     ,GOST,DRZAVA'
      'where PRIJAVA_OBROKI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PRIJAVA_OBROKI.OBRAT_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.datum >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.datum <= :DatR_Do AND'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K)) AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'group by PRIJAVA_OBROKI.DATUM,PARTNER.NAZIV,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then trunc(PRIJAVA.DAT_' +
        'PRI) else null end,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH el' +
        'se null end,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      'UNION ALL'
      'select R.DATUM, R.SKUPINA, R.PRIHOD, R.ODHOD, '
      '       R.DRZAVA_ID,R.OZNAKA,R.NAZIV,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.OSEB, decode(sig' +
        'n(RO.OSEB-R.KORISTI_OSEB),1,RO.OSEB-R.KORISTI_OSEB,0))) as Oseb,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z, deco' +
        'de(sign(RO.KOLICINA_Z-R.KORISTI_OSEB),1,RO.KOLICINA_Z-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_Z,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K, deco' +
        'de(sign(RO.KOLICINA_K-R.KORISTI_OSEB),1,RO.KOLICINA_K-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_K,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V, deco' +
        'de(sign(RO.KOLICINA_V-R.KORISTI_OSEB),1,RO.KOLICINA_V-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_V,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_D, de' +
        'code(sign(RO.KOLICINA_Z_D-R.KORISTI_OSEB),1,RO.KOLICINA_Z_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_D, de' +
        'code(sign(RO.KOLICINA_K_D-R.KORISTI_OSEB),1,RO.KOLICINA_K_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_D, de' +
        'code(sign(RO.KOLICINA_V_D-R.KORISTI_OSEB),1,RO.KOLICINA_V_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_F, de' +
        'code(sign(RO.KOLICINA_Z_F-R.KORISTI_OSEB),1,RO.KOLICINA_Z_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_F, de' +
        'code(sign(RO.KOLICINA_K_F-R.KORISTI_OSEB),1,RO.KOLICINA_K_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_F, de' +
        'code(sign(RO.KOLICINA_V_F-R.KORISTI_OSEB),1,RO.KOLICINA_V_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_F'
      'from'
      '('
      
        'select DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCI' +
        'LA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_ZAC else null end PRIHOD,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_KON else null end ODHOD,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_D,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_F'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     left outer join DRZAVA on REZERV_DOLOCILA.D' +
        'RZAVA_ID = DRZAVA.DRZAVA_ID '
      '     ,REZERVACIJA,DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      (0 = :TG OR REZERV_DOLOCILA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR REZERV_DOLOCILA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (REZERV_DOLOCILA.PARTNER_ID >= :Od_K and REZ' +
        'ERV_DOLOCILA.PARTNER_ID <= :Do_K)) AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON'
      
        'group by DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLO' +
        'CILA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '         PARTNER.NAZIV, '
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_ZAC else null end,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_KON else null end,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      ') R,'
      '('
      
        'select PRIJAVA_OBROKI.DATUM, PRIJAVA_OBROKI.REZERVACIJA_ID, PRIJ' +
        'AVA_OBROKI.DOLOCILO_ID,'
      '       sum(PRIJAVA_OBROKI.PRIJAVA_ID) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_Z,0)) as KOLICINA_Z_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_K,0)) as KOLICINA_K_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_V,0)) as KOLICINA_V_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_Z,0)) as KOLICINA_Z_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_K,0)) as KOLICINA_K_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_V,0)) as KOLICINA_V_F'
      'from PRIJAVA_OBROKI,REZERVACIJA,REZERV_DOLOCILA'
      
        'where PRIJAVA_OBROKI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJ' +
        'A_ID AND'
      
        '      PRIJAVA_OBROKI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID A' +
        'ND'
      
        '      PRIJAVA_OBROKI.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        ' AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.DATUM <= :DatR_Do AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) <> 0'
      
        'group by PRIJAVA_OBROKI.DATUM,PRIJAVA_OBROKI.REZERVACIJA_ID, PRI' +
        'JAVA_OBROKI.DOLOCILO_ID'
      ') RO'
      'where R.REZERVACIJA_ID = RO.REZERVACIJA_ID(+)'
      '  and R.DOLOCILO_ID = RO.DOLOCILO_ID(+)'
      '  and R.DATUM = RO.DATUM(+)'
      'group by R.DATUM,R.SKUPINA,R.PRIHOD, R.ODHOD,'
      '         R.DRZAVA_ID,R.OZNAKA,R.NAZIV'
      ')'
      'group by DATUM,SKUPINA,PRIHOD,ODHOD,DRZAVA_ID,OZNAKA,NAZIV'
      'order by DATUM,SKUPINA,PRIHOD,DRZAVA_ID'
      '')
    Left = 574
    Top = 236
    ParamData = <
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'TG'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'TP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'Od_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'Do_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlNapovedKuhDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
    end
    object sqlNapovedKuhSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      DisplayWidth = 50
      FieldName = 'SKUPINA'
      Size = 80
    end
    object sqlNapovedKuhPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
    end
    object sqlNapovedKuhODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
    end
    object sqlNapovedKuhDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlNapovedKuhOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlNapovedKuhNAZIV: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlNapovedKuhOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. gostov'
      FieldName = 'OSEB'
    end
    object sqlNapovedKuhKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki'
      FieldName = 'KOLICINA_Z'
    end
    object sqlNapovedKuhKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila'
      FieldName = 'KOLICINA_K'
    end
    object sqlNapovedKuhKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje'
      FieldName = 'KOLICINA_V'
    end
    object sqlNapovedKuhKOLICINA_Z_D: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki dieta'
      FieldName = 'KOLICINA_Z_D'
    end
    object sqlNapovedKuhKOLICINA_K_D: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila dieta'
      FieldName = 'KOLICINA_K_D'
    end
    object sqlNapovedKuhKOLICINA_V_D: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje dieta'
      FieldName = 'KOLICINA_V_D'
    end
    object sqlNapovedKuhKOLICINA_Z_F: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki FF'
      FieldName = 'KOLICINA_Z_F'
    end
    object sqlNapovedKuhKOLICINA_K_F: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila FF'
      FieldName = 'KOLICINA_K_F'
    end
    object sqlNapovedKuhKOLICINA_V_F: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje FF'
      FieldName = 'KOLICINA_V_F'
    end
    object sqlNapovedKuhKOLICINA_Z_O: TFloatField
      FieldName = 'KOLICINA_Z_O'
      Visible = False
    end
    object sqlNapovedKuhKOLICINA_K_O: TFloatField
      FieldName = 'KOLICINA_K_O'
      Visible = False
    end
    object sqlNapovedKuhKOLICINA_V_O: TFloatField
      FieldName = 'KOLICINA_V_O'
      Visible = False
    end
  end
  object dsNapovedKuh: TDataSource
    DataSet = sqlNapovedKuh
    Left = 572
    Top = 284
  end
  object sqlNapovedKuh_dan: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.DATUM,R.DRZAVA_ID,R.OZNAKA,R.NAZIV,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.OSEB, decode(sig' +
        'n(RO.OSEB-R.KORISTI_OSEB),1,RO.OSEB-R.KORISTI_OSEB,0))) as Oseb,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z, deco' +
        'de(sign(RO.KOLICINA_Z-R.KORISTI_OSEB),1,RO.KOLICINA_Z-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_Z,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K, deco' +
        'de(sign(RO.KOLICINA_K-R.KORISTI_OSEB),1,RO.KOLICINA_K-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_K,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V, deco' +
        'de(sign(RO.KOLICINA_V-R.KORISTI_OSEB),1,RO.KOLICINA_V-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_V,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_D, de' +
        'code(sign(RO.KOLICINA_Z_D-R.KORISTI_OSEB),1,RO.KOLICINA_Z_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_D, de' +
        'code(sign(RO.KOLICINA_K_D-R.KORISTI_OSEB),1,RO.KOLICINA_K_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_D, de' +
        'code(sign(RO.KOLICINA_V_D-R.KORISTI_OSEB),1,RO.KOLICINA_V_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_F, de' +
        'code(sign(RO.KOLICINA_Z_F-R.KORISTI_OSEB),1,RO.KOLICINA_Z_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_F, de' +
        'code(sign(RO.KOLICINA_K_F-R.KORISTI_OSEB),1,RO.KOLICINA_K_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_F, de' +
        'code(sign(RO.KOLICINA_V_F-R.KORISTI_OSEB),1,RO.KOLICINA_V_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_F'
      'from'
      '('
      
        'select DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCI' +
        'LA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_D,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_F'
      'from REZERV_DOLOCILA,REZERVACIJA,TIP_PROSTOR,DRZAVA,DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do AND'
      '      (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON'
      
        'group by DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLO' +
        'CILA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      ') R,'
      '('
      
        'select PRIJAVA_OBROKI.DATUM, PRIJAVA_OBROKI.REZERVACIJA_ID, PRIJ' +
        'AVA_OBROKI.DOLOCILO_ID,'
      '       sum(PRIJAVA_OBROKI.PRIJAVA_ID) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_Z,0)) as KOLICINA_Z_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_K,0)) as KOLICINA_K_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_V,0)) as KOLICINA_V_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_Z,0)) as KOLICINA_Z_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_K,0)) as KOLICINA_K_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_V,0)) as KOLICINA_V_F'
      'from PRIJAVA_OBROKI,REZERVACIJA,REZERV_DOLOCILA'
      
        'where PRIJAVA_OBROKI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJ' +
        'A_ID AND'
      
        '      PRIJAVA_OBROKI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID A' +
        'ND'
      
        '      PRIJAVA_OBROKI.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        ' AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.datum >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.datum <= :DatR_Do AND'
      #9'  nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) <> 0'
      
        'group by PRIJAVA_OBROKI.DATUM,PRIJAVA_OBROKI.REZERVACIJA_ID, PRI' +
        'JAVA_OBROKI.DOLOCILO_ID'
      ') RO'
      'where R.REZERVACIJA_ID = RO.REZERVACIJA_ID(+)'
      '  and R.DOLOCILO_ID = RO.DOLOCILO_ID(+)'
      '  and R.DATUM = RO.DATUM(+)'
      'group by R.DATUM,R.DRZAVA_ID,R.OZNAKA,R.NAZIV'
      'order by R.DATUM,R.DRZAVA_ID'
      '')
    Left = 570
    Top = 332
    ParamData = <
      item
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end>
    object sqlNapovedKuh_danDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlNapovedKuh_danDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlNapovedKuh_danOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlNapovedKuh_danNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlNapovedKuh_danOSEB: TFloatField
      FieldName = 'OSEB'
    end
    object sqlNapovedKuh_danKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_Z'
    end
    object sqlNapovedKuh_danKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_K'
    end
    object sqlNapovedKuh_danKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_V'
    end
    object sqlNapovedKuh_danKOLICINA_Z_D: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_Z_D'
    end
    object sqlNapovedKuh_danKOLICINA_K_D: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_K_D'
    end
    object sqlNapovedKuh_danKOLICINA_V_D: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_V_D'
    end
    object sqlNapovedKuh_danKOLICINA_Z_F: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_Z_F'
    end
    object sqlNapovedKuh_danKOLICINA_K_F: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_K_F'
    end
    object sqlNapovedKuh_danKOLICINA_V_F: TFloatField
      Alignment = taLeftJustify
      FieldName = 'KOLICINA_V_F'
    end
  end
  object SQL_PosMSSQL_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT sum('
      'CASE OBLIKA_STORITVE WHEN'
      
        '                  1  THEN ROUND(CAST(DAT_KON AS DECIMAL),0,1) - ' +
        'ROUND(CAST(DAT_ZAC AS DECIMAL),0,1)'
      '                     ELSE KOLICINA END'
      
        '           * CASE VALUTA_ID WHEN :VValuta THEN CENA_SIT ELSE CEN' +
        'A_VLT END) as Vrednost,'
      '       VALUTA_ID'
      'FROM PREMESTITEV'
      'WHERE PRIJAVA_ID = :Prijava AND'
      '      NAC_OBR_STORITEV = 1  AND'
      '      IZPIS_DANE = 0 AND'
      '      RACUN_ZAP_PLACILO is Null AND'
      '      VRSTA_STORITVE >= 4'
      'GROUP BY VALUTA_ID')
    Left = 224
    Top = 372
    ParamData = <
      item
        Name = 'VValuta'
      end
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
  end
  object sqlNapMSSQLKuh: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV,'
      '       sum(OSEB) as Oseb,'
      '       sum(KOLICINA_Z) as KOLICINA_Z,'
      '       sum(KOLICINA_K) as KOLICINA_K,'
      '       sum(KOLICINA_V) as KOLICINA_V,'
      
        '       0.0 as Kolicina_Z_D, 0.0 as Kolicina_K_D, 0.0 as Kolicina' +
        '_V_D,'
      
        '       0.0 as Kolicina_Z_F, 0.0 as Kolicina_K_F, 0.0 as Kolicina' +
        '_V_F,'
      
        '       0.0 as Kolicina_Z_O, 0.0 as Kolicina_K_O, 0.0 as Kolicina' +
        '_V_O'
      'from ('
      'select PRIJAVA_OBROKI.DATUM,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then CAST(ROUND(CAST(PRIJ' +
        'AVA.DAT_PRI AS FLOAT),0,1) AS DATETIME) else null end PRIHOD,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH else' +
        ' null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '       count(1) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V'
      
        'from PRIJAVA_OBROKI,PRIJAVA left outer join PARTNER on PRIJAVA.S' +
        'KUPINA_ID = PARTNER.PARTNER_ID'
      '     ,GOST,DRZAVA'
      'where PRIJAVA_OBROKI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PRIJAVA_OBROKI.OBRAT_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.datum >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.datum <= :DatR_Do AND'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by PRIJAVA_OBROKI.DATUM,PARTNER.NAZIV,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then CAST(ROUND(CAST(PR' +
        'IJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME) else null end,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH el' +
        'se null end,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      'UNION ALL'
      'select DATUM.DATUM,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_ZAC else null end PRIHOD,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_KON else null end ODHOD,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB' +
        '-REZERV_DOLOCILA.KORISTI_OSEB END ) as Oseb,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) -CAST(REZERV_DOLOCILA.D' +
        'ATUM_ZAC AS DECIMAL)  WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39'  THEN' +
        ' SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 ' +
        ' THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'N'#39'  THEN '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_Z,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39'V'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_K,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'N'#39'  THEN' +
        ' '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON  AS DECIMAL) WHEN 0  THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'V'#39'  THEN SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1)  ELSE '#39'0'#39' END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_V'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID,'
      '     REZERVACIJA, DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do  AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      (0 = :TG OR REZERV_DOLOCILA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR REZERV_DOLOCILA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (REZERV_DOLOCILA.PARTNER_ID >= :Od_K and REZ' +
        'ERV_DOLOCILA.PARTNER_ID <= :Do_K)) AND'
      '   ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '   DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLO' +
        'CILA.DATUM_KON'
      'group by DATUM.DATUM,PARTNER.NAZIV,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_ZAC else null end,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_KON else null end,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      ') MojaTabela'
      'group by DATUM, SKUPINA, PRIHOD, ODHOD, DRZAVA_ID, OZNAKA, NAZIV'
      'order by DATUM, SKUPINA, PRIHOD, DRZAVA_ID'
      ''
      '')
    Left = 668
    Top = 236
    ParamData = <
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'TG'
        ParamType = ptInput
      end
      item
        Name = 'TP'
        ParamType = ptInput
      end
      item
        Name = 'Od_K'
        ParamType = ptInput
      end
      item
        Name = 'Do_K'
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlNapMSSQLKuh_dan: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM.DATUM,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB' +
        '-REZERV_DOLOCILA.KORISTI_OSEB END ) as Oseb,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) -CAST(REZERV_DOLOCILA.D' +
        'ATUM_ZAC AS DECIMAL)  WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39'  THEN' +
        ' SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 ' +
        ' THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'N'#39'  THEN '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_Z,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39'V'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_K,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'N'#39'  THEN' +
        ' '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON  AS DECIMAL) WHEN 0  THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'V'#39'  THEN SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1)  ELSE '#39'0'#39' END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_V,'
      
        '       0.0 as Kolicina_Z_D, 0.0 as Kolicina_K_D, 0.0 as Kolicina' +
        '_V_D,'
      
        '       0.0 as Kolicina_Z_F, 0.0 as Kolicina_K_F, 0.0 as Kolicina' +
        '_V_F'
      
        'from REZERV_DOLOCILA LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID,'
      '     REZERVACIJA, TIP_PROSTOR, DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do  AND'
      '      (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON'
      
        'group by DATUM.DATUM,REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZ' +
        'AVA.NAZIV'
      'order by DATUM.DATUM,REZERV_DOLOCILA.DRZAVA_ID'
      '')
    Left = 672
    Top = 332
    ParamData = <
      item
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end>
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM'
    end
    object FloatField1: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object StringField1: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object StringField2: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object FloatField2: TFloatField
      FieldName = 'OSEB'
    end
    object FloatField3: TFloatField
      FieldName = 'KOLICINA_Z'
    end
    object FloatField4: TFloatField
      FieldName = 'KOLICINA_K'
    end
    object FloatField5: TFloatField
      FieldName = 'KOLICINA_V'
    end
  end
  object sqlPremVnaprej: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select /*+ INDEX(PREMESTITEV IN01_PREMESTITEV)*/'
      
        '       PREMESTITEV.PROSTOR_ID,PREMESTITEV.DAT_ZAC,PREMESTITEV.DA' +
        'T_KON,'
      '       PREMESTITEV.PRIJAVA_ID'
      'from PREMESTITEV'
      'where PREMESTITEV.DAT_ZAC > :Datum'
      '  and PREMESTITEV.STATUS = '#39'B'#39
      '  and PREMESTITEV.PRIJAVLJEN = '#39'D'#39
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      'order by PREMESTITEV.PROSTOR_ID,PREMESTITEV.PRIJAVA_ID'
      '')
    Left = 368
    Top = 260
    ParamData = <
      item
        Name = 'Datum'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end>
    object sqlPremVnaprejPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlPremVnaprejDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPremVnaprejDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPremVnaprejPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
  end
  object sqlBlokSobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC,BLOKIR' +
        'ANE_SOBE.DATUM_KON,'
      '       BLOKIRANE_SOBE.NAZIV_OSEBA'
      'from BLOKIRANE_SOBE'
      'where BLOKIRANE_SOBE.OBRAT_ID = :Obrat'
      
        '  and ((BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= ' +
        ':Datum) OR'
      
        '       (BLOKIRANE_SOBE.OBLIKA=1 AND BLOKIRANE_SOBE.DATUM_KON > :' +
        'Datum))'
      'order by BLOKIRANE_SOBE.PROSTOR_ID,BLOKIRANE_SOBE.DATUM_ZAC')
    Left = 416
    Top = 220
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
      end>
    object sqlBlokSobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlBlokSobeDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlBlokSobeDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlBlokSobeNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
  end
  object SqlP_obr_MSSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA_OBROKI.OBRAT_ID, PRIJAVA_OBROKI.DATUM, PRIJAVA_OB' +
        'ROKI.PRIJAVA_ID, PRIJAVA_OBROKI.PROSTOR_ID,'
      
        '       PRIJAVA_OBROKI.KOLICINA_Z, PRIJAVA_OBROKI.KOLICINA_K, PRI' +
        'JAVA_OBROKI.KOLICINA_V,'
      
        '       PRIJAVA_OBROKI.STORITEV_ID_Z, PRIJAVA_OBROKI.STORITEV_ID_' +
        'K, PRIJAVA_OBROKI.STORITEV_ID_V,'
      
        '       PRIJAVA_OBROKI.DIETA, PRIJAVA_OBROKI.FLAMBE, PRIJAVA_OBRO' +
        'KI.DIETA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID,'
      '       SZ.NAZIV Naziv_Z,SK.NAZIV Naziv_K,SV.NAZIV Naziv_V'
      'from  PROSTOR, TIP_PROSTOR,'
      
        '      PRIJAVA_OBROKI left outer join STORITEV SZ on PRIJAVA_OBRO' +
        'KI.STORITEV_ID_Z = SZ.STORITEV_ID'
      
        #9#9'    left outer join STORITEV SK on PRIJAVA_OBROKI.STORITEV_ID_' +
        'K = SK.STORITEV_ID'
      
        #9#9'    left outer join STORITEV SV on PRIJAVA_OBROKI.STORITEV_ID_' +
        'V = SV.STORITEV_ID'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      isnull(SZ.VRSTA_STORITVE,2) = 2 and'
      '      isnull(SK.VRSTA_STORITVE,2) = 2 and'
      '      isnull(SV.VRSTA_STORITVE,2) = 2 and'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat and'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat and'
      '      PRIJAVA_OBROKI.DATUM = :Datum'
      'order by PRIJAVA_OBROKI.PROSTOR_ID'
      ''
      '')
    Left = 156
    Top = 152
    ParamData = <
      item
        Name = 'Kat'
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36526d
      end>
  end
  object sqlDiete: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT PRIJAVA_OBROKI.DIETA_ID, DIETA.NAZIV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_Z) as Kolicina_Z,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_K) as Kolicina_K,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_V) as Kolicina_V,'
      
        '       SUM(decode(PRIJAVA_OBROKI.KOLICINA_Z+PRIJAVA_OBROKI.KOLIC' +
        'INA_K+PRIJAVA_OBROKI.KOLICINA_V,0,0.0,1.0)) as Kolicina'
      'FROM PRIJAVA_OBROKI, DIETA'
      'WHERE PRIJAVA_OBROKI.DIETA_ID = DIETA.DIETA_ID AND'
      '      PRIJAVA_OBROKI.DIETA <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM = :Datum'
      'GROUP BY PRIJAVA_OBROKI.DIETA_ID,DIETA.NAZIV')
    Left = 572
    Top = 380
    ParamData = <
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'Datum'
        DataType = ftDate
      end>
    object sqlDieteDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
    end
    object sqlDieteNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlDieteKOLICINA_Z: TFloatField
      FieldName = 'KOLICINA_Z'
    end
    object sqlDieteKOLICINA_K: TFloatField
      FieldName = 'KOLICINA_K'
    end
    object sqlDieteKOLICINA_V: TFloatField
      FieldName = 'KOLICINA_V'
    end
    object sqlDieteKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
  end
  object sql_Obr_vse_sobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from ('
      'select OBRAT_ID,SysDate as DATUM,'
      '       0.0 as PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       '#39#39' as ImeGosta,'
      '       null as DatumPrih,'
      '       null as DatumOdh,'
      '       null as DAT_ROJSTVA,'
      '       '#39#39' as Drzava,'
      '       '#39#39' as STATUS,'
      '       '#39#39' as Pomembnost,'
      '       '#39#39' as Skupina,'
      '       0.0 as KOLICINA_Z, 0.0 as KOLICINA_K, 0.0 as KOLICINA_V,'
      
        '       0.0 as STORITEV_ID_Z, 0.0 as STORITEV_ID_K, 0.0 as STORIT' +
        'EV_ID_V,'
      '       '#39'0'#39' as DIETA, '#39'0'#39' as FLAMBE, 0.0 as DIETA_ID,'
      '       0.0 AS TIP_PROSTOR_ID,'
      '       '#39#39' as Naziv_Z,'#39#39' as Naziv_K,'#39#39' as Naziv_V'
      'from ('
      'select OBRAT_ID, PROSTOR_ID from PROSTOR'
      'where OBRAT_ID >= :OdObrat and'
      '      OBRAT_ID <= :DoObrat and'
      '      VRSTA_PROSTORA=0'
      'union all'
      'select OBRAT_ID, PROSTOR_ID from PRIJAVA_OBROKI'
      'where OBRAT_ID >= :OdObrat and'
      '      OBRAT_ID <= :DoObrat and'
      '      DATUM = :Datum'
      '      )'
      'group by OBRAT_ID,PROSTOR_ID'
      'having count(1)=1'
      'UNION'
      'select PRIJAVA_OBROKI.OBRAT_ID, PRIJAVA_OBROKI.DATUM,'
      '       PRIJAVA_OBROKI.PRIJAVA_ID,'
      '       PRIJAVA_OBROKI.PROSTOR_ID,'
      '       GOST.NAZIV as ImeGosta,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.DAT_ROJSTVA,'
      '       DRZAVA.OZNAKA as Drzava,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS,'
      '       '#39#39' as Pomembnost,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       PRIJAVA_OBROKI.KOLICINA_Z, PRIJAVA_OBROKI.KOLICINA_K, PRI' +
        'JAVA_OBROKI.KOLICINA_V,'
      
        '       PRIJAVA_OBROKI.STORITEV_ID_Z, PRIJAVA_OBROKI.STORITEV_ID_' +
        'K, PRIJAVA_OBROKI.STORITEV_ID_V,'
      
        '       PRIJAVA_OBROKI.DIETA, PRIJAVA_OBROKI.FLAMBE, PRIJAVA_OBRO' +
        'KI.DIETA_ID,'
      '       TIP_PROSTOR.TIP_PROSTOR_ID,'
      '       SZ.NAZIV Naziv_Z,SK.NAZIV Naziv_K,SV.NAZIV Naziv_V'
      'from PRIJAVA_OBROKI'
      
        '       left outer join STORITEV SZ on PRIJAVA_OBROKI.STORITEV_ID' +
        '_Z = SZ.STORITEV_ID and'
      '                                      SZ.VRSTA_STORITVE = 2'
      
        '       left outer join STORITEV SK on PRIJAVA_OBROKI.STORITEV_ID' +
        '_K = SK.STORITEV_ID and'
      '                                      SK.VRSTA_STORITVE = 2'
      
        '       left outer join STORITEV SV on PRIJAVA_OBROKI.STORITEV_ID' +
        '_V = SV.STORITEV_ID and'
      '                                      SV.VRSTA_STORITVE = 2'
      
        '       left outer join PRIJAVA on PRIJAVA_OBROKI.PRIJAVA_ID = PR' +
        'IJAVA.PRIJAVA_ID'
      
        '       left outer join PARTNER on PRIJAVA.SKUPINA_ID = PARTNER.P' +
        'ARTNER_ID'
      '       left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        '       left outer join DRZAVA on GOST.DRZAVA_ID = DRZAVA.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GO' +
        'STA.STATUS_GOSTA_ID'
      '    ,PROSTOR, TIP_PROSTOR'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat and'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat and'
      '      PRIJAVA_OBROKI.DATUM = :Datum and'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      ')'
      'order by PROSTOR_ID,PRIJAVA_ID')
    Left = 158
    Top = 198
    ParamData = <
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36526d
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlHoroskop: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SIMBOL from ('
      'select SIMBOL_ID, SIMBOL, DATUM_OD, DATUM_DO,'
      
        '       to_number(to_char(SysDate,'#39'yyyy'#39'))*10000 + to_number(to_c' +
        'har(DATUM_OD,'#39'mmdd'#39')) OD,'
      
        #9'   decode(to_number(to_char(DATUM_DO,'#39'mm'#39')),1,to_number(to_char' +
        '(SysDate,'#39'yyyy'#39'))+1,to_number(to_char(SysDate,'#39'yyyy'#39')))*10000 +'
      #9'   to_number(to_char(DATUM_DO,'#39'mmdd'#39')) DO'
      'from HOROSKOP '
      ')'
      'where OD <= decode(to_number(to_char(:Rojen,'#39'mm'#39')),1,  '
      
        '                   decode(sign(to_number(to_char(:Rojen,'#39'dd'#39'))-2' +
        '1),-1,to_number(to_char(SysDate,'#39'yyyy'#39'))+1, to_number(to_char(Sy' +
        'sDate,'#39'yyyy'#39'))),'
      '                   to_number(to_char(SysDate,'#39'yyyy'#39')))*10000 +'
      '            to_number(to_char(:Rojen,'#39'mmdd'#39'))'
      '  and DO >= decode(to_number(to_char(:Rojen,'#39'mm'#39')),1,  '
      
        '                   decode(sign(to_number(to_char(:Rojen,'#39'dd'#39'))-2' +
        '1),-1,to_number(to_char(SysDate,'#39'yyyy'#39'))+1, to_number(to_char(Sy' +
        'sDate,'#39'yyyy'#39'))),'
      '                   to_number(to_char(SysDate,'#39'yyyy'#39')))*10000 +'
      '            to_number(to_char(:Rojen,'#39'mmdd'#39'))'
      '')
    Left = 430
    Top = 370
    ParamData = <
      item
        Name = 'Rojen'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlHoroskopSIMBOL: TStringField
      FieldName = 'SIMBOL'
    end
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 684
    Top = 14
  end
  object sqlRezerv_pop: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select REZERVACIJA_ID,'
      
        '        P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)/100) ' +
        '+ (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      'from ('
      ' select REZERVACIJA_ID,'
      '        sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1,'
      '        sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2,'
      '        sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3,'
      '        sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4'
      ' from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       ) P'
      ' group by REZERVACIJA_ID'
      ') P'
      'where REZERVACIJA_ID = :Rez'
      '')
    Left = 554
    Top = 104
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlRezerv_popREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_popPOPUST: TFloatField
      FieldName = 'POPUST'
    end
  end
  object sqlRezerv_doloc_old: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,REZERVACIJA.POGODBA_ID,'
      '       REZERV_DOLOCILA.NAZIV_OSEBA, STR_MESTO.NAZIV as Obrat,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,DRZAV' +
        'A.OZNAKA,'
      '       REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as NAZIV_TG, '
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as NAZA' +
        'V_TP,'
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as NAZIV_P' +
        'K,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK + REZERV_DOLOCILA.KOLIKO_OTR' +
        'OK_1 + REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK as KOLIKO_OTROK_1, POPUST_PR' +
        'OC as POPUST_PROC_1,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK_1 as KOLIKO_OTROK_2, POPUST_' +
        'PROC_1 as POPUST_PROC_2,'
      
        '       REZERV_DOLOCILA.KOLIKO_OTROK_2 as KOLIKO_OTROK_3, POPUST_' +
        'PROC_2 as POPUST_PROC_3 ,'
      '       REZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERVACIJA.STATUS as STATUS_R, REZERV_DOLOCILA.STATUS,'
      
        '       REZERV_DOLOCILA.OPOMBA,REZERV_DOLOCILA.OPOMBA2,REZERVACIJ' +
        'A.OPOMBA as OPOMBA_R, REZERVACIJA.RELACIJA, REZERVACIJA.PREVOZ, ' +
        'REZERVACIJA.OSEBA_ID, REZERV_DOLOCILA.AKONTACIJA,'
      
        '       REZERV_DOLOCILA.ALI_ZASEDA_LEZ,REZERV_DOLOCILA.STATUS_GOS' +
        'TA, REZERVACIJA.NAR_PARTNER_ID, REZERV_DOLOCILA.GOST_ID, REZERV_' +
        'DOLOCILA.OBRAT_ID,'
      
        '       REZERV_DOLOCILA.PROMO_KODA, REZERVACIJA.NAS_ULICA, REZERV' +
        'ACIJA.POSTA_ID, REZERVACIJA.NAS_POSTA, REZERVACIJA.TEL, REZERVAC' +
        'IJA.TEL_GSM,'
      
        '       REZERV_DOLOCILA.OPOMBA_G, REZERV_DOLOCILA.OPOMBA_Z, REZER' +
        'V_DOLOCILA.OPOMBA_Z2'
      
        'from REZERV_DOLOCILA,REZERVACIJA,TIP_GOST,TIP_PROGRAM,TIP_PRODKA' +
        'NAL,DRZAVA,PARTNER,TIP_PROSTOR,STR_MESTO'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D AND'
      '      REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat'
      
        'order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEB' +
        'A')
    Left = 548
    Top = 16
    ParamData = <
      item
        Name = 'OdDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDatuma'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35797d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
end
