object Datamenjalnica: TDatamenjalnica
  Left = 686
  Top = 126
  Height = 296
  Width = 354
  object menjlist: TwwTable
    OnCalcFields = menjlistCalcFields
    ConnectionName = 'RECEPCIJA'
    TableName = 'menjlist.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 10
    Top = 10
    object menjlistMenjlist_id: TFloatField
      FieldName = 'Menjlist_id'
    end
    object menjlistBLAG_DNEVNIK_ID: TFloatField
      FieldName = 'BLAG_DNEVNIK_ID'
    end
    object menjlistDatum: TDateTimeField
      FieldName = 'Datum'
    end
    object menjlistVrsta_prometa_id: TFloatField
      FieldName = 'Vrsta_prometa_id'
    end
    object menjlistStrm_mesto_id: TFloatField
      FieldName = 'Strm_mesto_id'
    end
    object menjlistPotlist: TStringField
      FieldName = 'Potlist'
    end
    object menjlistImepriimek: TStringField
      FieldName = 'Imepriimek'
      Size = 30
    end
    object menjlistDrzava_id: TFloatField
      FieldName = 'Drzava_id'
    end
    object menjlistOseba_id: TFloatField
      FieldName = 'Oseba_id'
    end
    object menjlistBRUTOSIT: TFloatField
      Calculated = True
      FieldName = 'BRUTOSIT'
    end
    object menjlistNETOSIT: TFloatField
      Calculated = True
      FieldName = 'NETOSIT'
    end
    object menjlistPROVIZIJA: TFloatField
      Calculated = True
      FieldName = 'PROVIZIJA'
    end
  end
  object blagdnevnik: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'BLAG_DNEVNIK_ID'
    MasterFields = 'BLAG_DNEVNIK_ID'
    MasterSource = wwsmenjlist
    TableName = 'MENJ_BLAGDNEVNIK.DB'
    ControlType.Strings = (
      'VALUTA_ID;CustomEdit;wwLookupvaluta')
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 60
    Top = 10
    object blagdnevnikVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
    end
    object blagdnevnikZNESEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ZNESEK'
    end
    object blagdnevnikTECAJ: TFloatField
      DisplayWidth = 10
      FieldName = 'TECAJ'
    end
    object blagdnevnikPROVIZIJA: TFloatField
      DisplayWidth = 10
      FieldName = 'PROVIZIJA'
    end
    object blagdnevnikSALDO_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'SALDO_SIT'
    end
    object blagdnevnikSALDO_VALUTE: TFloatField
      DisplayWidth = 10
      FieldName = 'SALDO_VALUTE'
    end
    object blagdnevnikZAC_STANJE_VALUTE: TFloatField
      DisplayWidth = 10
      FieldName = 'ZAC_STANJE_VALUTE'
    end
    object blagdnevnikZAC_STANJE_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'ZAC_STANJE_SIT'
    end
    object blagdnevnikSTATUS: TStringField
      DisplayWidth = 10
      FieldName = 'STATUS'
      Size = 10
    end
    object blagdnevnikBLAG_DNEVNIK_ID: TFloatField
      FieldName = 'BLAG_DNEVNIK_ID'
      Visible = False
    end
    object blagdnevnikDATUM: TDateTimeField
      FieldName = 'DATUM'
      Visible = False
    end
    object blagdnevnikVRSTA_PROMETA_ID: TFloatField
      FieldName = 'VRSTA_PROMETA_ID'
      Visible = False
    end
    object blagdnevnikSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
      Visible = False
    end
    object blagdnevnikMENJLIST_ID: TFloatField
      FieldName = 'MENJLIST_ID'
      Visible = False
    end
    object blagdnevnikOPOMBA_STCEKA: TStringField
      FieldName = 'OPOMBA_STCEKA'
      Visible = False
      Size = 30
    end
    object blagdnevnikPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object blagdnevnikDATUM_OBRACUNA: TDateTimeField
      FieldName = 'DATUM_OBRACUNA'
      Visible = False
    end
    object blagdnevniksaldo_sitpom: TFloatField
      Calculated = True
      FieldName = 'saldo_sitpom'
      Visible = False
    end
  end
  object menjlistpom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'menjlist.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 10
    Top = 90
  end
  object blagdnevpom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'MENJ_BLAGDNEVNIK.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 60
    Top = 90
  end
  object partner: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    TableName = 'partner.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 110
    Top = 10
  end
  object partnerpom: TwwTable
    ConnectionName = 'RECEPCIJA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 110
    Top = 90
  end
  object vrsta_prometa: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    TableName = 'VRSTA_PROMETA.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 160
    Top = 10
    object vrsta_prometaNAZIV: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 30
    end
    object vrsta_prometaSKUPINA_PROMETA_ID: TFloatField
      FieldName = 'SKUPINA_PROMETA_ID'
      Visible = False
    end
    object vrsta_prometaVRSTA_PROMETA_ID: TFloatField
      FieldName = 'VRSTA_PROMETA_ID'
      Visible = False
    end
  end
  object vrstaprompom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'VRSTA_PROMETA.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 160
    Top = 90
  end
  object wwsmenjlist: TwwDataSource
    DataSet = menjlist
    Left = 10
    Top = 50
  end
  object wwsblagdnevink: TwwDataSource
    DataSet = blagdnevnik
    Left = 60
    Top = 50
  end
  object wwspartner: TwwDataSource
    DataSet = partner
    Left = 110
    Top = 50
  end
  object wwsvrstaprometa: TwwDataSource
    DataSet = vrsta_prometa
    Left = 160
    Top = 50
  end
  object tecajnica: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'tecajnica.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 210
    Top = 10
  end
  object tecaj: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    TableName = 'tecaj.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 250
    Top = 10
    object tecajTECAJNICA_ID: TFloatField
      FieldName = 'TECAJNICA_ID'
    end
    object tecajVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tecajEM: TFloatField
      FieldName = 'EM'
    end
    object tecajNAK_TEC_EFE: TFloatField
      FieldName = 'NAK_TEC_EFE'
    end
    object tecajNAK_TEC_CEK: TFloatField
      FieldName = 'NAK_TEC_CEK'
    end
    object tecajSRE_TEC: TFloatField
      FieldName = 'SRE_TEC'
    end
    object tecajPRO_TEC_EFE: TFloatField
      FieldName = 'PRO_TEC_EFE'
    end
    object tecajPRO_TEC_CEK: TFloatField
      FieldName = 'PRO_TEC_CEK'
    end
  end
  object valuta: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'VALUTA_ID'
    TableName = 'valuta.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 290
    Top = 10
  end
  object tecajnicapom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'tecajnica.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 210
    Top = 90
  end
  object tecajpom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'tecaj.db'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 260
    Top = 90
  end
  object valutapom: TwwTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'valuta.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 290
    Top = 90
  end
  object wwstecajnica: TwwDataSource
    DataSet = tecajnica
    Left = 210
    Top = 50
  end
  object wwsvaluta: TwwDataSource
    DataSet = valuta
    Left = 290
    Top = 50
  end
  object wwstecaj: TwwDataSource
    DataSet = tecaj
    Left = 250
    Top = 50
  end
  object osebje: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'OSEBA_ID'
    TableName = 'osebje.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 60
    Top = 140
  end
  object drzava: TwwTable
    Active = True
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'DRZAVA_ID'
    TableName = 'drzava.DB'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 10
    Top = 140
    object drzavaNAZIV: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object drzavaOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object drzavaDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object drzavaJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
      Visible = False
    end
    object drzavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
      Visible = False
    end
  end
end
