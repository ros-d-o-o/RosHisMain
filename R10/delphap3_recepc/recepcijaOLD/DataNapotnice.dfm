object dmNapotnice: TdmNapotnice
  OldCreateOrder = True
  Height = 150
  Width = 215
  object sqlNapotnice: TFDQuery
    BeforeOpen = sqlNapotniceBeforeOpen
    BeforeCancel = sqlNapotniceBeforeCancel
    BeforeDelete = sqlNapotniceBeforeDelete
    OnNewRecord = sqlNapotniceNewRecord
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from NAPOTNICA'
      'where NAPOTNICA_ID=:Napot')
    ValidateWithMask = True
    Left = 48
    Top = 14
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Napot'
        ParamType = ptUnknown
      end>
    object sqlNapotniceNAPOTNICA_ID: TFloatField
      DisplayLabel = 'Zap.'#353't.'
      DisplayWidth = 6
      FieldName = 'NAPOTNICA_ID'

    end
    object sqlNapotniceNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 28
      FieldName = 'NAZIV_OSEBA'

      Size = 50
    end
    object sqlNapotnicePARTNER_ID: TFloatField
      DisplayLabel = 'Partner'
      DisplayWidth = 8
      FieldName = 'PARTNER_ID'

    end
    object sqlNapotniceDAT_PREJEM: TDateTimeField
      DisplayLabel = 'Datum prejema'
      DisplayWidth = 10
      FieldName = 'DAT_PREJEM'

    end
    object sqlNapotniceDAT_IZDAJE: TDateTimeField
      DisplayLabel = 'Datum izdaje'
      DisplayWidth = 10
      FieldName = 'DAT_IZDAJE'

    end
    object sqlNapotniceNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 25
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlNapotnicePOSTA_ID: TStringField
      DisplayLabel = 'Po'#353'ta'
      DisplayWidth = 8
      FieldName = 'POSTA_ID'

      Size = 9
    end
    object sqlNapotniceNAS_POSTA: TStringField
      DisplayLabel = 'Po'#353'ta'
      DisplayWidth = 22
      FieldName = 'NAS_POSTA'

      Size = 30
    end
    object sqlNapotniceOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 40
      FieldName = 'OPOMBA'

      Size = 150
    end
    object sqlNapotniceSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 1
      FieldName = 'STATUS'

      Visible = False
      Size = 1
    end
    object sqlNapotniceGOST_ID: TFloatField
      DisplayLabel = 'Gost'
      DisplayWidth = 10
      FieldName = 'GOST_ID'

      Visible = False
    end
    object sqlNapotniceDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'

      Visible = False
    end
    object sqlNapotniceZZZS_ZDRAV: TStringField
      DisplayLabel = 'Tip zdravljenja'
      DisplayWidth = 1
      FieldName = 'ZZZS_ZDRAV'

      Visible = False
      Size = 1
    end
    object sqlNapotniceSTEVILO_DNI: TStringField
      DisplayLabel = #352'tevilo dni'
      DisplayWidth = 15
      FieldName = 'STEVILO_DNI'

      Visible = False
      Size = 15
    end
    object sqlNapotniceSPOL: TStringField
      DisplayWidth = 1
      FieldName = 'SPOL'

      Visible = False
      Size = 1
    end
    object sqlNapotniceOPIS_ZDRAV: TStringField
      DisplayWidth = 12
      FieldName = 'OPIS_ZDRAV'

      Visible = False
      Size = 12
    end
    object sqlNapotniceSTAT_ZDRAV: TStringField
      DisplayWidth = 1
      FieldName = 'STAT_ZDRAV'

      Visible = False
      Size = 1
    end
    object sqlNapotnicePARTICIPAC: TStringField
      DisplayWidth = 1
      FieldName = 'PARTICIPAC'

      Visible = False
      Size = 1
    end
    object sqlNapotniceDEL_FAKT_1: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_1'

      Visible = False
      Size = 1
    end
    object sqlNapotniceDEL_FAKT_2: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_2'

      Visible = False
      Size = 1
    end
    object sqlNapotniceDEL_FAKT_3: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_3'

      Visible = False
      Size = 1
    end
    object sqlNapotniceKONC_FAKT: TStringField
      DisplayWidth = 1
      FieldName = 'KONC_FAKT'

      Visible = False
      Size = 1
    end
    object sqlNapotniceDAT_VELJAV: TDateTimeField
      FieldName = 'DAT_VELJAV'

    end
    object sqlNapotniceSTANDARD: TStringField
      FieldName = 'STANDARD'

      Size = 3
    end
    object sqlNapotniceDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'

    end
    object sqlNapotniceAMBULANTA: TStringField
      FieldName = 'AMBULANTA'

      Size = 100
    end
    object sqlNapotniceOCE_STRM_ID: TFloatField
      FieldName = 'OCE_STRM_ID'

    end
  end
  object dsNapotnice: TwwDataSource
    DataSet = sqlNapotnice
    Left = 46
    Top = 68
  end
  object sqlNapot_lista: TFDQuery
    OnCalcFields = sqlNapot_listaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from NAPOTNICA')
    ValidateWithMask = True
    Left = 148
    Top = 18
    object sqlNapot_listaNAPOTNICA_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zap.'#353't.'
      DisplayWidth = 6
      FieldName = 'NAPOTNICA_ID'

    end
    object sqlNapot_listaStatusNapot: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'StatusNapot'
      Calculated = True
    end
    object sqlNapot_listaRezervacija: TStringField
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Rezervacija'
      Calculated = True
    end
    object sqlNapot_listaNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 28
      FieldName = 'NAZIV_OSEBA'

      Size = 50
    end
    object sqlNapot_listaPARTNER_ID: TFloatField
      DisplayLabel = 'Partner'
      DisplayWidth = 8
      FieldName = 'PARTNER_ID'

    end
    object sqlNapot_listaNazivPartner: TStringField
      DisplayLabel = 'Naziv partnerja'
      DisplayWidth = 22
      FieldKind = fkCalculated
      FieldName = 'NazivPartner'
      Calculated = True
    end
    object sqlNapot_listaDAT_PREJEM: TDateTimeField
      DisplayLabel = 'Datum prejema'
      DisplayWidth = 10
      FieldName = 'DAT_PREJEM'

    end
    object sqlNapot_listaDAT_IZDAJE: TDateTimeField
      DisplayLabel = 'Datum izdaje'
      DisplayWidth = 10
      FieldName = 'DAT_IZDAJE'

    end
    object sqlNapot_listaDAT_VELJAV: TDateTimeField
      DisplayLabel = 'Datum veljavnosti'
      FieldName = 'DAT_VELJAV'

    end
    object sqlNapot_listaNAS_ULICA: TStringField
      DisplayLabel = 'Naslov'
      DisplayWidth = 25
      FieldName = 'NAS_ULICA'

      Size = 30
    end
    object sqlNapot_listaPOSTA_ID: TStringField
      DisplayLabel = 'Po'#353'ta'
      DisplayWidth = 8
      FieldName = 'POSTA_ID'

      Size = 9
    end
    object sqlNapot_listaNAS_POSTA: TStringField
      DisplayLabel = 'Po'#353'ta'
      DisplayWidth = 22
      FieldName = 'NAS_POSTA'

      Size = 30
    end
    object sqlNapot_listaOznakaDrz: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'OznakaDrz'
      Calculated = True
    end
    object sqlNapot_listaTipZdrav: TStringField
      DisplayLabel = 'Tip zdravljenja'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'TipZdrav'
      Calculated = True
    end
    object sqlNapot_listaNazivStandard: TStringField
      DisplayLabel = 'Standard'
      FieldKind = fkCalculated
      FieldName = 'NazivStandard'
      Calculated = True
    end
    object sqlNapot_listaOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 40
      FieldName = 'OPOMBA'

      Size = 150
    end
    object sqlNapot_listaSTATUS: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 1
      FieldName = 'STATUS'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaGOST_ID: TFloatField
      DisplayLabel = 'Gost'
      DisplayWidth = 10
      FieldName = 'GOST_ID'

      Visible = False
    end
    object sqlNapot_listaDRZAVA_ID: TFloatField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'

      Visible = False
    end
    object sqlNapot_listaZZZS_ZDRAV: TStringField
      DisplayLabel = 'Tip zdravljenja'
      DisplayWidth = 1
      FieldName = 'ZZZS_ZDRAV'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaSTEVILO_DNI: TStringField
      DisplayLabel = #352'tevilo dni'
      DisplayWidth = 15
      FieldName = 'STEVILO_DNI'

      Visible = False
      Size = 15
    end
    object sqlNapot_listaSPOL: TStringField
      DisplayWidth = 1
      FieldName = 'SPOL'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaOPIS_ZDRAV: TStringField
      DisplayWidth = 12
      FieldName = 'OPIS_ZDRAV'

      Visible = False
      Size = 12
    end
    object sqlNapot_listaSTAT_ZDRAV: TStringField
      DisplayWidth = 1
      FieldName = 'STAT_ZDRAV'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaPARTICIPAC: TStringField
      DisplayWidth = 1
      FieldName = 'PARTICIPAC'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaDEL_FAKT_1: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_1'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaDEL_FAKT_2: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_2'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaDEL_FAKT_3: TStringField
      DisplayWidth = 1
      FieldName = 'DEL_FAKT_3'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaSTANDARD: TStringField
      FieldName = 'STANDARD'

      Visible = False
      Size = 3
    end
    object sqlNapot_listaDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'

    end
    object sqlNapot_listaKONC_FAKT: TStringField
      DisplayWidth = 1
      FieldName = 'KONC_FAKT'

      Visible = False
      Size = 1
    end
    object sqlNapot_listaAMBULANTA: TStringField
      FieldName = 'AMBULANTA'

      Size = 100
    end
    object sqlNapot_listaOCE_STRM_ID: TFloatField
      FieldName = 'OCE_STRM_ID'

    end
  end
  object dsNapot_lista: TwwDataSource
    DataSet = sqlNapot_lista
    Left = 146
    Top = 66
  end
end
