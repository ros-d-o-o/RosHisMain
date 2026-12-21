inherited dmDolocila: TdmDolocila
  Left = 544
  Top = 296
  Height = 220
  Width = 305
  inherited tblDolocila: TFDTable
    AutoCalcFields = False
    BeforeEdit = tblDolocilaBeforeEdit
    BeforePost = tblDolocilaBeforePost
    AfterPost = tblDolocilaAfterPost
    BeforeCancel = tblDolocilaBeforeCancel
    BeforeDelete = tblDolocilaBeforeDelete
    OnCalcFields = tblDolocilaCalcFields
    OnFilterRecord = tblDolocilaFilterRecord
    Top = 14
    inherited tblDolocilaPARTNER_ID: TFloatField
      OnChange = tblDolocilaPARTNER_IDChange
    end
    inherited tblDolocilaVRSTA_PROSTORA: TFloatField
      OnChange = tblDolocilaVRSTA_PROSTORAChange
    end
    inherited tblDolocilaTIP_PROSTORA: TFloatField
      OnChange = tblDolocilaVRSTA_PROSTORAChange
    end
    inherited tblDolocilaPOPUST_ID: TFloatField [14]
      Alignment = taLeftJustify
      OnChange = tblDolocilaPOPUST_IDChange
    end
    inherited tblDolocilaPOPUST_PROC: TFloatField [15]
      DisplayFormat = ''
      EditFormat = ''
    end
    inherited tblDolocilaPOPUST_ZNES: TFloatField [16]
      EditFormat = '########0.00'
    end
    inherited tblDolocilaPOP_VALUTA_ID: TFloatField [17]
    end
    inherited tblDolocilaAKONTACIJA: TFloatField [18]
    end
    inherited tblDolocilaAKONT_VALUTA_ID: TFloatField [19]
    end
    inherited tblDolocilaDATUM_AKONT: TDateTimeField [20]
    end
    inherited tblDolocilaTIP_PLACILO_ID: TFloatField [21]
    end
    inherited tblDolocilaKOLIKO_SOB: TFloatField [22]
      Alignment = taLeftJustify
      OnChange = tblDolocilaKOLIKO_SOBChange
    end
    inherited tblDolocilaOSEBA_ID: TFloatField [23]
    end
    inherited tblDolocilaOPOMBA: TStringField [24]
    end
    inherited tblDolocilaNAZIV_OSEBA: TStringField [25]
    end
    inherited tblDolocilaKOLIKO_OSEB: TFloatField [26]
      Alignment = taLeftJustify
    end
    inherited tblDolocilaKORISTI_OSEB: TFloatField [27]
      Alignment = taLeftJustify
    end
    object tblDolocilaSteviloOseb: TStringField [28]
      FieldName = 'SteviloOseb'
      Calculated = True
    end
    inherited tblDolocilaSTATUS: TStringField [29]
    end
    inherited tblDolocilaSPOL: TStringField [30]
    end
    inherited tblDolocilaTIP_PROGRAM_ID: TFloatField [31]
    end
    object tblDolocilaZadnjasprememba: TStringField [32]
      FieldName = 'Zadnja sprememba'
      Size = 30
      Calculated = True
    end
    object tblDolocilaFizicnaSoba: TIntegerField [33]
      FieldName = 'FizicnaSoba'
      Calculated = True
    end
    inherited tblDolocilaDRZAVA_ID: TFloatField [34]
    end
    object tblDolocilaNazivtipagosta: TStringField [35]
      DisplayWidth = 30
      FieldName = 'Naziv tipa gosta'
      Size = 30
      Calculated = True
    end
    object tblDolocilaNazivtipaprograma: TStringField [36]
      FieldName = 'Naziv tipa programa'
      Size = 30
      Calculated = True
    end
    inherited tblDolocilaOBROKI: TStringField [37]
    end
    inherited tblDolocilaDATUM_UPDATE: TDateTimeField [38]
    end
    inherited tblDolocilaOPOMBA_Z: TStringField [39]
    end
    inherited tblDolocilaURA_PRIHODA: TDateTimeField [40]
    end
    inherited tblDolocilaDIETA: TStringField [41]
    end
    inherited tblDolocilaFLAMBE: TStringField [42]
    end
    object tblDolocilaObrat: TStringField [43]
      FieldName = 'Obrat'
      Calculated = True
    end
    object tblDolocilaNazivtipaprostora: TStringField [44]
      FieldName = 'Naziv tipa prostora'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTORA'
      LookupCache = True
      Lookup = True
    end
    object tblDolocilatpN: TStringField [45]
      FieldName = 'tpN'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA;TIP_PROSTORA'
      Lookup = True
    end
    inherited tblDolocilaKOLIKO_OTROK: TFloatField [46]
    end
    object tblDolocilaNazivprodajnegakanala: TStringField [51]
      FieldName = 'Naziv prodajnega kanala'
      Size = 30
      Calculated = True
    end
    inherited tblDolocilaKOLIKO_OTROK_1: TFloatField
      Alignment = taLeftJustify
      DisplayFormat = '0'
    end
    inherited tblDolocilaPOPUST_ID_1: TFloatField
      Alignment = taLeftJustify
    end
    inherited tblDolocilaKOLIKO_OTROK_2: TFloatField
      Alignment = taLeftJustify
    end
    inherited tblDolocilaPOPUST_ID_2: TFloatField
      Alignment = taLeftJustify
    end
  end
  object dsDolocila: TDataSource
    DataSet = tblDolocila
    Left = 124
    Top = 14
  end
  object SQLMaxRez_id: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT MAX(DOLOCILO_ID) AS MAXID FROM REZERV_DOLOCILA WHERE REZE' +
        'RVACIJA_ID=:REZERVACIJA'
      '')
    Params.Data = {010001000B52455A4552564143494A4100030400000000000001}
    Left = 206
    Top = 40
  end
  object sqlLomljenCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      '  MIN(NVL(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO,'
      
        '  decode(:Vrsta,3,PRVA.CENA/nvl(CENIK_SEST.KOLICINA,1),PRVA.CENA' +
        ') CENA'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI,To_date(:Dat_od) as dat_velj_od,CENIK_VR.C' +
        'ENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID = :Obrat'
      '                           and POGODBA_ID=:Pog'
      '                           and VRSTA_STORITVE = :Vrsta'
      '                           and STORITEV_ID = :Stor)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA,'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA,CENIK_SEST'
      'WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '  and PRVA.CENIK_AI = CENIK_SEST.CENIK_AI(+) '
      '  and nvl(CENIK_SEST.VRSTA_STORITVE,1) = 1 '
      
        'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI,CENIK_SEST.K' +
        'OLICINA'
      'ORDER BY PRVA.DAT_VELJ_OD'
      '')
    Params.Data = {
      01001B00064461745F646F000B080000002C845D40CB42000005567273746100
      030400000000000000064461745F6F64000B080000002C845D40CB4200000356
      616C0003040000000000000003506F6700030400000000000000054F62726174
      00030400000000000000055672737461000304000000000000000453746F7200
      030400000000000000064461745F6F64000B080000002C845D40CB420000054F
      627261740003040000000000000003506F670003040000000000000005567273
      7461000304000000000000000453746F72000304000000000000000356616C00
      03040000000000000003506F6700030400000000000000054F62726174000304
      00000000000000055672737461000304000000000000000453746F7200030400
      000000000000064461745F6F64000B080000002C845D40CB420000064461745F
      646F000B080000002C845D40CB4200000356616C000304000000000000000350
      6F6700030400000000000000054F627261740003040000000000000005567273
      7461000304000000000000000453746F7200030400000000000000064461745F
      6F64000B080000002C845D40CB420000064461745F646F000B080000002C845D
      40CB420000}
    Left = 142
    Top = 70
    object sqlLomljenCenikCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlLomljenCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlLomljenCenikDAT_VELJ_OD: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object sqlLomljenCenikDAT_VELJ_DO: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
  end
  object sqlLomi_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      
        '  MIN(ISNULL(DRUGA.DAT_VELJ_OD,CONVERT(DATETIME,:Dat_do,104))) a' +
        's DAT_VELJ_DO,'
      
        '  CASE :Vrsta WHEN 3  THEN PRVA.CENA/ISNULL(CENIK_SEST.KOLICINA,' +
        '1)  ELSE PRVA.CENA END  CENA'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI, CONVERT(DATETIME,:Dat_od,104) as dat_velj' +
        '_od,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD = (select MAX(DAT_VELJ_OD) from CENIK'
      '                           where DAT_VELJ_OD <= :Dat_od'
      '                           and OBRAT_ID = :Obrat'
      '                           and POGODBA_ID=:Pog)'
      'union'
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA left outer join'
      '('
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD,CENIK_VR.CENA'
      'from CENIK,CENIK_VR'
      'where CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '  and CENIK_VR.VALUTA_ID = :Val'
      '  and CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD'
      ' LEFT OUTER JOIN CENIK_SEST ON PRVA.CENIK_AI=CENIK_SEST.CENIK_AI'
      'WHERE ISNULL(CENIK_SEST.VRSTA_STORITVE,1) = 1'
      
        'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENA, PRVA.CENIK_AI,CENIK_SEST.K' +
        'OLICINA'
      'ORDER BY PRVA.DAT_VELJ_OD'
      '')
    Params.Data = {
      01001900064461745F646F000B080000002C845D40CB42000005567273746100
      030400000000000000064461745F6F64000B080000002C845D40CB4200000356
      616C0003040000000000000003506F6700030400000000000000054F62726174
      00030400000000000000055672737461000304000000000000000453746F7200
      030400000000000000064461745F6F64000B080000002C845D40CB420000054F
      627261740003040000000000000003506F67000304000000000000000356616C
      0003040000000000000003506F6700030400000000000000054F627261740003
      0400000000000000055672737461000304000000000000000453746F72000304
      00000000000000064461745F6F64000B080000002C845D40CB42000006446174
      5F646F000B080000002C845D40CB4200000356616C0003040000000000000003
      506F6700030400000000000000054F6272617400030400000000000000055672
      737461000304000000000000000453746F720003040000000000000006446174
      5F6F64000B080000002C845D40CB420000064461745F646F000B080000002C84
      5D40CB420000}
    Left = 220
    Top = 98
    object FloatField1: TFloatField
      FieldName = 'CENA'
    end
    object FloatField2: TFloatField
      FieldName = 'CENIK_AI'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DAT_VELJ_OD'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DAT_VELJ_DO'
    end
  end
  object tblDol_Opombe: TFDQuery
    AutoCalcFields = False
    ConnectionName = 'DBRECEPC'
    MasterSource = dsDolocila
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select REZERVACIJA_ID, DOLOCILO_ID, OPOMBA2, OPOMBA_G, OPOMBA_Z2'
      'from REZERV_DOLOCILA'
      'where REZERVACIJA_ID = :REZERVACIJA_ID'
      '  and DOLOCILO_ID = :DOLOCILO_ID ')
    Params.Data = {
      010002000E52455A4552564143494A415F494400060800000000000000000001
      000B444F4C4F43494C4F5F49440006080000000000000000000100}
    Left = 58
    Top = 130
    object tblDol_OpombeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'

    end
    object tblDol_OpombeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'

    end
    object tblDol_OpombeOPOMBA2: TMemoField
      FieldName = 'OPOMBA2'

      BlobType = ftMemo
      Size = 1000
    end
    object tblDol_OpombeOPOMBA_G: TMemoField
      FieldName = 'OPOMBA_G'

      BlobType = ftMemo
      Size = 1000
    end
    object tblDol_OpombeOPOMBA_Z2: TMemoField
      FieldName = 'OPOMBA_Z2'

      BlobType = ftMemo
      Size = 1000
    end
  end
end
