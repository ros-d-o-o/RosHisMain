inherited dmDolocila: TdmDolocila
  Height = 657
  Width = 809
  inherited tblDolocila: TClientDataSet
    AutoCalcFields = False
    ObjectView = False
    Params = <
      item
        DataType = ftInteger
        Name = 'TekocaRezervacija'
        ParamType = ptInput
        Value = '0'
      end>
    BeforeEdit = tblDolocilaBeforeEdit
    BeforePost = tblDolocilaBeforePost
    AfterPost = tblDolocilaAfterPost
    BeforeCancel = tblDolocilaBeforeCancel
    BeforeDelete = tblDolocilaBeforeDelete
    AfterDelete = tblDolocilaAfterDelete
    OnCalcFields = tblDolocilaCalcFields
    OnFilterRecord = tblDolocilaFilterRecord
    OnNewRecord = tblDolocilaNewRecord
    Left = 58
    Top = 14
    inherited tblDolocilaREZERVACIJA_ID: TFloatField
      Alignment = taLeftJustify
    end
    inherited tblDolocilaDOLOCILO_ID: TFloatField
      Alignment = taLeftJustify
    end
    inherited tblDolocilaOBRAT_ID: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_ZAC: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_KON: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPARTNER_ID: TFloatField
      ProviderFlags = [pfInUpdate]
      OnChange = tblDolocilaPARTNER_IDChange
    end
    inherited tblDolocilaPOGODBA_ID: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaGOST_ID: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaALI_ZASEDA_LEZ: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaVRSTA_PROSTORA: TFloatField
      ProviderFlags = [pfInUpdate]
      OnChange = tblDolocilaVRSTA_PROSTORAChange
    end
    inherited tblDolocilaTIP_PROSTORA: TFloatField
      ProviderFlags = [pfInUpdate]
      OnChange = tblDolocilaVRSTA_PROSTORAChange
    end
    inherited tblDolocilaTIP_OBROK_P: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTIP_OBROK_O: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTIP_GOST_ID: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_ID: TFloatField [14]
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
      OnChange = tblDolocilaPOPUST_IDChange
    end
    inherited tblDolocilaPOPUST_PROC: TFloatField [15]
      ProviderFlags = [pfInUpdate]
      DisplayFormat = ''
      EditFormat = ''
    end
    inherited tblDolocilaPOPUST_ZNES: TFloatField [16]
      ProviderFlags = [pfInUpdate]
      EditFormat = '########0.00'
    end
    inherited tblDolocilaPOP_VALUTA_ID: TFloatField [17]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaAKONTACIJA: TFloatField [18]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaAKONT_VALUTA_ID: TFloatField [19]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_AKONT: TDateTimeField [20]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTIP_PLACILO_ID: TFloatField [21]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaKOLIKO_SOB: TFloatField [22]
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
      OnChange = tblDolocilaKOLIKO_SOBChange
    end
    inherited tblDolocilaOSEBA_ID: TFloatField [23]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaOPOMBA: TStringField [24]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaNAZIV_OSEBA: TStringField [25]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaKOLIKO_OSEB: TFloatField [26]
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaKORISTI_OSEB: TFloatField [27]
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaSteviloOseb: TStringField [28]
      FieldKind = fkCalculated
      FieldName = 'SteviloOseb'
      ProviderFlags = []
      Calculated = True
    end
    inherited tblDolocilaSTATUS: TStringField [29]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaSPOL: TStringField [30]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTIP_PROGRAM_ID: TFloatField [31]
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaZadnjasprememba: TStringField [32]
      FieldKind = fkCalculated
      FieldName = 'Zadnja sprememba'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object tblDolocilaFizicnaSoba: TIntegerField [33]
      FieldKind = fkCalculated
      FieldName = 'FizicnaSoba'
      ProviderFlags = []
      Calculated = True
    end
    inherited tblDolocilaDRZAVA_ID: TFloatField [34]
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaNazivtipagosta: TStringField [35]
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Naziv tipa gosta'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    object tblDolocilaNazivtipaprograma: TStringField [36]
      FieldKind = fkCalculated
      FieldName = 'Naziv tipa programa'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    inherited tblDolocilaOBROKI: TStringField [37]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_UPDATE: TDateTimeField [38]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaOPOMBA_Z: TStringField [39]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaURA_PRIHODA: TDateTimeField [40]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDIETA: TStringField [41]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaFLAMBE: TStringField [42]
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaObrat: TStringField [43]
      FieldKind = fkCalculated
      FieldName = 'Obrat'
      ProviderFlags = []
      Calculated = True
    end
    object tblDolocilaNazivtipaprostora: TStringField [44]
      FieldKind = fkCalculated
      FieldName = 'Naziv tipa prostora'
      ProviderFlags = []
      Calculated = True
    end
    object tblDolocilatpN: TStringField [45]
      FieldKind = fkLookup
      FieldName = 'tpN'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'VRSTA_PROSTORA;TIP_PROSTORA'
      ProviderFlags = []
      Lookup = True
    end
    inherited tblDolocilaKOLIKO_OTROK: TFloatField [46]
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTIP_PK_ID: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaNAC_OBR_TT: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaSTATUS_GOSTA: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaOSEBA_ID_STAT: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaNazivprodajnegakanala: TStringField [51]
      FieldKind = fkCalculated
      FieldName = 'Naziv prodajnega kanala'
      ProviderFlags = []
      Size = 30
      Calculated = True
    end
    inherited tblDolocilaKOLIKO_OTROK_1: TFloatField
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
      DisplayFormat = '0'
    end
    inherited tblDolocilaPOPUST_ID_1: TFloatField
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_PROC_1: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaKOLIKO_OTROK_2: TFloatField
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_ID_2: TFloatField
      Alignment = taLeftJustify
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_PROC_2: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaTEL: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaFAX: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaEMAIL: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaSTATUS_D: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDAT_OPCIJA: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPROMO_KODA: TStringField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_ZNES_1: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaPOPUST_ZNES_2: TFloatField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_1: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_2: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    inherited tblDolocilaDATUM_3: TDateTimeField
      ProviderFlags = [pfInUpdate]
    end
    object tblDolocilaPomembnost: TStringField [78]
      FieldKind = fkCalculated
      FieldName = 'Pomembnost'
      Calculated = True
    end
  end
  inherited sqlDDolocila: TFDQuery
    BeforeOpen = sqlDDolocilaBeforeOpen
    AfterOpen = sqlDDolocilaAfterOpen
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
    Left = 326
    Top = 138
    ParamData = <
      item
        Name = 'REZERVACIJA'
        DataType = ftInteger
        Value = 0
      end>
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
      'select CENIK.CENIK_AI,:Dat_od as dat_velj_od,CENIK_VR.CENA'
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
    Left = 104
    Top = 202
    ParamData = <
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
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
        Name = 'Stor'
        DataType = ftInteger
        ParamType = ptInput
      end>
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
    Left = 196
    Top = 202
    ParamData = <
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Vrsta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
        ParamType = ptInput
      end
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
        Name = 'Stor'
        DataType = ftInteger
        ParamType = ptInput
      end>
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
    MasterSource = dsDolocila
    MasterFields = 'REZERVACIJA_ID;DOLOCILO_ID'
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'REZERVACIJA_ID;DOLOCILO_ID'
    SQL.Strings = (
      'select REZERVACIJA_ID, DOLOCILO_ID, OPOMBA2, OPOMBA_G, OPOMBA_Z2'
      'from REZERV_DOLOCILA'
      'where REZERVACIJA_ID = :REZERVACIJA_ID'
      '  and DOLOCILO_ID = :DOLOCILO_ID ')
    Left = 58
    Top = 74
    ParamData = <
      item
        Name = 'REZERVACIJA_ID'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'DOLOCILO_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object tblDol_OpombeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblDol_OpombeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object tblDol_OpombeOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Origin = 'OPOMBA2'
      Size = 1000
    end
    object tblDol_OpombeOPOMBA_G: TStringField
      FieldName = 'OPOMBA_G'
      Origin = 'OPOMBA_G'
      Size = 1000
    end
    object tblDol_OpombeOPOMBA_Z2: TStringField
      FieldName = 'OPOMBA_Z2'
      Origin = 'OPOMBA_Z2'
      Size = 1000
    end
  end
  object sqlCenaS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select sum(VR) VREDNOST, sum(VR) / :Dni  CENA'
      'from ('
      'select A.RN, A.DATUM,'
      
        '       sum(case when Mod(A.RN,B.NA_DAN)=0 then B.VR else case wh' +
        'en B.KOLICINA > :Dni AND A.RN=1 then B.VR else 0 end end) VR'
      'from ('
      'select ROWNUM RN,'
      '       DATUM.DATUM,'
      '       C.CENIK_AI'
      'from'
      '('
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      '  MIN(NVL(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO'
      'FROM'
      '('
      'select CENIK.CENIK_AI,:Dat_od as dat_velj_od'
      'from CENIK'
      'where CENIK.POGODBA_ID = :Pog'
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
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      'from CENIK'
      'where CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA left outer join (select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      '                         from CENIK'
      '                        where CENIK.POGODBA_ID = :Pog'
      '                          and CENIK.OBRAT_ID = :Obrat'
      '                          and CENIK.VRSTA_STORITVE = :Vrsta'
      '                          and CENIK.STORITEV_ID = :Stor'
      '                          and CENIK.DAT_VELJ_OD >= :Dat_od'
      '                          and CENIK.DAT_VELJ_OD <  :Dat_do'
      
        '                        ) DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_' +
        'VELJ_OD'
      'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENIK_AI'
      ')C, DATUM'
      'where DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO-1'
      '  and DATUM.DATUM >= :Dat_od AND DATUM <= :Dat_do'
      ') A,'
      '('
      'select CENIK_SEST.CENIK_AI,'
      '       P.KOLICINA,'
      
        '       P.KOLICINA/ case when nvl(CENIK_SEST.KOLICINA,0) = 0 then' +
        ' P.KOLICINA else CENIK_SEST.KOLICINA end NA_DAN,'
      '       sum(CENIK_SESTAV_VR.CENA) VR'
      'from CENIK_SEST, CENIK_SESTAV_VR,'
      '     (select CENIK_AI,KOLICINA'
      '        from CENIK_SEST'
      '       where VRSTA_STORITVE=1'
      '      order by CENIK_AI'
      '     ) P'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = :Val'
      '  and CENIK_SEST.CENIK_AI=P.CENIK_AI'
      '  and CENIK_SESTAV_VR.CENA <> 0'
      'group by CENIK_SEST.CENIK_AI,P.KOLICINA,'
      '       CENIK_SEST.KOLICINA'
      ') B'
      'where A.CENIK_AI = B.CENIK_AI'
      'group by A.RN, A.DATUM'
      ')'
      '')
    Left = 58
    Top = 154
    ParamData = <
      item
        Name = 'Dni'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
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
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlCenaSVREDNOST: TFloatField
      FieldName = 'VREDNOST'
    end
    object sqlCenaSCENA: TFloatField
      FieldName = 'CENA'
    end
  end
  object sqlCenaS_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select sum(VR) VREDNOST, sum(VR) / :Dni  CENA'
      'from ('
      'select A.RN, A.DATUM,'
      
        '       sum(case when A.RN % Cast(B.NA_DAN AS INT) = 0.0 then B.V' +
        'R else case when B.KOLICINA > :Dni AND A.RN=1 then B.VR else 0 e' +
        'nd end) VR'
      'from ('
      'select ROW_NUMBER() OVER(ORDER BY DATUM.DATUM) RN,'
      '       DATUM.DATUM,'
      '       C.CENIK_AI'
      'from'
      '('
      'SELECT  PRVA.CENIK_AI, PRVA.DAT_VELJ_OD as DAT_VELJ_OD,'
      '  MIN(IsNull(DRUGA.DAT_VELJ_OD,:Dat_do)) as DAT_VELJ_DO'
      'FROM'
      '('
      
        'select CENIK.CENIK_AI,CONVERT(DATETIME,:Dat_od,104) as dat_velj_' +
        'od'
      'from CENIK'
      'where CENIK.POGODBA_ID = :Pog'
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
      'select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      'from CENIK'
      'where CENIK.POGODBA_ID = :Pog'
      '  and CENIK.OBRAT_ID = :Obrat'
      '  and CENIK.VRSTA_STORITVE = :Vrsta'
      '  and CENIK.STORITEV_ID = :Stor'
      '  and CENIK.DAT_VELJ_OD >= :Dat_od'
      '  and CENIK.DAT_VELJ_OD <  :Dat_do'
      ') PRVA left outer join (select CENIK.CENIK_AI,CENIK.DAT_VELJ_OD'
      '                         from CENIK'
      '                        where CENIK.POGODBA_ID = :Pog'
      '                          and CENIK.OBRAT_ID = :Obrat'
      '                          and CENIK.VRSTA_STORITVE = :Vrsta'
      '                          and CENIK.STORITEV_ID = :Stor'
      '                          and CENIK.DAT_VELJ_OD >= :Dat_od'
      '                          and CENIK.DAT_VELJ_OD <  :Dat_do'
      
        '                        ) DRUGA on DRUGA.DAT_VELJ_OD > PRVA.DAT_' +
        'VELJ_OD'
      'GROUP BY PRVA.DAT_VELJ_OD, PRVA.CENIK_AI'
      ')C, DATUM'
      'where DATUM.DATUM between C.DAT_VELJ_OD and C.DAT_VELJ_DO-1'
      '  and DATUM.DATUM >= :Dat_od AND DATUM <= :Dat_do'
      ') A,'
      '('
      'select CENIK_SEST.CENIK_AI,'
      '       P.KOLICINA,'
      
        '       P.KOLICINA/ case when IsNull(CENIK_SEST.KOLICINA,0) = 0 t' +
        'hen P.KOLICINA else CENIK_SEST.KOLICINA end NA_DAN,'
      '       sum(CENIK_SESTAV_VR.CENA) VR'
      'from CENIK_SEST, CENIK_SESTAV_VR,'
      '     (select CENIK_AI,KOLICINA'
      '        from CENIK_SEST'
      '       where VRSTA_STORITVE=1'
      '--      order by CENIK_AI'
      '     ) P'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI'
      '  and CENIK_SESTAV_VR.VALUTA_ID = :Val'
      '  and CENIK_SEST.CENIK_AI=P.CENIK_AI'
      '  and CENIK_SESTAV_VR.CENA <> 0'
      'group by CENIK_SEST.CENIK_AI,P.KOLICINA,'
      '       CENIK_SEST.KOLICINA'
      ') B'
      'where A.CENIK_AI = B.CENIK_AI'
      'group by A.RN, A.DATUM'
      ') C')
    Left = 136
    Top = 154
    ParamData = <
      item
        Name = 'Dni'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Dat_do'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'Dat_od'
        DataType = ftDateTime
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
        Name = 'Val'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField3: TFloatField
      FieldName = 'VREDNOST'
    end
    object FloatField4: TFloatField
      FieldName = 'CENA'
    end
  end
  object sqlR_obroki: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'REZ_POLOZ_ID;REZERVACIJA_ID'
    SQL.Strings = (
      'select * from REZERV_POLOZNICA'
      'where REZERVACIJA_ID=:R_id')
    Left = 304
    Top = 248
    ParamData = <
      item
        Name = 'R_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlR_obrokiREZ_POLOZ_ID: TFloatField
      FieldName = 'REZ_POLOZ_ID'
      Origin = 'REZ_POLOZ_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlR_obrokiREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlR_obrokiZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
      EditFormat = '########0.00'
    end
    object sqlR_obrokiDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
  end
  object dsR_obroki: TDataSource
    DataSet = sqlR_obroki
    Left = 416
    Top = 248
  end
  object sqlInsertRS_Dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  :Rez_id as REZERVACIJA_ID,'
      '  :Dol_Id as DOLOCILO_ID,'
      '  1.0 as ID_PROFIL,'
      '  '#39#39' as OPIS_PROFIL,'
      '  :Oseb as KOLICINA,'
      '  CENIK.POGODBA_ID,'
      '  CENIK.VRSTA_STORITVE,'
      '  CENIK.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  CENIK_VR.VALUTA_ID,'
      '  :Popust as AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else :Cena'
      '  end'
      '  )'
      '  * (100-:Popust) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI) CENIK_AI,'
      '  :Oblika as OBLIKA_STORITVE,'
      '  :Plac as PLACNIK,'
      '  :Obrat as OBRAT_ID,'
      '  :Nac_obr as NAC_OBR_STORITEV,'
      '  :Fiks FIKSNA_CENA,'
      '  :Obroki as OBROKI,'
      '  :SM_Z as KUHINJA_ID,'
      '  :SM_K as KUHINJA_ID_K,'
      '  :SM_V as KUHINJA_ID_V,'
      '  :Kol_Z as KOLIKO_Z,'
      '  :Kol_K as KOLIKO_K,'
      '  :Kol_V as KOLIKO_V'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 52
    Top = 322
    ParamData = <
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'OSEB'
        ParamType = ptInput
      end
      item
        Name = 'POPUST'
        ParamType = ptInput
      end
      item
        Name = 'CENA'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'PLAC'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlPodaljsajRS_Dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  RSD.REZERVACIJA_ID,'
      '  RSD.DOLOCILO_ID,'
      '  RSD.ID_PROFIL,'
      '  RSD.OPIS_PROFIL,'
      '  RSD.KOLICINA,'
      '  RSD.POGODBA_ID,'
      '  RSD.VRSTA_STORITVE,'
      '  RSD.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  RSD.VALUTA_ID,'
      '  RSD.AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else RSD.CENA'
      '  end'
      '  )'
      '  * (100-RSD.AG_POPUST_ODS) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI,RSD.CENIK_AI) CENIK_AI,'
      '  RSD.OBLIKA_STORITVE,'
      '  RSD.PLACNIK,'
      '  RSD.OBRAT_ID,'
      '  RSD.NAC_OBR_STORITEV,'
      '  RSD.FIKSNA_CENA,'
      '  RSD.OBROKI,'
      '  RSD.KUHINJA_ID,'
      '  RSD.KUHINJA_ID_K,'
      '  RSD.KUHINJA_ID_V,'
      '  RSD.KOLIKO_Z,'
      '  RSD.KOLIKO_K,'
      '  RSD.KOLIKO_V'
      'from REZERV_STORITVE_DNEVNI RSD'
      '     inner join DATUM on DATUM.DATUM between :DatOd and :DatDo'
      '     inner join CENIK CC on CC.CENIK_AI = RSD.CENIK_AI'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                          and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                          and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                          and CENIK.VRSTA_STORITVE = RSD.VRSTA_S' +
        'TORITVE'
      
        '                          and CENIK.STORITEV_ID = RSD.STORITEV_I' +
        'D'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,CC.CENIK_AI)'
      '                        and CENIK_VR.VALUTA_ID = RSD.VALUTA_ID'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,CC.CENIK_AI)'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = coalesce(' +
        'CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE RSD.REZERVACIJA_ID = :Rez_id'
      '  AND RSD.DOLOCILO_ID = :Dol_Id'
      '  AND RSD.DATUM = :DATUM'
      
        '  AND ( ( :VS=0 AND (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_S' +
        'TORITVE = 1) ) OR'
      
        '        ( :VS<>0 AND RSD.VRSTA_STORITVE = :VS AND RSD.STORITEV_I' +
        'D = :S_Id)'
      '      )')
    Left = 204
    Top = 322
    ParamData = <
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'S_ID'
        ParamType = ptInput
      end>
  end
  object sqlVrednostRez: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum('
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end * CENA'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else 0 end * ' +
        'case when POP_ZNES_1<>0 then POP_ZNES_1 else CENA * ((100-POP_PR' +
        'OC_1) / 100) end'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else 0 end * ' +
        'case when POP_ZNES_2<>0 then POP_ZNES_2 else CENA * ((100-POP_PR' +
        'OC_2) / 100) end'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else 0 end * ' +
        'case when POP_ZNES_3<>0 then POP_ZNES_3 else CENA * ((100-POP_PR' +
        'OC_3) / 100) end) as VRED'
      'from ('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RSD.FIKSNA_CENA,'#39 +
        'N'#39')='#39'D'#39
      
        '                                 then RSD.CENA / coalesce(CS.KOL' +
        'ICINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-RSD.AG_POPUST_ODS' +
        ') / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                     and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                     and CENIK.VRSTA_STORITVE = RSD.VRSTA_STORIT' +
        'VE'
      '                     and CENIK.STORITEV_ID = RSD.STORITEV_ID'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,RSD.CENIK_AI)'
      '                        and CENIK_VR.VALUTA_ID = RSD.VALUTA_ID'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija) '
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ')')
    Left = 52
    Top = 450
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
  object sqlVrRez_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 148
    Top = 450
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
  object sqlPonubdaRez: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, coales' +
        'ce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0)   ' +
        'POP_ZNES_1,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, coales' +
        'ce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1,0) ' +
        'POP_ZNES_2,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, coales' +
        'ce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2,0) ' +
        'POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE,'
      '       RSD.STORITEV_ID,'
      '       RSD.POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.DATUM = DATUM.' +
        'DATUM'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      '  where KOLICINA<>0'
      ')'
      'select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       DNI,'
      '       sum(OSEB) OSEB,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0 ' +
        'or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 else CE' +
        'NA * ((100-POP_PROC_1) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' else CENA * ((100-POP_PROC_1) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 else CE' +
        'NA * ((100-POP_PROC_2) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' else CENA * ((100-POP_PROC_2) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 else CE' +
        'NA * ((100-POP_PROC_3) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' else CENA * ((100-POP_PROC_3) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end'
      ') S'
      'group by VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '         DNI, CENA'
      'order by VRSTA_STORITVE, STORITEV_ID, CENA desc')
    Left = 308
    Top = 442
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
    object sqlPonubdaRezVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
    end
    object sqlPonubdaRezSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object sqlPonubdaRezPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlPonubdaRezDNI: TFloatField
      FieldName = 'DNI'
      Origin = 'DNI'
    end
    object sqlPonubdaRezOSEB: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
    end
    object sqlPonubdaRezCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlPonubdaRezVRED: TFloatField
      FieldName = 'VRED'
      Origin = 'VRED'
    end
  end
  object sqlUpdateRS_Dnevni: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE REZERV_STORITVE_DNEVNI SET'
      '                       STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, sum(CSD.KOLICINA*CSV.CENA) CENA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , CENA ='
      
        '                               ( select   (coalesce(CD.CENA_IZHO' +
        'DNA,case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) O' +
        'R (PRAZ.DATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      '                     , KOLIKO_Z = :Kol_Z'
      '                     , KOLIKO_K = :Kol_K'
      '                     , KOLIKO_V = :Kol_V'
      'WHERE REZERVACIJA_ID = :Rez_id'
      '  AND DOLOCILO_ID = :Dol_Id'
      '  AND VRSTA_STORITVE = 3'
      '  AND DATUM between :DatOd and :DatDo')
    Left = 352
    Top = 322
    ParamData = <
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlInsertRS_Dnevni_OdlDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  :Rez_id as REZERVACIJA_ID,'
      '  :Dol_Id as DOLOCILO_ID,'
      '  1.0 as ID_PROFIL,'
      '  '#39#39' as OPIS_PROFIL,'
      '  :Oseb as KOLICINA,'
      '  CENIK.POGODBA_ID,'
      '  CENIK.VRSTA_STORITVE,'
      '  CENIK.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  CENIK_VR.VALUTA_ID,'
      '  :Popust as AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else :Cena'
      '  end'
      '  - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '  + case when mod((DATUM.DATUM-:DatOd) + case when (DATUM.DATUM-' +
        ':DatOd) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLICINA,1)' +
        ')=0 AND'
      
        '              case when ((DATUM.DATUM-:DatOd) < CS.KOLICINA) OR ' +
        '(coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '         then coalesce(DS.CENA,0) else 0 end'
      '  )'
      '  * (100-:Popust) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI) CENIK_AI,'
      '  :Oblika as OBLIKA_STORITVE,'
      '  :Plac as PLACNIK,'
      '  :Obrat as OBRAT_ID,'
      '  :Nac_obr as NAC_OBR_STORITEV,'
      '  :Fiks FIKSNA_CENA,'
      '  :Obroki as OBROKI,'
      '  :SM_Z as KUHINJA_ID,'
      '  :SM_K as KUHINJA_ID_K,'
      '  :SM_V as KUHINJA_ID_V,'
      '  :Kol_Z as KOLIKO_Z,'
      '  :Kol_K as KOLIKO_K,'
      '  :Kol_V as KOLIKO_V'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 564
    Top = 314
    ParamData = <
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'OSEB'
        ParamType = ptInput
      end
      item
        Name = 'POPUST'
        ParamType = ptInput
      end
      item
        Name = 'CENA'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'PLAC'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlPodaljsajRS_Dnevni_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  RSD.REZERVACIJA_ID,'
      '  RSD.DOLOCILO_ID,'
      '  RSD.ID_PROFIL,'
      '  RSD.OPIS_PROFIL,'
      '  RSD.KOLICINA,'
      '  RSD.POGODBA_ID,'
      '  RSD.VRSTA_STORITVE,'
      '  RSD.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  RSD.VALUTA_ID,'
      '  RSD.AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7' +
        ') + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else RSD.CENA'
      '  end'
      '  - (coalesce(DS.CENA,0) / coalesce(CS.KOLICINA,1))'
      
        '  + case when mod((DATUM.DATUM-:DatPak) + case when (DATUM.DATUM' +
        '-:DatPak) < CS.KOLICINA then 0 else 1 end, coalesce(CS.KOLICINA,' +
        '1))=0 AND'
      
        '              case when ((DATUM.DATUM-:DatPak) < CS.KOLICINA) OR' +
        ' (coalesce(DS.PER_STAY,0)=0) then 1 else 0 end = 1'
      '         then coalesce(DS.CENA,0) else 0 end'
      '  )'
      '  * (100-RSD.AG_POPUST_ODS) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI,RSD.CENIK_AI) CENIK_AI,'
      '  RSD.OBLIKA_STORITVE,'
      '  RSD.PLACNIK,'
      '  RSD.OBRAT_ID,'
      '  RSD.NAC_OBR_STORITEV,'
      '  RSD.FIKSNA_CENA,'
      '  RSD.OBROKI,'
      '  RSD.KUHINJA_ID,'
      '  RSD.KUHINJA_ID_K,'
      '  RSD.KUHINJA_ID_V,'
      '  RSD.KOLIKO_Z,'
      '  RSD.KOLIKO_K,'
      '  RSD.KOLIKO_V'
      'from REZERV_STORITVE_DNEVNI RSD'
      '     inner join DATUM on DATUM.DATUM between :DatOd and :DatDo'
      '     inner join CENIK CC on CC.CENIK_AI = RSD.CENIK_AI'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                          and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                          and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                          and CENIK.VRSTA_STORITVE = RSD.VRSTA_S' +
        'TORITVE'
      
        '                          and CENIK.STORITEV_ID = RSD.STORITEV_I' +
        'D'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,CC.CENIK_AI)'
      '                        and CENIK_VR.VALUTA_ID = RSD.VALUTA_ID'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,CC.CENIK_AI)'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = coalesce(' +
        'CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE RSD.REZERVACIJA_ID = :Rez_id'
      '  AND RSD.DOLOCILO_ID = :Dol_Id'
      '  AND RSD.DATUM = :DATUM'
      
        '  AND ( ( :VS=0 AND (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_S' +
        'TORITVE = 1) ) OR'
      
        '        ( :VS<>0 AND RSD.VRSTA_STORITVE = :VS AND RSD.STORITEV_I' +
        'D = :S_Id)'
      '      )')
    Left = 620
    Top = 314
    ParamData = <
      item
        Name = 'DATPAK'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'S_ID'
        ParamType = ptInput
      end>
  end
  object sqlUpdateRS_Dnevni_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE REZERV_STORITVE_DNEVNI SET'
      '                       STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, sum(CSD.KOLICINA*CSV.CENA) CENA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , CENA ='
      
        '                               ( select   (coalesce(CD.CENA_IZHO' +
        'DNA,case when (mod(to_char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) O' +
        'R (PRAZ.DATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      
        '                                         - (coalesce(DS.CENA,0) ' +
        '/ coalesce(CS.KOLICINA,1))'
      
        '                                         + case when mod((DATUM.' +
        'DATUM-:DatPak) + case when (DATUM.DATUM-:DatPak) < CS.KOLICINA t' +
        'hen 0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                     case when (' +
        '(DATUM.DATUM-:DatPak) < CS.KOLICINA) OR (coalesce(DS.PER_STAY,0)' +
        '=0) then 1 else 0 end = 1'
      
        '                                                then coalesce(DS' +
        '.CENA,0) else 0 end'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, max(PER_STAY) PER_STAY, sum(CSD.KOLICINA*CSV.CENA) CE' +
        'NA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      '                     , KOLIKO_Z = :Kol_Z'
      '                     , KOLIKO_K = :Kol_K'
      '                     , KOLIKO_V = :Kol_V'
      'WHERE REZERVACIJA_ID = :Rez_id'
      '  AND DOLOCILO_ID = :Dol_Id'
      '  AND VRSTA_STORITVE = 3'
      '  AND DATUM between :DatOd and :DatDo')
    Left = 680
    Top = 314
    ParamData = <
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATPAK'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlVrednostRez_OldDS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum('
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end * CENA'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else 0 end * ' +
        'case when POP_ZNES_1<>0 then POP_ZNES_1 else CENA * ((100-POP_PR' +
        'OC_1) / 100) end'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else 0 end * ' +
        'case when POP_ZNES_2<>0 then POP_ZNES_2 else CENA * ((100-POP_PR' +
        'OC_2) / 100) end'
      '       +'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else 0 end * ' +
        'case when POP_ZNES_3<>0 then POP_ZNES_3 else CENA * ((100-POP_PR' +
        'OC_3) / 100) end) as VRED'
      'from ('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      
        '       coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) VRSTA_STOR' +
        'ITVE,'
      '       coalesce(RSD.STORITEV_ID,RS.STORITEV_ID) STORITEV_ID,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) = 1'
      '            then coalesce(RSD.KOLICINA,RS.KOLICINA)'
      
        '            else case when DATUM.DATUM=RD.DATUM_ZAC then coalesc' +
        'e(RSD.KOLICINA,RS.KOLICINA) else 0 end'
      '       end KOLICINA,'
      '       RSD.DATUM, RSD.CENA C_RSD,'
      '       RS.CENA C_RS,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      
        '                                       - (coalesce(DS.CENA,0) / ' +
        'coalesce(CS.KOLICINA,1))'
      
        '                                       + case when mod((DATUM.DA' +
        'TUM-RD.DATUM_ZAC) + case when (DATUM.DATUM-RD.DATUM_ZAC) < CS.KO' +
        'LICINA then 0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                   case when ((D' +
        'ATUM.DATUM-RD.DATUM_ZAC) < CS.KOLICINA) OR (coalesce(DS.PER_STAY' +
        ',0)=0) then 1 else 0 end = 1'
      
        '                                              then coalesce(DS.C' +
        'ENA,0) else 0 end'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON-1'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID'
      
        '                                       and RS.DOLOCILO_ID = RD.D' +
        'OLOCILO_ID'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE = RS.VRSTA_STORITVE'
      
        '                                               and RSD.STORITEV_' +
        'ID = RS.STORITEV_ID'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,RSD.CENIK_AI,RS.CENIK_AI)'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      ')')
    Left = 564
    Top = 370
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlVrRez_osn_OldDS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      
        '       coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) VRSTA_STOR' +
        'ITVE,'
      '       coalesce(RSD.STORITEV_ID,RS.STORITEV_ID) STORITEV_ID,'
      '       coalesce(RSD.POGODBA_ID,RS.POGODBA_ID) POGODBA_ID,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) = 1'
      '            then coalesce(RSD.KOLICINA,RS.KOLICINA)'
      
        '            else case when DATUM.DATUM=RD.DATUM_ZAC then coalesc' +
        'e(RSD.KOLICINA,RS.KOLICINA) else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      
        '                                       - (coalesce(DS.CENA,0) / ' +
        'coalesce(CS.KOLICINA,1))'
      
        '                                       + case when mod((DATUM.DA' +
        'TUM-RD.DATUM_ZAC) + case when (DATUM.DATUM-RD.DATUM_ZAC) < CS.KO' +
        'LICINA then 0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                   case when ((D' +
        'ATUM.DATUM-RD.DATUM_ZAC) < CS.KOLICINA) OR (coalesce(DS.PER_STAY' +
        ',0)=0) then 1 else 0 end = 1'
      
        '                                              then coalesce(DS.C' +
        'ENA,0) else 0 end'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON-1'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID'
      
        '                                       and RS.DOLOCILO_ID = RD.D' +
        'OLOCILO_ID'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE = RS.VRSTA_STORITVE'
      
        '                                  and ((RSD.VRSTA_STORITVE = 3) ' +
        'OR (RSD.VRSTA_STORITVE <> 3 AND RSD.STORITEV_ID = RS.STORITEV_ID' +
        '))'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,RSD.CENIK_AI,RS.CENIK_AI)'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 620
    Top = 370
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlPonubdaRez_OldDS: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK,0)   else 0 end KOL_OTROK_1, RD.' +
        'POPUST_ID   POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, c' +
        'oalesce(RD.POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK_1,0) else 0 end KOL_OTROK_2, RD.' +
        'POPUST_ID_1 POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, c' +
        'oalesce(RD.POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK_2,0) else 0 end KOL_OTROK_3, RD.' +
        'POPUST_ID_2 POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, c' +
        'oalesce(RD.POPUST_ZNES_2,0) POP_ZNES_3,'
      
        '       coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) VRSTA_STOR' +
        'ITVE,'
      '       coalesce(RSD.STORITEV_ID,RS.STORITEV_ID) STORITEV_ID,'
      '       coalesce(RSD.POGODBA_ID,RS.POGODBA_ID) POGODBA_ID,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) = 1'
      '            then coalesce(RSD.KOLICINA,RS.KOLICINA)'
      
        '            else case when DATUM.DATUM=RD.DATUM_ZAC then coalesc' +
        'e(RSD.KOLICINA,RS.KOLICINA) else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      
        '                                       - (coalesce(DS.CENA,0) / ' +
        'coalesce(CS.KOLICINA,1))'
      
        '                                       + case when mod((DATUM.DA' +
        'TUM-RD.DATUM_ZAC) + case when (DATUM.DATUM-RD.DATUM_ZAC) < CS.KO' +
        'LICINA then 0 else 1 end, coalesce(CS.KOLICINA,1))=0 AND'
      
        '                                                   case when ((D' +
        'ATUM.DATUM-RD.DATUM_ZAC) < CS.KOLICINA) OR (coalesce(DS.PER_STAY' +
        ',0)=0) then 1 else 0 end = 1'
      
        '                                              then coalesce(DS.C' +
        'ENA,0) else 0 end'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON-1'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID'
      
        '                                  and RS.DOLOCILO_ID = RD.DOLOCI' +
        'LO_ID'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                  and RSD.VRSTA_STORITVE = RS.VR' +
        'STA_STORITVE'
      
        '                                  and ((RSD.VRSTA_STORITVE = 3) ' +
        'OR (RSD.VRSTA_STORITVE <> 3 AND RSD.STORITEV_ID = RS.STORITEV_ID' +
        '))'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join (select CSD.CENIK_AI, max(PER_STAY) PER_STA' +
        'Y, sum(CSD.KOLICINA*CSV.CENA) CENA'
      '                        from CENIK_SEST CSD'
      
        '                             inner join CENIK_SESTAV_VR CSV on C' +
        'SV.SES_CENIK_AI = CSD.SES_CENIK_AI'
      '                       where CSD.VRSTA_STORITVE>=5'
      
        '                      group by CSD.CENIK_AI) DS on DS.CENIK_AI =' +
        ' CENIK.CENIK_AI'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      'select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       DNI,'
      '       sum(OSEB) OSEB,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 else CE' +
        'NA * ((100-POP_PROC_1) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' else CENA * ((100-POP_PROC_1) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_1 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 else CE' +
        'NA * ((100-POP_PROC_2) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' else CENA * ((100-POP_PROC_2) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_2 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 else CE' +
        'NA * ((100-POP_PROC_3) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' else CENA * ((100-POP_PROC_3) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_3 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end'
      ') S'
      'group by VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '         DNI, CENA'
      'order by VRSTA_STORITVE, STORITEV_ID, CENA desc')
    Left = 684
    Top = 370
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlRSD_SM_kuhinja: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RSD.REZERVACIJA_ID, RSD.DOLOCILO_ID, RSD.ID_PROFIL,'
      '       RSD.VRSTA_STORITVE, RSD.STORITEV_ID, RSD.DATUM,'
      '       RSD.OBROKI, RSD.POGODBA_ID, RSD.OBRAT_ID,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,1,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS.STR_MESTO_ID,0) else co' +
        'alesce(SK_Z.STR_MESTO_ID,0) end as SIF_KUH_Z,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,2,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS.STR_MESTO_ID,0) else co' +
        'alesce(SK_K.STR_MESTO_ID,0) end as SIF_KUH_K,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,3,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS.STR_MESTO_ID,0) else co' +
        'alesce(SK_V.STR_MESTO_ID,0) end as SIF_KUH_V,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,1,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS_N.STR_MESTO_ID,0) else ' +
        'coalesce(SK_Z_N.STR_MESTO_ID,0) end as NOVI_KUH_Z,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,2,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS_N.STR_MESTO_ID,0) else ' +
        'coalesce(SK_K_N.STR_MESTO_ID,0) end as NOVI_KUH_K,'
      
        '       case when RSD.VRSTA_STORITVE<>3 and coalesce(SUBSTR(RSD.O' +
        'BROKI,3,1),'#39'0'#39')<>'#39'0'#39' then coalesce(SK_DS_N.STR_MESTO_ID,0) else ' +
        'coalesce(SK_V_N.STR_MESTO_ID,0) end as NOVI_KUH_V'
      'from REZERV_STORITVE_DNEVNI RSD'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = RSD.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=:Stari_Obr_Id)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=:Stari_Obr_Id)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=:Stari_Obr_Id)'
      
        '     left outer join STORITEV_KRITERIJ SK_Z_N on SK_Z_N.KRITERIJ' +
        '_ID = S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z_N.SKUPINA_ID' +
        ' = 1'
      
        '                                         and (coalesce(SK_Z_N.OB' +
        'RAT_ID,0)=0 OR SK_Z_N.OBRAT_ID=:Novi_Obr_Id)'
      
        '     left outer join STORITEV_KRITERIJ SK_K_N on SK_K_N.KRITERIJ' +
        '_ID = S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K_N.SKUPINA_ID' +
        ' = 1'
      
        '                                           and (coalesce(SK_K_N.' +
        'OBRAT_ID,0)=0 OR SK_K_N.OBRAT_ID=:Novi_Obr_Id)'
      
        '     left outer join STORITEV_KRITERIJ SK_V_N on SK_V_N.KRITERIJ' +
        '_ID = S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V_N.SKUPINA_ID' +
        ' = 1'
      
        '                                           and (coalesce(SK_V_N.' +
        'OBRAT_ID,0)=0 OR SK_V_N.OBRAT_ID=:Novi_Obr_Id)'
      
        '     left outer join STORITEV DS on DS.STORITEV_ID = RSD.STORITE' +
        'V_ID'
      
        '                                and DS.VRSTA_STORITVE = RSD.VRST' +
        'A_STORITVE'
      
        '     left outer join STORITEV_KRITERIJ SK_DS on SK_DS.KRITERIJ_I' +
        'D = DS.KRITERIJ_ID_1'
      
        '                                            and SK_DS.SKUPINA_ID' +
        ' = 1'
      
        '                                            and (coalesce(SK_DS.' +
        'OBRAT_ID,0)=0 OR SK_DS.OBRAT_ID=:Stari_Obr_Id)'
      
        '     left outer join STORITEV_KRITERIJ SK_DS_N on SK_DS_N.KRITER' +
        'IJ_ID = DS.KRITERIJ_ID_1'
      
        '                                              and SK_DS_N.SKUPIN' +
        'A_ID = 1'
      
        '                                              and (coalesce(SK_D' +
        'S_N.OBRAT_ID,0)=0 OR SK_DS_N.OBRAT_ID=:Novi_Obr_Id)'
      'where coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      '  and RSD.REZERVACIJA_ID=:R_id'
      '  and RSD.DOLOCILO_ID=:D_id'
      '')
    Left = 568
    Top = 240
    ParamData = <
      item
        Name = 'STARI_OBR_ID'
        ParamType = ptInput
      end
      item
        Name = 'NOVI_OBR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'R_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'D_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlRSD_SM_kuhinjaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRSD_SM_kuhinjaDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
      Required = True
    end
    object sqlRSD_SM_kuhinjaID_PROFIL: TFloatField
      FieldName = 'ID_PROFIL'
      Origin = 'ID_PROFIL'
      Required = True
    end
    object sqlRSD_SM_kuhinjaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlRSD_SM_kuhinjaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlRSD_SM_kuhinjaDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
    object sqlRSD_SM_kuhinjaOBROKI: TStringField
      FieldName = 'OBROKI'
      Origin = 'OBROKI'
      Size = 3
    end
    object sqlRSD_SM_kuhinjaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
      Required = True
    end
    object sqlRSD_SM_kuhinjaKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlRSD_SM_kuhinjaKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlRSD_SM_kuhinjaKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
    object sqlRSD_SM_kuhinjaSIF_KUH_Z: TFloatField
      FieldName = 'SIF_KUH_Z'
      Origin = 'SIF_KUH_Z'
    end
    object sqlRSD_SM_kuhinjaSIF_KUH_K: TFloatField
      FieldName = 'SIF_KUH_K'
      Origin = 'SIF_KUH_K'
    end
    object sqlRSD_SM_kuhinjaSIF_KUH_V: TFloatField
      FieldName = 'SIF_KUH_V'
      Origin = 'SIF_KUH_V'
    end
    object sqlRSD_SM_kuhinjaNOVI_KUH_Z: TFloatField
      FieldName = 'NOVI_KUH_Z'
      Origin = 'NOVI_KUH_Z'
    end
    object sqlRSD_SM_kuhinjaNOVI_KUH_K: TFloatField
      FieldName = 'NOVI_KUH_K'
      Origin = 'NOVI_KUH_K'
    end
    object sqlRSD_SM_kuhinjaNOVI_KUH_V: TFloatField
      FieldName = 'NOVI_KUH_V'
      Origin = 'NOVI_KUH_V'
    end
  end
  object sqlPonudbaTT: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO_OSEB) as StOseb,'
      '       sum(RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0)) KOL_O' +
        'DRASLI,'
      '       sum(coalesce(RD.KOLIKO_OTROK,0))   KOL_OTROK_1,'
      '       sum(coalesce(RD.KOLIKO_OTROK_1,0)) KOL_OTROK_2,'
      '       sum(coalesce(RD.KOLIKO_OTROK_2,0)) KOL_OTROK_3,'
      '       99.0 as STAROST_ODRASLI,'
      '       RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      'from REZERV_DOLOCILA RD'
      'where REZERVACIJA_ID = :RezId'
      '  and (DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      'group by OBRAT_ID, DATUM_ZAC, DATUM_KON,'
      '         RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      ')'
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO) StOseb,'
      '       coalesce(STORITEV_ID, :Def_S_id) STORITEV_ID'
      'from ('
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_ODRASLI as KOLIKO,'
      '       STAROST_ODRASLI as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_ODR' +
        'ASLI between TT.L_OD and TT.L_DO'
      'where KOL_ODRASLI > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_1 as KOLIKO,'
      '       STAROST_1 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_1 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_1,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_2 as KOLIKO,'
      '       STAROST_2 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_2 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_2,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_3 as KOLIKO,'
      '       STAROST_3 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_3 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_3,0) > 0'
      ') X '
      
        'group by OBRAT_ID, DATUM_ZAC, DATUM_KON, coalesce(STORITEV_ID, :' +
        'Def_S_id)'
      'order by coalesce(STORITEV_ID, :Def_S_id)')
    Left = 580
    Top = 434
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end
      item
        Name = 'DEF_S_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_ZAC'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlPonudbaTTOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlPonudbaTTDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
      Origin = 'DATUM_ZAC'
    end
    object sqlPonudbaTTDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
      Origin = 'DATUM_KON'
    end
    object sqlPonudbaTTSTOSEB: TFloatField
      FieldName = 'STOSEB'
      Origin = 'STOSEB'
    end
    object sqlPonudbaTTSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
  end
  object sqlVR_BB: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select sum(VR) VR,'
      '       sum(N_VR) N_VR'
      'from ('
      'select B.VRSTA_STORITVE, B.STORITEV_ID,'
      '       B.NAZIV,'
      '       sum(B.KOLICINA) KOLICINA,'
      '       sum(B.VRED) VR,'
      '       sum(B.VRED * (100 - POPUST) / 100) N_VR'
      'from ('
      'select A.VRSTA_STORITVE, A.STORITEV_ID, A.NAZIV, A.CENA_BIV,'
      
        '       case when A.VRSTA_STORITVE=3 AND A.CENA_NA_SOBO=1 then A.' +
        'KOLIKO_SOB * (A.CENA_BIV - A.CENA_DS)'
      '       else'
      
        '         case when A.VRSTA_STORITVE=3 then A.KOL_ODRASLI else A.' +
        'KOLICINA end * (A.CENA_BIV - A.CENA_DS)'
      '         +'
      
        '         case when A.VRSTA_STORITVE=3 then A.KOL_OTROK_1 else 0 ' +
        'end * case when A.POP_ZNES_1<>0 then A.POP_ZNES_1 else (A.CENA_B' +
        'IV - A.CENA_DS) * ((100-A.POP_PROC_1) / 100) end'
      '         +'
      
        '         case when A.VRSTA_STORITVE=3 then A.KOL_OTROK_2 else 0 ' +
        'end * case when A.POP_ZNES_2<>0 then A.POP_ZNES_2 else (A.CENA_B' +
        'IV - A.CENA_DS) * ((100-A.POP_PROC_2) / 100) end'
      '         +'
      
        '         case when A.VRSTA_STORITVE=3 then A.KOL_OTROK_3 else 0 ' +
        'end * case when A.POP_ZNES_3<>0 then A.POP_ZNES_3 else (A.CENA_B' +
        'IV - A.CENA_DS) * ((100-A.POP_PROC_3) / 100) end'
      '        end VRED,'
      '       coalesce(REZERV_POPUST.POPUST,0) POPUST,'
      '       A.KOLICINA, A.DATUM'
      'from ('
      '--'
      
        'select RS.VRSTA_STORITVE, RS.STORITEV_ID, RS.REZERVACIJA_ID, RS.' +
        'DOLOCILO_ID,'
      '       SB.NAZIV, SB.CENA_NA_SOBO,'
      
        '       1 /*RS.KOLICINA*/ as KOLICINA, RS.CENA CENA_BIV, RS.DATUM' +
        ','
      '       RD.KOLIKO_SOB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      '       sum(case when (S.VRSTA_STORITVE = 3) OR'
      
        '                     (S.VRSTA_STORITVE = 2 and S.TIP_OBROK <> '#39'Z' +
        #39') OR'
      
        '                     (S.VRSTA_STORITVE >= 5 and CSN.KOLICINA=CS.' +
        'KOLICINA and'
      
        '                       ( (CS.PER_STAY=1 and Trunc(RD.DATUM_ZAC)=' +
        'Trunc(RS.DATUM)) OR CS.PER_STAY<>1 ) )'
      '                then coalesce(CSVR.CENA,0)'
      
        '                when (S.VRSTA_STORITVE >= 5 and CSN.KOLICINA<>CS' +
        '.KOLICINA and'
      
        '                       ( (CS.PER_STAY=0 and Mod(Trunc(RS.DATUM)-' +
        'Trunc(RD.DATUM_ZAC)+1,CSN.KOLICINA)=0) ) or'
      
        '                         (CS.PER_STAY=1 and Trunc(RS.DATUM)-Trun' +
        'c(RD.DATUM_ZAC)+1=CSN.KOLICINA) )'
      '                then coalesce(CSVR.CENA,0)*CS.KOLICINA'
      '                else 0'
      '                end) CENA_DS'
      'from REZERV_STORITVE_DNEVNI RS'
      
        '     inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = RS.REZ' +
        'ERVACIJA_ID'
      
        '                                  and RD.DOLOCILO_ID = RS.DOLOCI' +
        'LO_ID'
      '         inner join CENIK_SEST CSN on CSN.CENIK_AI = RS.CENIK_AI'
      
        '                                      and CSN.VRSTA_STORITVE in ' +
        '(1)'
      '     inner join CENIK_SEST CS on CS.CENIK_AI = RS.CENIK_AI'
      
        '                                  and CS.VRSTA_STORITVE in (2,3,' +
        '5)'
      
        '     inner join CENIK_SESTAV_VR CSVR on CSVR.SES_CENIK_AI = CS.S' +
        'ES_CENIK_AI'
      
        '     inner join STORITEV S on S.VRSTA_STORITVE = CS.VRSTA_STORIT' +
        'VE and S.STORITEV_ID = CS.STORITEV_ID'
      
        '     inner join STORITEV SB on SB.VRSTA_STORITVE = RS.VRSTA_STOR' +
        'ITVE and SB.STORITEV_ID = RS.STORITEV_ID'
      'where RS.REZERVACIJA_ID = :RezId'
      '  and (RS.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and RS.VRSTA_STORITVE=3'
      
        'group by RS.VRSTA_STORITVE, RS.STORITEV_ID, RS.REZERVACIJA_ID, R' +
        'S.DOLOCILO_ID,'
      '         SB.NAZIV, SB.CENA_NA_SOBO,'
      '         RS.CENA, RS.DATUM,'
      '         RD.KOLIKO_SOB,'
      '         RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_2,0),'
      
        '         coalesce(RD.KOLIKO_OTROK,0)   , RD.POPUST_ID   , coales' +
        'ce(RD.POPUST_PROC,0)   , coalesce(RD.POPUST_ZNES,0)   ,'
      
        '         coalesce(RD.KOLIKO_OTROK_1,0) , RD.POPUST_ID_1 , coales' +
        'ce(RD.POPUST_PROC_1,0) , coalesce(RD.POPUST_ZNES_1,0) ,'
      
        '         coalesce(RD.KOLIKO_OTROK_2,0) , RD.POPUST_ID_2 , coales' +
        'ce(RD.POPUST_PROC_2,0) , coalesce(RD.POPUST_ZNES_2,0)'
      '--'
      ') A'
      '  left outer join'
      '     ( select REZERVACIJA_ID,'
      
        '              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)' +
        '/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      '       from ('
      '       select REZERVACIJA_ID,'
      
        '              sum(case when POZICIJA=1 then ODSTOTEK else 0 end)' +
        ' as P1,'
      
        '              sum(case when POZICIJA=2 then ODSTOTEK else 0 end)' +
        ' as P2,'
      
        '              sum(case when POZICIJA=3 then ODSTOTEK else 0 end)' +
        ' as P3,'
      
        '              sum(case when POZICIJA=4 then ODSTOTEK else 0 end)' +
        ' as P4'
      '       from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       ) A'
      '       group by REZERVACIJA_ID'
      '       ) B'
      
        '      ) REZERV_POPUST on REZERV_POPUST.REZERVACIJA_ID = A.REZERV' +
        'ACIJA_ID'
      ') B'
      'group by B.VRSTA_STORITVE, B.STORITEV_ID, B.NAZIV'
      ') C')
    Left = 31
    Top = 576
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
    object sqlVR_BBVR: TFloatField
      FieldName = 'VR'
      Origin = 'VR'
    end
    object sqlVR_BBN_VR: TFloatField
      FieldName = 'N_VR'
      Origin = 'N_VR'
    end
  end
  object sqlPonudbaTT_old: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO_OSEB) as StOseb'
      'from REZERV_DOLOCILA'
      'where REZERVACIJA_ID = :RezId'
      '  and (DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      'group by OBRAT_ID, DATUM_ZAC, DATUM_KON')
    Left = 724
    Top = 586
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlPonTT_osn: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO_OSEB) as StOseb,'
      '       sum(RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                          - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                          - coalesce(RD.KOLIKO_OTROK_2,0)) KOL_O' +
        'DRASLI,'
      '       sum(coalesce(RD.KOLIKO_OTROK,0))   KOL_OTROK_1,'
      '       sum(coalesce(RD.KOLIKO_OTROK_1,0)) KOL_OTROK_2,'
      '       sum(coalesce(RD.KOLIKO_OTROK_2,0)) KOL_OTROK_3,'
      '       99.0 as STAROST_ODRASLI,'
      '       RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      'from REZERV_DOLOCILA RD'
      'where REZERVACIJA_ID = :RezId'
      '  and (DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(STATUS,'#39' '#39') <> '#39'S'#39
      'group by OBRAT_ID, DATUM_ZAC, DATUM_KON,'
      '         RD.STAROST_1, RD.STAROST_2, RD.STAROST_3'
      ')'
      'select OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       sum(KOLIKO) AS StOseb,'
      '       coalesce(STORITEV_ID, :Def_S_id) AS STORITEV_ID'
      'from ('
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_ODRASLI as KOLIKO,'
      '       STAROST_ODRASLI as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_ODR' +
        'ASLI between TT.L_OD and TT.L_DO'
      'where KOL_ODRASLI > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_1 as KOLIKO,'
      '       STAROST_1 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_1 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_1,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_2 as KOLIKO,'
      '       STAROST_2 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_2 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_2,0) > 0'
      'union all'
      'select OSN.OBRAT_ID,'
      '       DATUM_ZAC, DATUM_KON,'
      '       KOL_OTROK_3 as KOLIKO,'
      '       STAROST_3 as STAROST,'
      '       TT.STORITEV_ID'
      'from OSN'
      '     left outer join'
      
        '         (select C.OBRAT_ID, S.STORITEV_ID, S.PLANSKA_CENA L_OD,' +
        ' S.MINIMALNACENA L_DO'
      '            from CENIK C'
      
        '                 inner join STORITEV S on S.STORITEV_ID = C.STOR' +
        'ITEV_ID'
      
        '                                      and S.VRSTA_STORITVE = C.V' +
        'RSTA_STORITVE'
      
        '                                      and (S.KRITERIJ_ID_1 in (:' +
        'KRITERIJ_replace) or 0 in (:KRITERIJ_replace) )'
      
        '                                      and S.TTOBRACUN is not nul' +
        'l'
      '                                      and S.MAX_POPUST = 0'
      '            where C.VRSTA_STORITVE=4'
      
        '              and :DATUM_ZAC between C.DAT_VELJ_OD AND C.DAT_VEL' +
        'J_DO'
      '              and C.POGODBA_ID = 999999'
      
        '          ) TT on OSN.OBRAT_ID = TT.OBRAT_ID and OSN.STAROST_3 b' +
        'etween TT.L_OD and TT.L_DO-1'
      'where coalesce(KOL_OTROK_3,0) > 0'
      ') XY  '
      
        'group by OBRAT_ID, DATUM_ZAC, DATUM_KON, coalesce(STORITEV_ID, :' +
        'Def_S_id)'
      'order by coalesce(STORITEV_ID, :Def_S_id)')
    Left = 580
    Top = 498
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end
      item
        Name = 'DEF_S_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'KRITERIJ_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DATUM_ZAC'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object sqlPonubdaRez_html: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI, R.DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RSD.DATUM DATUM_OD,'
      
        '       case when RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STORI' +
        'TVE = 1'
      '            then RSD.DATUM+1'
      '            else RSD.DATUM end DATUM_DO,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, coales' +
        'ce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0)   ' +
        'POP_ZNES_1,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, coales' +
        'ce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1,0) ' +
        'POP_ZNES_2,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, coales' +
        'ce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2,0) ' +
        'POP_ZNES_3,'
      '       RSD.AG_POPUST_ODS Popust_cene,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.DATUM = DATUM.' +
        'DATUM'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      'select '
      '       OBRAT_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       DATUM_OD, DATUM_DO,'
      '       DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0 ' +
        'or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '               round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else' +
        ' 0 end) / count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_1 > 0 and CENA_NA_SOBO=1 and POP_ZNES_1=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_2 > 0 and CENA_NA_SOBO=1 and POP_ZNES_2=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_3 > 0 and CENA_NA_SOBO=1 and POP_ZNES_3=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      ') S'
      'group by OBRAT_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         DATUM_OD, DATUM_DO, DNI, POPUST, POPUST_PROC, POPUST_CE' +
        'NE, CENA'
      
        'order by OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, POPUST_PROC, POP' +
        'UST_CENE, DATUM_OD, CENA desc')
    Left = 308
    Top = 490
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object sqlPonubdaRez_htmlVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
    end
    object sqlPonubdaRez_htmlSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object sqlPonubdaRez_htmlPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object sqlPonubdaRez_htmlDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
    end
    object sqlPonubdaRez_htmlDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object sqlPonubdaRez_htmlDNI: TFloatField
      FieldName = 'DNI'
      Origin = 'DNI'
    end
    object sqlPonubdaRez_htmlOSEB: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
    end
    object sqlPonubdaRez_htmlPOPUST: TFloatField
      FieldName = 'POPUST'
      Origin = 'POPUST'
    end
    object sqlPonubdaRez_htmlCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object sqlPonubdaRez_htmlVRED: TFloatField
      FieldName = 'VRED'
      Origin = 'VRED'
    end
    object sqlPonubdaRez_htmlOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
  end
  object sqlPonubdaDodatno: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RSD.NAZIV, RSD.KOLICINA, RSD.CENA'
      'from REZERV_STORITVE_DODATNO RSD'
      
        '     inner join REZERV_DOLOCILA RD on RD.REZERVACIJA_ID = RSD.RE' +
        'ZERVACIJA_ID and RD.DOLOCILO_ID = RSD.DOLOCILO_ID'
      'where RSD.REZERVACIJA_ID = :RezId'
      '  and (RSD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 340
    Top = 538
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
    object sqlPonubdaDodatnoNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Required = True
      Size = 50
    end
    object sqlPonubdaDodatnoKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
      Required = True
    end
    object sqlPonubdaDodatnoCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
      Required = True
    end
  end
  object sqlPonubdaRez_html_old: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, R.DNI, R.DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RSD.DATUM DATUM_OD,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) = 1'
      '            then RSD.DATUM+1'
      '            else RSD.DATUM end DATUM_DO,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK,0)   else 0 end KOL_OTROK_1, RD.' +
        'POPUST_ID   POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, c' +
        'oalesce(RD.POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK_1,0) else 0 end KOL_OTROK_2, RD.' +
        'POPUST_ID_1 POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, c' +
        'oalesce(RD.POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)=' +
        '3 then coalesce(RD.KOLIKO_OTROK_2,0) else 0 end KOL_OTROK_3, RD.' +
        'POPUST_ID_2 POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, c' +
        'oalesce(RD.POPUST_ZNES_2,0) POP_ZNES_3,'
      '       coalesce(RSD.AG_POPUST_ODS,RS.AG_POPUST_ODS) Popust_cene,'
      
        '       coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) VRSTA_STOR' +
        'ITVE,'
      '       coalesce(RSD.STORITEV_ID,RS.STORITEV_ID) STORITEV_ID,'
      '       coalesce(RSD.POGODBA_ID,RS.POGODBA_ID) POGODBA_ID,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) --OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) =' +
        ' 1'
      '            then coalesce(RSD.KOLICINA,RS.KOLICINA)'
      
        '            else case when DATUM.DATUM=RSD.DATUM then coalesce(R' +
        'SD.KOLICINA,RS.KOLICINA) else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON-1'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID'
      
        '                                  and RS.DOLOCILO_ID = RD.DOLOCI' +
        'LO_ID'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                  and RSD.VRSTA_STORITVE = RS.VR' +
        'STA_STORITVE'
      
        '                                  and ((RSD.VRSTA_STORITVE = 3) ' +
        'OR (RSD.VRSTA_STORITVE <> 3 AND RSD.STORITEV_ID = RS.STORITEV_ID' +
        ' AND RSD.OBLIKA_STORITVE = RS.OBLIKA_STORITVE and RSD.CENA = RS.' +
        'CENA))'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     left outer join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.C' +
        'ENIK_AI'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      'select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       DATUM_OD, DATUM_DO,'
      '       DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 else CE' +
        'NA * ((100-POP_PROC_1) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' else CENA * ((100-POP_PROC_1) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_1 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 else CE' +
        'NA * ((100-POP_PROC_2) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' else CENA * ((100-POP_PROC_2) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_2 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       count(KOLICINA) DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 else CE' +
        'NA * ((100-POP_PROC_3) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' else CENA * ((100-POP_PROC_3) / 100) end) as VRED'
      'from OSN'
      'where KOL_OTROK_3 > 0 and CENA_NA_SOBO = 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      ') S'
      'group by VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         DATUM_OD, DATUM_DO, DNI, POPUST, POPUST_PROC, POPUST_CE' +
        'NE, CENA'
      
        'order by VRSTA_STORITVE, STORITEV_ID, POPUST_PROC, POPUST_CENE, ' +
        'DATUM_OD, CENA desc')
    Left = 716
    Top = 506
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField5: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
    end
    object FloatField6: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
    end
    object FloatField7: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
    object FloatField8: TFloatField
      FieldName = 'DNI'
      Origin = 'DNI'
    end
    object FloatField9: TFloatField
      FieldName = 'OSEB'
      Origin = 'OSEB'
    end
    object FloatField10: TFloatField
      FieldName = 'POPUST'
      Origin = 'POPUST'
    end
    object FloatField11: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
    object FloatField12: TFloatField
      FieldName = 'VRED'
      Origin = 'VRED'
    end
  end
  object sqlVrRez_osn_old_RS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      
        '       case when coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) ' +
        'in (3,4) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1' +
        ' then 1 else 0 end faktor,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      
        '       coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE) VRSTA_STOR' +
        'ITVE,'
      '       coalesce(RSD.STORITEV_ID,RS.STORITEV_ID) STORITEV_ID,'
      '       coalesce(RSD.POGODBA_ID,RS.POGODBA_ID) POGODBA_ID,'
      
        '       case when (coalesce(RSD.VRSTA_STORITVE,RS.VRSTA_STORITVE)' +
        ' in (3,4) OR coalesce(RSD.OBLIKA_STORITVE,RS.OBLIKA_STORITVE) = ' +
        '1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then coalesce(RSD.KOLICINA,RS.KOLICINA)'
      
        '            else case when DATUM.DATUM=RSD.DATUM then coalesce(R' +
        'SD.KOLICINA,RS.KOLICINA) else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RS.FIKSNA_CENA,'#39'N' +
        #39')='#39'D'#39
      
        '                                 then RS.CENA / coalesce(CS.KOLI' +
        'CINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-RS.AG_POPUST_ODS)' +
        ' / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     left outer join REZERV_STORITVE RS on RS.REZERVACIJA_ID = R' +
        'D.REZERVACIJA_ID'
      
        '                                       and RS.DOLOCILO_ID = RD.D' +
        'OLOCILO_ID'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '                                               and RSD.VRSTA_STO' +
        'RITVE = RS.VRSTA_STORITVE'
      
        '                                  and ((RSD.VRSTA_STORITVE = 3) ' +
        'OR (RSD.VRSTA_STORITVE <> 3 AND RSD.STORITEV_ID = RS.STORITEV_ID' +
        ' AND RSD.OBLIKA_STORITVE = RS.OBLIKA_STORITVE and RSD.CENA = RS.' +
        'CENA))'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      
        '                     and CENIK.POGODBA_ID = coalesce(RSD.POGODBA' +
        '_ID,RS.POGODBA_ID)'
      
        '                     and CENIK.OBRAT_ID = coalesce(RSD.OBRAT_ID,' +
        'RS.OBRAT_ID)'
      
        '                     and CENIK.VRSTA_STORITVE = coalesce(RSD.VRS' +
        'TA_STORITVE,RS.VRSTA_STORITVE)'
      
        '                     and CENIK.STORITEV_ID = coalesce(RSD.STORIT' +
        'EV_ID,RS.STORITEV_ID)'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,RSD.CENIK_AI,RS.CENIK_AI)'
      
        '                        and CENIK_VR.VALUTA_ID = coalesce(RSD.VA' +
        'LUTA_ID,RS.VALUTA_ID)'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 52
    Top = 522
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlPonubdaOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select'
      '  CAST(SUBSTR(HIS_OPOMBE.OPOMBA, 1, 100) AS CHAR(100)) as NAZIV,'
      '  HIS_OPOMBE.KOLICINA,'
      '  HIS_OPOMBE.CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      '     inner join HIS_OPOMBE on  ('
      
        '       (HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = RD.POGODBA_I' +
        'D) OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = R.POGODBA_ID' +
        ') OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = RD.REZERVACI' +
        'JA_ID AND COALESCE(HIS_OPOMBE.ID_D,0)=0) OR'
      
        '       (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = RD.REZERVACI' +
        'JA_ID AND HIS_OPOMBE.ID_D = RD.DOLOCILO_ID) OR'
      '       (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = RD.GOST_ID)'
      '     )  and HIS_OPOMBE.PONUDBA = 1'
      '        and HIS_OPOMBE.V_UPORABI = 1'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)')
    Left = 340
    Top = 594
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPonubdaOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      FixedChar = True
      Size = 100
    end
    object sqlPonubdaOpombeKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      Origin = 'KOLICINA'
    end
    object sqlPonubdaOpombeCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
  end
  object sqlVrRez_osn_MsSql_x: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RSD.FIKSNA_CENA,'#39 +
        'N'#39')='#39'D'#39
      
        '                                 then RSD.CENA / coalesce(CS.KOL' +
        'ICINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (DATEPAR' +
        'T(weekday, DATUM.DATUM) in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-RSD.AG_POPUST_ODS' +
        ') / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                     and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                     and CENIK.VRSTA_STORITVE = RSD.VRSTA_STORIT' +
        'VE'
      '                     and CENIK.STORITEV_ID = RSD.STORITEV_ID'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID = RSD.VALUTA_ID'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 148
    Top = 506
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
  object sqlPodaljsajRS_Dnevni_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  RSD.REZERVACIJA_ID,'
      '  RSD.DOLOCILO_ID,'
      '  RSD.ID_PROFIL,'
      '  RSD.OPIS_PROFIL,'
      '  RSD.KOLICINA,'
      '  RSD.POGODBA_ID,'
      '  RSD.VRSTA_STORITVE,'
      '  RSD.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  RSD.VALUTA_ID,'
      '  RSD.AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (DATEPART(weekday, DATUM.DATUM) i' +
        'n (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (DATEPART(weekday, DATUM.DATUM) i' +
        'n (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else RSD.CENA'
      '  end'
      '  )'
      '  * (100-RSD.AG_POPUST_ODS) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI,RSD.CENIK_AI) CENIK_AI,'
      '  RSD.OBLIKA_STORITVE,'
      '  RSD.PLACNIK,'
      '  RSD.OBRAT_ID,'
      '  RSD.NAC_OBR_STORITEV,'
      '  RSD.FIKSNA_CENA,'
      '  RSD.OBROKI,'
      '  RSD.KUHINJA_ID,'
      '  RSD.KUHINJA_ID_K,'
      '  RSD.KUHINJA_ID_V,'
      '  RSD.KOLIKO_Z,'
      '  RSD.KOLIKO_K,'
      '  RSD.KOLIKO_V'
      'from REZERV_STORITVE_DNEVNI RSD'
      '     inner join DATUM on DATUM.DATUM between :DatOd and :DatDo'
      '     inner join CENIK CC on CC.CENIK_AI = RSD.CENIK_AI'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                          and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                          and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                          and CENIK.VRSTA_STORITVE = RSD.VRSTA_S' +
        'TORITVE'
      
        '                          and CENIK.STORITEV_ID = RSD.STORITEV_I' +
        'D'
      
        '     left outer join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesc' +
        'e(CENIK.CENIK_AI,CC.CENIK_AI)'
      
        '                             and CENIK_VR.VALUTA_ID = RSD.VALUTA' +
        '_ID'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,CC.CENIK_AI)'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = coalesce(' +
        'CENIK.CENIK_AI,CC.CENIK_AI) OR PRAZ.OBRAT_ID is null)'
      'WHERE RSD.REZERVACIJA_ID = :Rez_id'
      '  AND RSD.DOLOCILO_ID = :Dol_Id'
      '  AND RSD.DATUM = :DATUM'
      
        '  AND ( ( :VS=0 AND (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_S' +
        'TORITVE = 1) ) OR'
      
        '        ( :VS<>0 AND RSD.VRSTA_STORITVE = :VS AND RSD.STORITEV_I' +
        'D = :S_Id)'
      '      )')
    Left = 204
    Top = 378
    ParamData = <
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATUM'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'S_ID'
        ParamType = ptInput
      end>
  end
  object sqlInsertRS_Dnevni_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into REZERV_STORITVE_DNEVNI'
      '  (REZERVACIJA_ID, DOLOCILO_ID, ID_PROFIL, OPIS_PROFIL,'
      '   KOLICINA, POGODBA_ID, VRSTA_STORITVE, STORITEV_ID, DATUM,'
      '   VALUTA_ID, AG_POPUST_ODS, CENA, CENIK_AI, OBLIKA_STORITVE,'
      '   PLACNIK, OBRAT_ID, NAC_OBR_STORITEV, FIKSNA_CENA, OBROKI,'
      
        '   KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V, KOLIKO_Z, KOLIKO_K, K' +
        'OLIKO_V)'
      'select'
      '  :Rez_id as REZERVACIJA_ID,'
      '  :Dol_Id as DOLOCILO_ID,'
      '  1.0 as ID_PROFIL,'
      '  '#39#39' as OPIS_PROFIL,'
      '  :Oseb as KOLICINA,'
      '  CENIK.POGODBA_ID,'
      '  CENIK.VRSTA_STORITVE,'
      '  CENIK.STORITEV_ID,'
      '  DATUM.DATUM,'
      '  CENIK_VR.VALUTA_ID,'
      '  :Popust as AG_POPUST_ODS,'
      '  (case when coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (DATEPART(weekday, DATUM.DATUM) i' +
        'n (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end) <> 0'
      '       then coalesce(CD.CENA_IZHODNA,'
      
        '                     case when (DATEPART(weekday, DATUM.DATUM) i' +
        'n (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                          then case when CENIK_VR.CENA2=0 then C' +
        'ENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                          else CENIK_VR.CENA / coalesce(CS.KOLIC' +
        'INA,1)'
      '                     end)'
      '       else :Cena'
      '  end'
      '  )'
      '  * (100-:Popust) / 100 as CENA,'
      '  coalesce(CD.CENIK_AI,CENIK.CENIK_AI) CENIK_AI,'
      '  :Oblika as OBLIKA_STORITVE,'
      '  :Plac as PLACNIK,'
      '  :Obrat as OBRAT_ID,'
      '  :Nac_obr as NAC_OBR_STORITEV,'
      '  :Fiks FIKSNA_CENA,'
      '  :Obroki as OBROKI,'
      '  :SM_Z as KUHINJA_ID,'
      '  :SM_K as KUHINJA_ID_K,'
      '  :SM_V as KUHINJA_ID_V,'
      '  :Kol_Z as KOLIKO_Z,'
      '  :Kol_K as KOLIKO_K,'
      '  :Kol_V as KOLIKO_V'
      'from DATUM'
      
        '     inner join CENIK on DATUM.DATUM between CENIK.DAT_VELJ_OD a' +
        'nd CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID=:PogId'
      '                     and CENIK.OBRAT_ID=:ObrId'
      '                     and CENIK.VRSTA_STORITVE=:VS'
      '                     and CENIK.STORITEV_ID=:Sid'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                        and CENIK_VR.VALUTA_ID=:ValId'
      
        '     left outer join CENIK_SEST CS ON CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (TIP_PROSTOR_ID=:TP_Id o' +
        'r TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN 1 ELSE 0 END) ||'
      
        '                             SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN 1 ELSE 0 END) AS OBROKI'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      
        '                     ) OBROKI on OBROKI.CENIK_AI = CENIK.CENIK_A' +
        'I'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=CENIK.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=CENIK.OBRAT_ID)'
      'where DATUM.DATUM between :DatOd and :DatDo')
    Left = 52
    Top = 378
    ParamData = <
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'OSEB'
        ParamType = ptInput
      end
      item
        Name = 'POPUST'
        ParamType = ptInput
      end
      item
        Name = 'CENA'
        ParamType = ptInput
      end
      item
        Name = 'OBLIKA'
        ParamType = ptInput
      end
      item
        Name = 'PLAC'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'NAC_OBR'
        ParamType = ptInput
      end
      item
        Name = 'FIKS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlUpdateRS_Dnevni_MsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE REZERV_STORITVE_DNEVNI SET'
      '                       STORITEV_ID = :Sid'
      '                     , POGODBA_ID = :PogId'
      '                     , CENIK_AI ='
      
        '                               ( select   coalesce(CD.CENIK_AI,C' +
        'ENIK.CENIK_AI)'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join (select CSD' +
        '.CENIK_AI, sum(CSD.KOLICINA*CSV.CENA) CENA'
      
        '                                                        from CEN' +
        'IK_SEST CSD'
      
        '                                                             inn' +
        'er join CENIK_SESTAV_VR CSV on CSV.SES_CENIK_AI = CSD.SES_CENIK_' +
        'AI'
      
        '                                                       where CSD' +
        '.VRSTA_STORITVE>=5'
      
        '                                                      group by C' +
        'SD.CENIK_AI) DS on DS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , CENA ='
      
        '                               ( select   (coalesce(CD.CENA_IZHO' +
        'DNA,case when (DATEPART(weekday, DATUM.DATUM) in (5,6)) OR (PRAZ' +
        '.DATUM is not null)'
      
        '                                                                ' +
        '       then case when CENIK_VR.CENA2=0 then CENIK_VR.CENA else C' +
        'ENIK_VR.CENA2 end / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       else CENIK_VR.CENA / coalesce(CS.KOLICINA,1)'
      
        '                                                                ' +
        '       end)'
      '                                         )'
      
        '                                         * ((100-:PopAg_ods) / 1' +
        '00) as CENA_SIT'
      '                                from DATUM'
      
        '                                     inner join CENIK on DATUM.D' +
        'ATUM between CENIK.DAT_VELJ_OD and CENIK.DAT_VELJ_DO'
      
        '                                                     and CENIK.P' +
        'OGODBA_ID=:PogId'
      
        '                                                     and CENIK.O' +
        'BRAT_ID=:ObrId'
      
        '                                                     and CENIK.V' +
        'RSTA_STORITVE=:VS'
      
        '                                                     and CENIK.S' +
        'TORITEV_ID=:Sid'
      
        '                                     inner join CENIK_VR on CENI' +
        'K_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      
        '                                                        and CENI' +
        'K_VR.VALUTA_ID=:ValId'
      
        '                                     left outer join CENIK_SEST ' +
        'CS on CS.CENIK_AI = CENIK.CENIK_AI'
      
        '                                                                ' +
        '  and CS.VRSTA_STORITVE = 1'
      
        '                                     left outer join CENIK_DNEVN' +
        'I CD on CD.CENIK_ID = CENIK.CENIK_ID'
      
        '                                                                ' +
        '    and CD.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      
        '                                                                ' +
        '    and CD.STORITEV_ID = CENIK.STORITEV_ID'
      
        '                                                                ' +
        '    and CD.VALUTA_ID = CENIK_VR.VALUTA_ID'
      
        '                                                                ' +
        '    and CD.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '    and (TIP_PROSTOR_ID=:TP_Id or TIP_PROSTOR_ID=0)'
      
        '                                     left outer join PRAZNIKI PR' +
        'AZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                                                ' +
        '  and coalesce(PRAZ.OBRACUN_ODBITKA,0) = 1'
      
        '                                                                ' +
        '  and (PRAZ.OBRAT_ID = CENIK.OBRAT_ID OR PRAZ.OBRAT_ID is null)'
      
        '                                where DATUM.DATUM = REZERV_STORI' +
        'TVE_DNEVNI.DATUM'
      '                                )'
      '                     , OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      '                     , KOLIKO_Z = :Kol_Z'
      '                     , KOLIKO_K = :Kol_K'
      '                     , KOLIKO_V = :Kol_V'
      'WHERE REZERVACIJA_ID = :Rez_id'
      '  AND DOLOCILO_ID = :Dol_Id'
      '  AND VRSTA_STORITVE = 3'
      '  AND DATUM between :DatOd and :DatDo')
    Left = 360
    Top = 378
    ParamData = <
      item
        Name = 'SID'
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        ParamType = ptInput
      end
      item
        Name = 'VS'
        ParamType = ptInput
      end
      item
        Name = 'VALID'
        ParamType = ptInput
      end
      item
        Name = 'TP_ID'
        ParamType = ptInput
      end
      item
        Name = 'POPAG_ODS'
        ParamType = ptInput
      end
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlPonubdaRez_MsSql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      '       R.DATUM_ZAC, R.DATUM_KON, CAST(R.DNI AS FLOAT) AS DNI,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, CAST((RD.DATUM_KON-RD.DATUM_Z' +
        'AC) AS FLOAT) as DNI,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, coales' +
        'ce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0)   ' +
        'POP_ZNES_1,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, coales' +
        'ce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1,0) ' +
        'POP_ZNES_2,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, coales' +
        'ce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2,0) ' +
        'POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE,'
      '       RSD.STORITEV_ID,'
      '       RSD.POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.DATUM = DATUM.' +
        'DATUM'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      'select VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(DNI AS FLOAT) AS DNI,'
      '       sum(OSEB) OSEB,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0 ' +
        'or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 else CE' +
        'NA * ((100-POP_PROC_1) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' else CENA * ((100-POP_PROC_1) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 else CE' +
        'NA * ((100-POP_PROC_2) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' else CENA * ((100-POP_PROC_2) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end'
      'union all'
      'select DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 else CE' +
        'NA * ((100-POP_PROC_3) / 100) end) / count(KOLICINA), 5) as CENA' +
        ','
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' else CENA * ((100-POP_PROC_3) / 100) end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end'
      ') S'
      'group by VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '         DNI, CENA'
      'order by VRSTA_STORITVE, STORITEV_ID, CENA desc')
    Left = 444
    Top = 442
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
  object sqlPonubdaRez_html_MsSql: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with OSN as'
      '('
      'select R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      
        '       R.DATUM_ZAC, R.DATUM_KON, CAST(R.DNI AS FLOAT) AS DNI, R.' +
        'DATUM_OD, R.DATUM_DO,'
      '       R.OBRAT_ID, R.TIP_PROSTOR_ID,'
      '       R.KOLIKO_SOB, R.KOLIKO_OSEB, R.KOL_ODRASLI,'
      '       R.KOL_OTROK_1, R.POP_ID_1, R.POP_PROC_1, R.POP_ZNES_1,'
      '       R.KOL_OTROK_2, R.POP_ID_2, R.POP_PROC_2, R.POP_ZNES_2,'
      '       R.KOL_OTROK_3, R.POP_ID_3, R.POP_PROC_3, R.POP_ZNES_3,'
      '       R.POPUST_CENE,'
      '       R.VRSTA_STORITVE, R.STORITEV_ID, R.POGODBA_ID,'
      '       R.KOLICINA,'
      '       R.CENA,'
      '       coalesce(STORITEV.CENA_NA_SOBO,0) CENA_NA_SOBO'
      'from'
      '('
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, CAST((RD.DATUM_KON-RD.DATUM_Z' +
        'AC) AS FLOAT) as DNI,'
      '       RSD.DATUM DATUM_OD,'
      
        '       case when RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STORI' +
        'TVE = 1'
      '            then CAST(CAST(RSD.DATUM AS DATE) AS DATETIME)+1'
      '            else RSD.DATUM end DATUM_DO,'
      '       RD.OBRAT_ID, RD.TIP_PROSTORA TIP_PROSTOR_ID,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK,0)   else 0 end KOL_OTROK_1, RD.POPUST_ID   POP_ID_1, coales' +
        'ce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.POPUST_ZNES,0)   ' +
        'POP_ZNES_1,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_1,0) else 0 end KOL_OTROK_2, RD.POPUST_ID_1 POP_ID_2, coales' +
        'ce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.POPUST_ZNES_1,0) ' +
        'POP_ZNES_2,'
      
        '       case when RSD.VRSTA_STORITVE=3 then coalesce(RD.KOLIKO_OT' +
        'ROK_2,0) else 0 end KOL_OTROK_3, RD.POPUST_ID_2 POP_ID_3, coales' +
        'ce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.POPUST_ZNES_2,0) ' +
        'POP_ZNES_3,'
      '       RSD.AG_POPUST_ODS Popust_cene,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      '       coalesce(RSD.CENA, 0) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.DATUM = DATUM.' +
        'DATUM'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ') R'
      
        '  inner join STORITEV on R.VRSTA_STORITVE = STORITEV.VRSTA_STORI' +
        'TVE'
      '                     and R.STORITEV_ID = STORITEV.STORITEV_ID'
      'where KOLICINA<>0'
      ')'
      'select OBRAT_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       CAST(DATUM_OD AS DATETIME) AS DATUM_OD, DATUM_DO,'
      '       CAST(DNI AS FLOAT) AS DNI,'
      '       sum(OSEB) OSEB,'
      '       POPUST, POPUST_proc,'
      '       CENA,'
      '       sum(VRED) VRED'
      'from ('
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      'where KOL_ODRASLI > 0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and KOL_OTROK_1 = 0 and KOL_OTROK_2 = 0 an' +
        'd KOL_OTROK_3 = 0 and KOLICINA > 0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICINA' +
        ' end OSEB,'
      '       0.0 as POPUST,'
      '       0.0 as POPUST_PROC,'
      '       POPUST_CENE,'
      '       round(sum(CENA) / count(KOLICINA), 5) as CENA,'
      '       sum(case when VRSTA_STORITVE=3 AND CENA_NA_SOBO=1'
      '                then KOLIKO_SOB * CENA'
      
        '                else case when VRSTA_STORITVE=3 then KOL_ODRASLI' +
        ' else KOLICINA end * CENA end) as VRED'
      'from OSN'
      
        'where KOL_ODRASLI = 0 and (KOL_OTROK_1 <> 0 or KOL_OTROK_2 <> 0 ' +
        'or KOL_OTROK_3 <> 0) and CENA_NA_SOBO=1'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_ODRASLI else KOLICI' +
        'NA end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_1<>0 then POP_ZNES_1 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_1 * case when POP_ZNES_1<>0 then POP_ZNES_1' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_1) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_1 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_1<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_2<>0 then POP_ZNES_2 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_2 * case when POP_ZNES_2<>0 then POP_ZNES_2' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_2) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_2 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_2<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      
        '       round(sum(case when POP_ZNES_3<>0 then POP_ZNES_3 when CE' +
        'NA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else 0 end) ' +
        '/ count(KOLICINA), 5) as CENA,'
      
        '       sum(KOL_OTROK_3 * case when POP_ZNES_3<>0 then POP_ZNES_3' +
        ' when CENA_NA_SOBO = 0 then CENA * ((100-POP_PROC_3) / 100) else' +
        ' 0 end) as VRED'
      'from OSN'
      
        'where KOL_OTROK_3 > 0 and ((CENA_NA_SOBO=1 and POP_ZNES_3<>0) or' +
        ' (CENA_NA_SOBO=0))'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_1 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_1 > 0 and CENA_NA_SOBO=1 and POP_ZNES_1=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_1 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_1<>0 and POP_ZNES_1=0 then POP_PROC_' +
        '1 else 0 end,'
      
        '         case when POP_PROC_1=0 then POP_ZNES_1 else POP_PROC_1 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_2 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_2 > 0 and CENA_NA_SOBO=1 and POP_ZNES_2=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_2 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_2<>0 and POP_ZNES_2=0 then POP_PROC_' +
        '2 else 0 end,'
      
        '         case when POP_PROC_2=0 then POP_ZNES_2 else POP_PROC_2 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      'union all'
      'select OBRAT_ID, DOLOCILO_ID,'
      '       VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      '       min(DATUM_OD) DATUM_OD, max(DATUM_DO) DATUM_DO,'
      '       CAST(count(KOLICINA) AS FLOAT) AS DNI,'
      
        '       case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICINA' +
        ' end OSEB,'
      
        '       case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_3 ' +
        'else 0 end POPUST,'
      
        '       case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 en' +
        'd as POPUST_PROC,'
      '       POPUST_CENE,'
      '       0.0 as CENA,'
      '       0.0 as VRED'
      'from OSN'
      'where KOL_OTROK_3 > 0 and CENA_NA_SOBO=1 and POP_ZNES_3=0'
      'group by OBRAT_ID, DOLOCILO_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         case when VRSTA_STORITVE=3 then KOL_OTROK_3 else KOLICI' +
        'NA end,'
      
        '         case when POP_PROC_3<>0 and POP_ZNES_3=0 then POP_PROC_' +
        '3 else 0 end,'
      
        '         case when POP_PROC_3=0 then POP_ZNES_3 else POP_PROC_3 ' +
        'end,'
      '         POPUST_CENE,'
      '         CENA, DATUM_OD'
      ') S'
      'group by OBRAT_ID,'
      '         VRSTA_STORITVE, STORITEV_ID, POGODBA_ID,'
      
        '         DATUM_OD, DATUM_DO, DNI, POPUST, POPUST_PROC, POPUST_CE' +
        'NE, CENA'
      
        'order by OBRAT_ID, VRSTA_STORITVE, STORITEV_ID, POPUST_PROC, POP' +
        'UST_CENE, DATUM_OD, CENA desc')
    Left = 444
    Top = 490
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
  object sqlUpdateRS_samo_kuh: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'UPDATE REZERV_STORITVE_DNEVNI SET'
      '                       OBROKI = :Obroki'
      '                     , KUHINJA_ID = :SM_Z'
      '                     , KUHINJA_ID_K = :SM_K'
      '                     , KUHINJA_ID_V = :SM_V'
      '                     , KOLICINA = :Kolicina'
      '                     , KOLIKO_Z = :Kol_Z'
      '                     , KOLIKO_K = :Kol_K'
      '                     , KOLIKO_V = :Kol_V'
      'WHERE REZERVACIJA_ID = :Rez_id'
      '  AND DOLOCILO_ID = :Dol_Id'
      '  AND VRSTA_STORITVE = 3'
      '  AND DATUM between :DatOd and :DatDo')
    Left = 448
    Top = 314
    ParamData = <
      item
        Name = 'OBROKI'
        ParamType = ptInput
      end
      item
        Name = 'SM_Z'
        ParamType = ptInput
      end
      item
        Name = 'SM_K'
        ParamType = ptInput
      end
      item
        Name = 'SM_V'
        ParamType = ptInput
      end
      item
        Name = 'KOLICINA'
        ParamType = ptInput
      end
      item
        Name = 'KOL_Z'
        ParamType = ptInput
      end
      item
        Name = 'KOL_K'
        ParamType = ptInput
      end
      item
        Name = 'KOL_V'
        ParamType = ptInput
      end
      item
        Name = 'REZ_ID'
        ParamType = ptInput
      end
      item
        Name = 'DOL_ID'
        ParamType = ptInput
      end
      item
        Name = 'DATOD'
        ParamType = ptInput
      end
      item
        Name = 'DATDO'
        ParamType = ptInput
      end>
  end
  object sqlVrRez_osn_x: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      
        '       RD.DATUM_ZAC, RD.DATUM_KON, RD.DATUM_KON-RD.DATUM_ZAC as ' +
        'DNI,'
      '       RD.KOLIKO_SOB, RD.KOLIKO_OSEB,'
      '       RD.KOLIKO_OSEB - coalesce(RD.KOLIKO_OTROK,0)'
      '                      - coalesce(RD.KOLIKO_OTROK_1,0)'
      
        '                      - coalesce(RD.KOLIKO_OTROK_2,0) KOL_ODRASL' +
        'I,'
      
        '       coalesce(RD.KOLIKO_OTROK,0)   KOL_OTROK_1, RD.POPUST_ID  ' +
        ' POP_ID_1, coalesce(RD.POPUST_PROC,0)   POP_PROC_1, coalesce(RD.' +
        'POPUST_ZNES,0)   POP_ZNES_1,'
      
        '       coalesce(RD.KOLIKO_OTROK_1,0) KOL_OTROK_2, RD.POPUST_ID_1' +
        ' POP_ID_2, coalesce(RD.POPUST_PROC_1,0) POP_PROC_2, coalesce(RD.' +
        'POPUST_ZNES_1,0) POP_ZNES_2,'
      
        '       coalesce(RD.KOLIKO_OTROK_2,0) KOL_OTROK_3, RD.POPUST_ID_2' +
        ' POP_ID_3, coalesce(RD.POPUST_PROC_2,0) POP_PROC_3, coalesce(RD.' +
        'POPUST_ZNES_2,0) POP_ZNES_3,'
      '       RSD.VRSTA_STORITVE VRSTA_STORITVE,'
      '       RSD.STORITEV_ID STORITEV_ID,'
      '       RSD.POGODBA_ID POGODBA_ID,'
      
        '       case when (RSD.VRSTA_STORITVE in (3,4) OR RSD.OBLIKA_STOR' +
        'ITVE=1) and DATUM.DATUM between RD.DATUM_ZAC and RD.DATUM_KON-1'
      '            then RSD.KOLICINA'
      
        '            else case when DATUM.DATUM=RSD.DATUM then RSD.KOLICI' +
        'NA else 0 end'
      '       end KOLICINA,'
      
        '         coalesce(RSD.CENA, case when coalesce(RSD.FIKSNA_CENA,'#39 +
        'N'#39')='#39'D'#39
      
        '                                 then RSD.CENA / coalesce(CS.KOL' +
        'ICINA,1)'
      '                                 else (coalesce(CD.CENA_IZHODNA,'
      
        '                                              case when (mod(to_' +
        'char(DATUM.DATUM, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not n' +
        'ull)'
      
        '                                                   then case whe' +
        'n CENIK_VR.CENA2=0 then CENIK_VR.CENA else CENIK_VR.CENA2 end / ' +
        'coalesce(CS.KOLICINA,1)'
      
        '                                                   else CENIK_VR' +
        '.CENA / coalesce(CS.KOLICINA,1)'
      '                                                   end)'
      '                                       )'
      
        '                                       * ((100-RSD.AG_POPUST_ODS' +
        ') / 100)'
      '                                 end) as CENA'
      'from REZERV_DOLOCILA RD'
      
        '     inner join DATUM on DATUM.DATUM between RD.DATUM_ZAC and RD' +
        '.DATUM_KON'
      
        '     left outer join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACI' +
        'JA_ID = RD.REZERVACIJA_ID'
      
        '                                               and RSD.DOLOCILO_' +
        'ID = RD.DOLOCILO_ID'
      
        '                                               and RSD.DATUM = D' +
        'ATUM.DATUM'
      
        '     left outer join CENIK on DATUM.DATUM between CENIK.DAT_VELJ' +
        '_OD and CENIK.DAT_VELJ_DO'
      '                     and CENIK.POGODBA_ID = RSD.POGODBA_ID'
      '                     and CENIK.OBRAT_ID = RSD.OBRAT_ID'
      
        '                     and CENIK.VRSTA_STORITVE = RSD.VRSTA_STORIT' +
        'VE'
      '                     and CENIK.STORITEV_ID = RSD.STORITEV_ID'
      
        '     inner join CENIK_VR on CENIK_VR.SES_CENIK_AI = coalesce(CEN' +
        'IK.CENIK_AI,RSD.CENIK_AI)'
      '                        and CENIK_VR.VALUTA_ID = RSD.VALUTA_ID'
      
        '     left outer join CENIK_SEST CS on CS.CENIK_AI = CENIK.CENIK_' +
        'AI'
      '                                  and CS.VRSTA_STORITVE = 1'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DATUM.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=RD.TI' +
        'P_PROSTORA or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DATUM.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      'where RD.REZERVACIJA_ID = :RezId'
      '  and (RD.DOLOCILO_ID = :DolId OR 0 = :DolId)'
      '  and (RD.VERZIJA = :Verzija or '#39'*'#39' = :Verzija)'
      '  and coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39)
    Left = 204
    Top = 450
    ParamData = <
      item
        Name = 'REZID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOLID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VERZIJA'
        ParamType = ptInput
      end>
  end
end
