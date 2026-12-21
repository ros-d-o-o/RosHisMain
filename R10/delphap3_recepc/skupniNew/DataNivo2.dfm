inherited dmNivo2: TdmNivo2
  Left = 319
  Top = 364
  Width = 378
  object sqlNivo2: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO2'
      '')
    Left = 272
    Top = 40
  end
  object ProviderNivo2: TProvider
    DataSet = sqlNivo2
    Left = 184
    Top = 40
  end
  object dsNivo2: TDataSource
    DataSet = tblNivo2
    Left = 96
    Top = 40
  end
  object tblNivo2: TClientDataSet
    Active = True
    ProviderName = 'ProviderNivo2'
    AfterPost = tblNivo2AfterPost
    AfterDelete = tblNivo2AfterDelete
    OnReconcileError = tblNivo2ReconcileError
    Left = 32
    Top = 40
    object tblNivo2NIVO2_ID: TFloatField
      DisplayLabel = 'Nivo2'
      FieldName = 'NIVO2_ID'
    end
    object tblNivo2NAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblNivo2NIVO1_ID: TFloatField
      DisplayLabel = 'Nivo1'
      FieldName = 'NIVO1_ID'
    end
    object tblNivo2Nazivnivo1: TStringField
      FieldName = 'Naziv nivo1'
      LookupDataSet = dmNivo1.tblNivo1
      LookupKeyFields = 'NIVO1_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'NIVO1_ID'
      Size = 40
      Lookup = True
    end
  end
end
