inherited dmDolocila: TdmDolocila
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
    Left = 58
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
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Zadnja sprememba'
      Size = 30
      Calculated = True
    end
    object tblDolocilaFizicnaSoba: TIntegerField [33]
      FieldKind = fkCalculated
      FieldName = 'FizicnaSoba'
      Calculated = True
    end
    inherited tblDolocilaDRZAVA_ID: TFloatField [34]
    end
    object tblDolocilaNazivtipagosta: TStringField [35]
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Naziv tipa gosta'
      Size = 30
      Calculated = True
    end
    object tblDolocilaNazivtipaprograma: TStringField [36]
      FieldKind = fkCalculated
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
      FieldKind = fkCalculated
      FieldName = 'Obrat'
      Calculated = True
    end
    object tblDolocilaNazivtipaprostora: TStringField [44]
      FieldKind = fkCalculated
      FieldName = 'Naziv tipa prostora'
      Calculated = True
    end
    object tblDolocilatpN: TStringField [45]
      FieldKind = fkLookup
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
      FieldKind = fkCalculated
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
    Left = 206
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'REZERVACIJA'
        ParamType = ptUnknown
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
    Left = 142
    Top = 70
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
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
    Left = 220
    Top = 98
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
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
    ConnectionName = 'DBRECEPC'
    MasterSource = dsDolocila
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select REZERVACIJA_ID, DOLOCILO_ID, OPOMBA2, OPOMBA_G, OPOMBA_Z2'
      'from REZERV_DOLOCILA'
      'where REZERVACIJA_ID = :REZERVACIJA_ID'
      '  and DOLOCILO_ID = :DOLOCILO_ID ')
    Left = 58
    Top = 130
    ParamData = <
      item
        DataType = ftFloat
        Name = 'REZERVACIJA_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'DOLOCILO_ID'
        ParamType = ptUnknown
      end>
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
      'select CENIK.CENIK_AI,To_date(:Dat_od) as dat_velj_od'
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
    Left = 154
    Top = 146
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Dni'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Dni'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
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
    Left = 208
    Top = 162
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Dni'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Dni'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Pog'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrsta'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Stor'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_od'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'Dat_do'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Val'
        ParamType = ptUnknown
      end>
    object FloatField3: TFloatField
      FieldName = 'VREDNOST'
    end
    object FloatField4: TFloatField
      FieldName = 'CENA'
    end
  end
end
