inherited dmOpombe: TdmOpombe
  Height = 372
  Width = 588
  object sqlIzvorOpombe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select IZVOR_ID, NAZIV from HIS_IZVOR_OPOMBE where 0=0')
    Left = 38
    Top = 18
    object sqlIzvorOpombeIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
    end
    object sqlIzvorOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object sqlTipOpombe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TIP_ID,NAZIV from HIS_TIP_OPOMBE where 0=0')
    Left = 42
    Top = 144
    object sqlTipOpombeTIP_ID: TFloatField
      FieldName = 'TIP_ID'
    end
    object sqlTipOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object tblIzvorOpombe: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerIzvorOpombe'
    Left = 130
    Top = 20
    object tblIzvorOpombeIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
    end
    object tblIzvorOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object dsIzvorOpombe: TDataSource
    DataSet = tblIzvorOpombe
    Left = 38
    Top = 70
  end
  object providerIzvorOpombe: TDataSetProvider
    DataSet = sqlIzvorOpombe
    Left = 134
    Top = 70
  end
  object tblTipOpombe: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerTipOpombe'
    Left = 128
    Top = 144
    object tblTipOpombeTIP_ID: TFloatField
      FieldName = 'TIP_ID'
    end
    object tblTipOpombeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object dsTipOpombe: TDataSource
    DataSet = tblTipOpombe
    Left = 42
    Top = 194
  end
  object providerTipOpombe: TDataSetProvider
    DataSet = sqlTipOpombe
    Left = 130
    Top = 194
  end
  object sqlNaborOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select HO.AI,HO.IZVOR_ID,HIO.NAZIV AS NAZIV_IZVOR,HO.ID,HO.ID_D,' +
        'HO.TIP_ID,HTO.NAZIV AS NAZIV_TIPA,HO.OPOMBA,HO.DATUM_VPISA,HO.DA' +
        'TUM_VELJ_OD,HO.DATUM_VELJ_DO,HO.OSEBA_ID, O.NAZIV AS NAZIV_OSEBA' +
        ' '
      
        'from HIS_OPOMBE HO, HIS_IZVOR_OPOMBE HIO, HIS_TIP_OPOMBE HTO, OS' +
        'EBJE O'
      'where HO.IZVOR_ID = HIO.IZVOR_ID'
      'and HO.TIP_ID = HTO.TIP_ID'
      'and HO.OSEBA_ID = O.OSEBA_ID')
    Left = 376
    Top = 92
    object sqlNaborOpombeAI: TFloatField
      FieldName = 'AI'
    end
    object sqlNaborOpombeIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
    end
    object sqlNaborOpombeNAZIV_IZVOR: TStringField
      FieldName = 'NAZIV_IZVOR'
      ProviderFlags = []
      Size = 30
    end
    object sqlNaborOpombeID: TFloatField
      FieldName = 'ID'
    end
    object sqlNaborOpombeID_D: TFloatField
      FieldName = 'ID_D'
    end
    object sqlNaborOpombeTIP_ID: TFloatField
      FieldName = 'TIP_ID'
    end
    object sqlNaborOpombeNAZIV_TIPA: TStringField
      FieldName = 'NAZIV_TIPA'
      ProviderFlags = []
      Size = 30
    end
    object sqlNaborOpombeOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      BlobType = ftOraClob
    end
    object sqlNaborOpombeDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
    end
    object sqlNaborOpombeDATUM_VELJ_OD: TDateTimeField
      FieldName = 'DATUM_VELJ_OD'
    end
    object sqlNaborOpombeDATUM_VELJ_DO: TDateTimeField
      FieldName = 'DATUM_VELJ_DO'
    end
    object sqlNaborOpombeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlNaborOpombeNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      ProviderFlags = []
      Size = 50
    end
  end
  object tblNaborOpombe: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerNaborOpombe'
    BeforePost = tblNaborOpombeBeforePost
    AfterPost = tblNaborOpombeAfterPost
    AfterDelete = tblNaborOpombeAfterDelete
    Left = 478
    Top = 90
    object tblNaborOpombeAI: TFloatField
      FieldName = 'AI'
    end
    object tblNaborOpombeIZVOR_ID: TFloatField
      FieldName = 'IZVOR_ID'
    end
    object tblNaborOpombeNAZIV_IZVOR: TStringField
      FieldName = 'NAZIV_IZVOR'
      ProviderFlags = []
      Size = 30
    end
    object tblNaborOpombeID: TFloatField
      FieldName = 'ID'
    end
    object tblNaborOpombeID_D: TFloatField
      FieldName = 'ID_D'
    end
    object tblNaborOpombeTIP_ID: TFloatField
      FieldName = 'TIP_ID'
    end
    object tblNaborOpombeNAZIV_TIPA: TStringField
      FieldName = 'NAZIV_TIPA'
      ProviderFlags = []
      Size = 30
    end
    object tblNaborOpombeDATUM_VPISA: TDateTimeField
      FieldName = 'DATUM_VPISA'
    end
    object tblNaborOpombeDATUM_VELJ_OD: TDateTimeField
      FieldName = 'DATUM_VELJ_OD'
    end
    object tblNaborOpombeDATUM_VELJ_DO: TDateTimeField
      FieldName = 'DATUM_VELJ_DO'
    end
    object tblNaborOpombeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblNaborOpombeNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      ProviderFlags = []
      Size = 50
    end
    object tblNaborOpombeOPOMBA: TMemoField
      FieldName = 'OPOMBA'
      BlobType = ftOraClob
    end
  end
  object dsNaborOpombe: TDataSource
    DataSet = tblNaborOpombe
    Left = 376
    Top = 146
  end
  object providerNaborOpombe: TDataSetProvider
    DataSet = sqlNaborOpombe
    Left = 476
    Top = 144
  end
  object sqlAI: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  OPOMBA_AI.nextval FROM dual')
    Left = 482
    Top = 12
  end
  object tblTipOpombeList: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerTipOpombe'
    Left = 190
    Top = 260
    object tblTipOpombeListTIP_ID: TFloatField
      FieldName = 'TIP_ID'
    end
    object tblTipOpombeListNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object dsTipOpombeList: TDataSource
    DataSet = tblTipOpombeList
    Left = 192
    Top = 314
  end
  object sql_preveriTipOpombe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select count(*) as stevilo from his_opombe where tip_id=-1')
    Left = 368
    Top = 264
    object sql_preveriTipOpombeSTEVILO: TFloatField
      FieldName = 'STEVILO'
    end
  end
  object tblOpombe_: TFDTable
    ConnectionName = 'DBRECEPC'
    UpdateOptions.UpdateTableName = 'AUTOINC'
    TableName = 'AUTOINC'
    Left = 470
    Top = 232
  end
  object sqlOpombe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM AUTOINC')
    Left = 240
    Top = 216
    object sqlOpombeZAPOREDNA_STEVILKA: TFloatField
      FieldName = 'ZAPOREDNA_STEVILKA'
      Origin = 'ZAPOREDNA_STEVILKA'
      Required = True
    end
    object sqlOpombeCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
      Required = True
    end
    object sqlOpombeGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Origin = 'GOST_ID'
      Required = True
    end
    object sqlOpombePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlOpombeRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlOpombeSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
      Origin = 'SES_CENIK_AI'
      Required = True
    end
    object sqlOpombeMENJLIST_ID: TFloatField
      FieldName = 'MENJLIST_ID'
      Origin = 'MENJLIST_ID'
      Required = True
    end
    object sqlOpombeBLAGDNEVNIK_ID: TFloatField
      FieldName = 'BLAGDNEVNIK_ID'
      Origin = 'BLAGDNEVNIK_ID'
      Required = True
    end
    object sqlOpombeTECAJNICA_ID: TFloatField
      FieldName = 'TECAJNICA_ID'
      Origin = 'TECAJNICA_ID'
      Required = True
    end
    object sqlOpombeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      Required = True
    end
    object sqlOpombePARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      Required = True
    end
    object sqlOpombeTEMELJNICA_ID: TFloatField
      FieldName = 'TEMELJNICA_ID'
      Origin = 'TEMELJNICA_ID'
      Required = True
    end
    object sqlOpombeOBRAVNAVA_ID: TFloatField
      FieldName = 'OBRAVNAVA_ID'
      Origin = 'OBRAVNAVA_ID'
      Required = True
    end
    object sqlOpombeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
      Origin = 'REZERVACIJA_ID'
    end
    object sqlOpombeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
      Origin = 'DOLOCILO_ID'
    end
    object sqlOpombeMENJALNICA_ID: TFloatField
      FieldName = 'MENJALNICA_ID'
      Origin = 'MENJALNICA_ID'
    end
    object sqlOpombeFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
      Origin = 'FAKTURA_ID'
    end
    object sqlOpombeFAKTVR_AI: TFloatField
      FieldName = 'FAKTVR_AI'
      Origin = 'FAKTVR_AI'
    end
    object sqlOpombeFAKTVRS_AI: TStringField
      FieldName = 'FAKTVRS_AI'
      Origin = 'FAKTVRS_AI'
      Size = 1
    end
    object sqlOpombePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
    end
  end
  object providerOpombe: TDataSetProvider
    DataSet = sqlOpombe
    Left = 304
    Top = 216
  end
  object dsOpombe: TDataSource
    DataSet = tblOpombe_
    Left = 224
    Top = 168
  end
  object tblOpombe: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerOpombe'
    Left = 280
    Top = 168
    object tblOpombeZAPOREDNA_STEVILKA: TFloatField
      FieldName = 'ZAPOREDNA_STEVILKA'
      Required = True
    end
    object tblOpombeCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Required = True
    end
    object tblOpombeGOST_ID: TFloatField
      FieldName = 'GOST_ID'
      Required = True
    end
    object tblOpombePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Required = True
    end
    object tblOpombeRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Required = True
    end
    object tblOpombeSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
      Required = True
    end
    object tblOpombeMENJLIST_ID: TFloatField
      FieldName = 'MENJLIST_ID'
      Required = True
    end
    object tblOpombeBLAGDNEVNIK_ID: TFloatField
      FieldName = 'BLAGDNEVNIK_ID'
      Required = True
    end
    object tblOpombeTECAJNICA_ID: TFloatField
      FieldName = 'TECAJNICA_ID'
      Required = True
    end
    object tblOpombeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Required = True
    end
    object tblOpombePARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Required = True
    end
    object tblOpombeTEMELJNICA_ID: TFloatField
      FieldName = 'TEMELJNICA_ID'
      Required = True
    end
    object tblOpombeOBRAVNAVA_ID: TFloatField
      FieldName = 'OBRAVNAVA_ID'
      Required = True
    end
    object tblOpombeREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object tblOpombeDOLOCILO_ID: TFloatField
      FieldName = 'DOLOCILO_ID'
    end
    object tblOpombeMENJALNICA_ID: TFloatField
      FieldName = 'MENJALNICA_ID'
    end
    object tblOpombeFAKTURA_ID: TFloatField
      FieldName = 'FAKTURA_ID'
    end
    object tblOpombeFAKTVR_AI: TFloatField
      FieldName = 'FAKTVR_AI'
    end
    object tblOpombeFAKTVRS_AI: TStringField
      FieldName = 'FAKTVRS_AI'
      Size = 1
    end
    object tblOpombePOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
  end
end
