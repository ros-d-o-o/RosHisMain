object dmBelezke: TdmBelezke
  OnCreate = dmBelezkeCreate
  Height = 437
  Width = 217
  object sqlBujenje: TFDQuery
    BeforeEdit = sqlBujenjeBeforeEdit
    AfterPost = sqlBujenjeAfterPost
    BeforeDelete = sqlBujenjeBeforeDelete
    OnCalcFields = sqlBujenjeCalcFields
    OnNewRecord = sqlBujenjeNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'BUJENJE_AI'
    SQL.Strings = (
      'select * from BUJENJE'
      'where OBRAT_ID=:Obr AND'
      '      DATUM_URA>=:OdDat AND'
      '      DATUM_URA<=:DoDat'
      'order by OBRAT_ID,DATUM_URA,PROSTOR_ID')
    Left = 38
    Top = 16
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 35947d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 35976d
      end>
    object sqlBujenjeBUJENJE_AI: TFloatField
      FieldName = 'BUJENJE_AI'
    end
    object sqlBujenjeOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlBujenjePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlBujenjePROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlBujenjeDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlBujenjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlBujenjeSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlBujenjePRENOS: TStringField
      FieldName = 'PRENOS'
      Size = 1
    end
    object sqlBujenjeImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlBujenjeOpisStatus: TStringField
      DisplayLabel = 'Opis statusa'
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Size = 40
      Calculated = True
    end
  end
  object dsBujenje: TDataSource
    DataSet = sqlBujenje
    Left = 104
    Top = 16
  end
  object sqlPozabljeni: TFDQuery
    OnCalcFields = sqlPozabljeniCalcFields
    OnNewRecord = sqlPozabljeniNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'POZABLJENI_AI'
    SQL.Strings = (
      'select * from POZABLJENI'
      'where OBRAT_ID=:Obr AND'
      '      DATUM_URA>=:OdDat AND'
      '      DATUM_URA<=:DoDat'
      'order by OBRAT_ID,IMEGOSTA')
    Left = 40
    Top = 88
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
    object sqlPozabljeniPOZABLJENI_AI: TFloatField
      FieldName = 'POZABLJENI_AI'
    end
    object sqlPozabljeniOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPozabljeniIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 40
    end
    object sqlPozabljeniPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlPozabljeniDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlPozabljeniSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPozabljeniOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 40
    end
    object sqlPozabljeniOPIS: TStringField
      FieldName = 'OPIS'
      Size = 150
    end
    object sqlPozabljeniIMEDVIGNIL: TStringField
      FieldName = 'IMEDVIGNIL'
      Size = 40
    end
    object sqlPozabljeniOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlPozabljeniOpisStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
    object sqlPozabljeniVpisal: TStringField
      FieldKind = fkCalculated
      FieldName = 'Vpisal'
      Calculated = True
    end
    object sqlPozabljeniGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlPozabljeniIMEIZDAL: TStringField
      FieldName = 'IMEIZDAL'
      Size = 40
    end
    object sqlPozabljeniDATUMIZDAL: TDateTimeField
      FieldName = 'DATUMIZDAL'
    end
  end
  object dsPozabljeni: TDataSource
    DataSet = sqlPozabljeni
    Left = 108
    Top = 88
  end
  object sqlSporocila: TFDQuery
    OnCalcFields = sqlSporocilaCalcFields
    OnNewRecord = sqlSporocilaNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'SPOROCILA_AI'
    SQL.Strings = (
      'select * from SPOROCILA'
      'where OBRAT_ID=:Obr'
      'order by OBRAT_ID,IMEGOSTA')
    Left = 40
    Top = 152
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1
      end>
    object sqlSporocilaSPOROCILA_AI: TFloatField
      FieldName = 'SPOROCILA_AI'
    end
    object sqlSporocilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlSporocilaIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 40
    end
    object sqlSporocilaPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlSporocilaDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlSporocilaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlSporocilaOPIS: TStringField
      FieldName = 'OPIS'
      Size = 150
    end
    object sqlSporocilaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlSporocilaOpisStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
    object sqlSporocilaVpisal: TStringField
      FieldKind = fkCalculated
      FieldName = 'Vpisal'
      Calculated = True
    end
  end
  object dsSporocila: TDataSource
    DataSet = sqlSporocila
    Left = 108
    Top = 152
  end
  object sqlDepo: TFDQuery
    OnCalcFields = sqlDepoCalcFields
    OnNewRecord = sqlDepoNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'DEPO_AI'
    SQL.Strings = (
      'select * from DEPO'
      'where OBRAT_ID=:Obr'
      'order by OBRAT_ID,IMEGOSTA')
    Left = 40
    Top = 208
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1
      end>
    object sqlDepoDEPO_AI: TFloatField
      FieldName = 'DEPO_AI'
    end
    object sqlDepoOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlDepoIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 40
    end
    object sqlDepoPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PROSTOR_ID'
    end
    object sqlDepoDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlDepoSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlDepoOPIS: TStringField
      FieldName = 'OPIS'
      Size = 150
    end
    object sqlDepoOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object StringField4: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
  end
  object dmDepo: TDataSource
    DataSet = sqlDepo
    Left = 112
    Top = 208
  end
  object sqlSporocPYTV: TFDQuery
    OnCalcFields = sqlSporocPYTVCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID, PROSTOR_ID, IMEGOSTA,'
      '       DATUM_URA, DAT_PRI, SPOROCILO, PRIJAVLJEN'
      'from TELPRIJ'
      'where (OPERACIJA = 21 OR OPERACIJA = 210)'
      '  and SPOROCILO is not null'
      '  and OBRAT_ID=:Obr'
      '  and DATUM_URA>=:OdDat'
      '  and DATUM_URA<=:DoDat'
      ''
      '')
    Left = 38
    Top = 270
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
    object sqlSporocPYTVOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlSporocPYTVPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSporocPYTVIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlSporocPYTVDATUM_URA: TDateTimeField
      FieldName = 'DATUM_URA'
    end
    object sqlSporocPYTVDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlSporocPYTVSPOROCILO: TStringField
      FieldName = 'SPOROCILO'
      Size = 200
    end
    object sqlSporocPYTVPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 2
    end
    object sqlSporocPYTVOpisStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
  end
  object dsSporocPYTV: TDataSource
    DataSet = sqlSporocPYTV
    Left = 114
    Top = 270
  end
  object sqlNapakeSob: TFDQuery
    BeforePost = sqlNapakeSobBeforePost
    BeforeDelete = sqlNapakeSobBeforeDelete
    OnCalcFields = sqlNapakeSobCalcFields
    OnNewRecord = sqlNapakeSobNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.KeyFields = 'OBRAT_ID;PROSTOR_ID;DATUM_VPISA'
    SQL.Strings = (
      
        'select OBRAT_ID, PROSTOR_ID, DATUM_VPISA, NAPAKA_ID, OSEBA_ID_VP' +
        'ISA, STATUS,'
      '       DATUM_ZAC, OSEBA_ID_ZAC, DATUM_KON, OSEBA_ID_KON, OPOMBA'
      'from PROSTOR_NAPAKA')
    Left = 34
    Top = 330
    object sqlNapakeSobPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      DisplayWidth = 6
      FieldName = 'PROSTOR_ID'
    end
    object sqlNapakeSobNazivNapake: TStringField
      DisplayLabel = 'Napaka'
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'NazivNapake'
      Size = 40
      Calculated = True
    end
    object sqlNapakeSobDATUM_VPISA: TDateTimeField
      DisplayLabel = 'Datum vpisa'
      DisplayWidth = 18
      FieldName = 'DATUM_VPISA'
    end
    object sqlNapakeSobNazivOsebaVpis: TStringField
      DisplayLabel = 'Vpisal'
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'NazivOsebaVpis'
      Size = 30
      Calculated = True
    end
    object sqlNapakeSobOpisStatus: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'OpisStatus'
      Calculated = True
    end
    object sqlNapakeSobDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Datum re'#353'evanja'
      DisplayWidth = 14
      FieldName = 'DATUM_ZAC'
    end
    object sqlNapakeSobNazivOsebaZac: TStringField
      DisplayLabel = 'Oseba'
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'NazivOsebaZac'
      Size = 30
      Calculated = True
    end
    object sqlNapakeSobDATUM_KON: TDateTimeField
      DisplayLabel = 'Datum zaklju'#269'ka'
      DisplayWidth = 14
      FieldName = 'DATUM_KON'
    end
    object sqlNapakeSobNazivOsebaKon: TStringField
      DisplayLabel = 'Oseba'
      DisplayWidth = 25
      FieldKind = fkCalculated
      FieldName = 'NazivOsebaKon'
      Size = 30
      Calculated = True
    end
    object sqlNapakeSobOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 255
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlNapakeSobOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlNapakeSobNAPAKA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'NAPAKA_ID'
      Visible = False
    end
    object sqlNapakeSobOSEBA_ID_VPISA: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID_VPISA'
      Visible = False
    end
    object sqlNapakeSobSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 1
      FieldName = 'STATUS'
      Visible = False
      Size = 1
    end
    object sqlNapakeSobOSEBA_ID_ZAC: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID_ZAC'
      Visible = False
    end
    object sqlNapakeSobOSEBA_ID_KON: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID_KON'
      Visible = False
    end
  end
  object dsNapakeSob: TwwDataSource
    DataSet = sqlNapakeSob
    Left = 122
    Top = 330
  end
end
