object DmZased: TDmZased
  OnCreate = DmZasedCreate
  Left = 432
  Top = 247
  Height = 642
  Width = 758
  object sqlRezerv_doloc: TFDQuery
    OnCalcFields = sqlRezerv_dolocCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCILA.DOLOCILO_I' +
        'D,REZERVACIJA.POGODBA_ID,'
      
        '       REZERV_DOLOCILA.NAZIV_OSEBA,REZERV_DOLOCILA.DATUM_ZAC,REZ' +
        'ERV_DOLOCILA.DATUM_KON,'
      '       REZERV_DOLOCILA.PARTNER_ID,REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '       REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PROGRAM_' +
        'ID,'
      
        '       PARTNER.NAZIV as ImeSkupine,TIP_PROSTOR.NAZIV as NazivTip' +
        'Prostor,'
      
        '       REZERV_DOLOCILA.KOLIKO_SOB,REZERV_DOLOCILA.KOLIKO_OSEB,RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB,'
      
        '       REZERV_DOLOCILA.TIP_OBROK_P,REZERV_DOLOCILA.TIP_OBROK_O,R' +
        'EZERV_DOLOCILA.STATUS,'
      '       REZERV_DOLOCILA.OPOMBA'
      'from REZERV_DOLOCILA,REZERVACIJA,PARTNER,TIP_PROSTOR'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND '
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID(' +
        '+) AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :OdDatuma AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatuma AND'
      '      REZERV_DOLOCILA.OBRAT_ID =:Obrat'
      
        'order by REZERV_DOLOCILA.TIP_PROSTORA,REZERV_DOLOCILA.NAZIV_OSEB' +
        'A')
    Params.Data = {
      01000300084F64446174756D61000B08000000446069A8CC42000108446F4461
      74756D61000B0800000072F36BA8CC420001054F627261740003040001000000
      0001}
    Left = 40
    Top = 8
    object sqlRezerv_dolocREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRezerv_dolocDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object sqlRezerv_dolocNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRezerv_dolocDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlRezerv_dolocDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlRezerv_dolocPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRezerv_dolocTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'
    end
    object sqlRezerv_dolocTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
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
    object sqlRezerv_dolocTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlRezerv_dolocTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Size = 1
    end
    object sqlRezerv_dolocSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlRezerv_dolocOPOMBA: TStringField
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlRezerv_dolocIMESKUPINE: TStringField
      FieldName = 'IMESKUPINE'
      Size = 40
    end
    object sqlRezerv_dolocNAZIVTIPPROSTOR: TStringField
      FieldName = 'NAZIVTIPPROSTOR'
      Size = 30
    end
    object sqlRezerv_dolocSif_OsnStoritev: TIntegerField
      FieldName = 'Sif_OsnStoritev'
      Calculated = True
    end
    object sqlRezerv_dolocOsnovnaStoritev: TStringField
      FieldName = 'OsnovnaStoritev'
      Size = 50
      Calculated = True
    end
    object sqlRezerv_dolocFizicnaSoba: TStringField
      FieldName = 'FizicnaSoba'
      Size = 15
      Calculated = True
    end
    object sqlRezerv_dolocZnesekAvansa: TFloatField
      FieldName = 'ZnesekAvansa'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRezerv_dolocPogodbaID: TIntegerField
      FieldName = 'PogodbaID'
      Calculated = True
    end
    object sqlRezerv_dolocValutaID: TIntegerField
      FieldName = 'ValutaID'
      Calculated = True
    end
    object sqlRezerv_dolocOznakaValute: TStringField
      FieldName = 'OznakaValute'
      Calculated = True
    end
    object sqlRezerv_dolocCena: TFloatField
      FieldName = 'Cena'
      Calculated = True
    end
    object sqlRezerv_dolocCenik_ai: TIntegerField
      FieldName = 'Cenik_ai'
      Calculated = True
    end
    object sqlRezerv_dolocAktivnih_sob: TIntegerField
      FieldName = 'Aktivnih_sob'
      Calculated = True
    end
    object sqlRezerv_dolocAktivnih_oseb: TIntegerField
      FieldName = 'Aktivnih_oseb'
      Calculated = True
    end
    object sqlRezerv_dolocTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
    end
    object sqlRezerv_dolocPromet: TFloatField
      FieldName = 'Promet'
      Calculated = True
    end
    object sqlRezerv_dolocPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
  end
  object dsRezerv_doloc: TDataSource
    DataSet = sqlRezerv_doloc
    Left = 40
    Top = 56
  end
  object sqlInverti: TFDQuery
    OnCalcFields = sqlInvertiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT  INVERTI.OBRAT_ID, INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,'
      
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
      '        0.0 as F_M, 0.0 as F_Z, 0.0 as Z'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.TIP_PROSTOR_ID=INVERTI.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA=0 AND'
      '      INVERTI.OBRAT_ID=:OBRAT AND'
      '      INVERTI.PROSTOR_ID=0 AND'
      '      INVERTI.DATUM>=:DAT_OD AND'
      '      INVERTI.DATUM<=:DAT_DO AND'
      '      INVERTI.TIP_PROSTOR_ID>=:TIP_OD AND'
      '      INVERTI.TIP_PROSTOR_ID<=:TIP_DO'
      '')
    Params.Data = {
      01000500054F4252415400030400000000000000064441545F4F44000B080000
      002C845D40CB420000064441545F444F000B080000002C845D40CB4200000654
      49505F4F4400030400000000000000065449505F444F00030400000000000000}
    ValidateWithMask = True
    Left = 160
    Top = 8
    object sqlInvertiTIP_PROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`ifra'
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
      FieldName = 'StZasedeno'
      Calculated = True
    end
    object sqlInvertiStPotrjeno: TStringField
      DisplayLabel = 'Potrjeno'
      DisplayWidth = 10
      FieldName = 'StPotrjeno'
      Calculated = True
    end
    object sqlInvertiStZas_rez: TStringField
      DisplayLabel = 'Zased. + potrj.'
      DisplayWidth = 10
      FieldName = 'StZas_rez'
      Calculated = True
    end
    object sqlInvertiStRezervirano: TStringField
      DisplayLabel = 'Rezervirano'
      DisplayWidth = 10
      FieldName = 'StRezervirano'
      Calculated = True
    end
    object sqlInvertiZAKUP: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      DisplayWidth = 10
      FieldName = 'ZAKUP'
      Calculated = True
    end
    object sqlInvertiStProsto: TStringField
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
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
  end
  object dsSqlInverti: TwwDataSource
    DataSet = sqlInverti
    Left = 160
    Top = 56
  end
  object sqlRezerv_stor: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE, OBLIKA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       KOLICINA, CENA, VALUTA_ID ,CENIK_AI'
      'from REZERV_STORITVE'
      'where REZERVACIJA_ID = :Rezervacija'
      '  and DOLOCILO_ID = :Dolocilo'
      '')
    Params.Data = {
      010002000B52657A6572766163696A610003040000000000000008446F6C6F63
      696C6F00030400000000000000}
    Left = 40
    Top = 112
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
  end
  object sqlRezerv_sobe: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PROSTOR_ID'
      'from REZERV_PROSTORI'
      'where REZERVACIJA_ID = :Rezervacija AND'
      '      DOLOCILO_ID = :Dolocilo')
    Params.Data = {
      010002000B52657A6572766163696A610003040000000000000008446F6C6F63
      696C6F00030400000000000000}
    Left = 162
    Top = 120
    object sqlRezerv_sobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
  end
  object SqlAvansRezerv: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sum(RACUNI_PLACILA.ZNESEK) as ZNESEK,'
      '       REZERV_DOLOCILA.DOLOCILO_ID as DOLOCILO'
      'from RACUNI_PLACILA,REZERV_DOLOCILA'
      'where RACUNI_PLACILA.REZERVACIJA_ID = :Rezervacija and'
      '      REZERV_DOLOCILA.REZERVACIJA_ID = :Rezervacija and'
      '      REZERV_DOLOCILA.DOLOCILO_ID ='
      #9'  (select MIN(REZERV_DOLOCILA.DOLOCILO_ID) from REZERV_DOLOCILA'
      #9'   where REZERV_DOLOCILA.REZERVACIJA_ID = :Rezervacija)'
      'group by REZERV_DOLOCILA.DOLOCILO_ID'
      '')
    Params.Data = {
      010003000B52657A6572766163696A61000304000000000000000B52657A6572
      766163696A61000304000000000000000B52657A6572766163696A6100030400
      000000000000}
    Left = 162
    Top = 168
    object SqlAvansRezervZNESEK: TFloatField
      FieldName = 'ZNESEK'

    end
    object SqlAvansRezervDOLOCILO: TFloatField
      FieldName = 'DOLOCILO'

    end
  end
  object sqlStat_tg: TFDQuery
    OnCalcFields = sqlStat_tgCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT STR_MESTO.NAZIV as StrMesto,SINT_GOSTI.TIP_GOST_ID as TIP' +
        '_GOST_ID,TIP_GOST.NAZIV as TipGosta,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Prijave,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_PRIJAV,' +
        '0)) as Prijave_D,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Nocitve,'
      
        '       SUM(decode(SINT_GOSTI.DRZAVA_ID,1,SINT_GOSTI.STEV_NOCITEV' +
        ',0)) as Nocitve_D'
      'FROM SINT_GOSTI, TIP_GOST, STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID>=:OdObrat AND'
      '      SINT_GOSTI.OBRAT_ID<=:DoObrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      '      SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID'
      'GROUP BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV'
      'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID')
    Params.Data = {
      01000400074F644F627261740003040001000000000107446F4F627261740003
      0400FFC99A3B0001074F64446174756D000B08000000DA3815ACCC4200010744
      6F446174756D000B0800000038905BB0CC420001}
    ValidateWithMask = True
    Left = 266
    Top = 12
    object sqlStat_tgSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 26
      FieldName = 'STRMESTO'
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
      DisplayLabel = 'No. - dom.'
      DisplayWidth = 9
      FieldName = 'NOCITVE_D'
    end
    object sqlStat_tgPovpDni_D: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
      FieldName = 'PovpDni_D'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgPrijave_T: TFloatField
      DisplayLabel = 'Prj. - tuji'
      DisplayWidth = 9
      FieldName = 'Prijave_T'
      Calculated = True
    end
    object sqlStat_tgNocitve_T: TFloatField
      DisplayLabel = 'No. - tuji'
      DisplayWidth = 9
      FieldName = 'Nocitve_T'
      Calculated = True
    end
    object sqlStat_tgPovpDni_T: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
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
      DisplayLabel = 'Noitve'
      DisplayWidth = 9
      FieldName = 'NOCITVE'
    end
    object sqlStat_tgPovpDni: TFloatField
      DisplayLabel = 'Povp. dni'
      DisplayWidth = 9
      FieldName = 'PovpDni'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgProcent: TFloatField
      DisplayWidth = 7
      FieldName = 'Procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStat_tgTIP_GOST_ID: TFloatField
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
  end
  object dsStat_tg: TwwDataSource
    DataSet = sqlStat_tg
    Left = 342
    Top = 12
  end
  object SaveExcel: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'Excel csv|*.csv'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist]
    Left = 35
    Top = 78
  end
  object dsStatTG_TP: TwwDataSource
    DataSet = sqlStatTG_TP
    Left = 260
    Top = 118
  end
  object sqlStatTG_TP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT STR_MESTO.NAZIV as StrMesto,'
      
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
      '         SINT_GOSTI.TIP_GOST_ID,TIP_GOST.NAZIV,'
      #9' SINT_GOSTI.PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         SINT_GOSTI.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      #9' SINT_GOSTI.DRZAVA_ID,DRZAVA.OZNAKA'
      
        'ORDER BY STR_MESTO.NAZIV,SINT_GOSTI.TIP_GOST_ID,SINT_GOSTI.PROGR' +
        'AM_ID,SINT_GOSTI.TIP_PK_ID,SINT_GOSTI.DRZAVA_ID'
      '')
    Params.Data = {
      01000400074F644F627261740003040001000000000107446F4F627261740003
      0400FFC99A3B0001074F64446174756D000B08000000DA3815ACCC4200010744
      6F446174756D000B08000000FA195FBBCC420001}
    ValidateWithMask = True
    Left = 260
    Top = 74
    object sqlStatTG_TPSTRMESTO: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 20
      FieldName = 'STRMESTO'
      Size = 30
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
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlStatTG_TPPRIJAVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prijave'
      DisplayWidth = 8
      FieldName = 'PRIJAVE'
    end
    object sqlStatTG_TPNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Noitve'
      DisplayWidth = 8
      FieldName = 'NOCITVE'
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
  object sqlPrometTG_TP: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STR_MESTO.NAZIV as StrMesto,'
      '       KATEGORIJA.NAZIV as Kategorija,'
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
        'GRAM.NAZIV,TIP_PRODKANAL.NAZIV,DRZAVA.OZNAKA'
      
        'order by STR_MESTO.NAZIV,KATEGORIJA.NAZIV,TIP_GOST.NAZIV,TIP_PRO' +
        'GRAM.NAZIV,TIP_PRODKANAL.NAZIV,DRZAVA.OZNAKA'
      '')
    Params.Data = {
      01000600064465665F544700030400000000000000064465665F545000030400
      000000000000074F644F627261740003040001000000000107446F4F62726174
      00030400FFC99A3B0001074F64446174756D000B08000000DA3815ACCC420001
      07446F446174756D000B08000000FA195FBBCC420001}
    ValidateWithMask = True
    Left = 342
    Top = 82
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
      DisplayLabel = 'Dr~ava'
      DisplayWidth = 8
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlPrometTG_TPRACUNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '`t. ra.'
      DisplayWidth = 8
      FieldName = 'RACUNI'
    end
    object sqlPrometTG_TPNOCITVE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Noitve'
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
      DisplayLabel = 'Zn. raunov'
      DisplayWidth = 12
      FieldName = 'ZnesekRac'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPProcPop: TFloatField
      DisplayLabel = '% popusta'
      DisplayWidth = 9
      FieldName = 'ProcPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometTG_TPPovpProm: TFloatField
      DisplayLabel = 'Povp. promet'
      DisplayWidth = 12
      FieldName = 'PovpProm'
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
    Left = 342
    Top = 126
  end
end
