inherited dmNivo3: TdmNivo3
  Left = 473
  Top = 184
  Width = 446
  object tblNivo3: TClientDataSet
    Active = True
    ProviderName = 'ProviderNivo3'
    AfterPost = tblNivo3AfterPost
    AfterDelete = tblNivo3AfterDelete
    OnNewRecord = tblNivo3NewRecord
    OnReconcileError = tblNivo3ReconcileError
    Left = 40
    Top = 40
    object tblNivo3NIVO3_ID: TFloatField
      DisplayLabel = 'Nivo3'
      FieldName = 'NIVO3_ID'
    end
    object tblNivo3NAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblNivo3ENOTA_MERE_ID: TFloatField
      DisplayLabel = 'EM'
      FieldName = 'ENOTA_MERE_ID'
    end
    object tblNivo3NazivEM: TStringField
      FieldName = 'Naziv EM'
      LookupDataSet = dmEM.tblEM
      LookupKeyFields = 'EMERE_ID'
      LookupResultField = 'ENOTA_NAZIV'
      KeyFields = 'ENOTA_MERE_ID'
      Size = 10
      Lookup = True
    end
    object tblNivo3KNJIG_SIFRA: TStringField
      DisplayLabel = 'Knjig. aifra'
      FieldName = 'KNJIG_SIFRA'
      Size = 15
    end
  end
  object dsNivo3: TDataSource
    DataSet = tblNivo3
    Left = 104
    Top = 40
  end
  object ProviderNivo3: TProvider
    DataSet = sqlNivo3
    Left = 184
    Top = 40
  end
  object sqlNivo3: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO3'
      '')
    Left = 272
    Top = 40
  end
end
