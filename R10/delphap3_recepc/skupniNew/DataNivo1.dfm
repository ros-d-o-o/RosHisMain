inherited dmNivo1: TdmNivo1
  Left = 339
  Top = 143
  Width = 373
  object sqlNivo1: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NIVO1'
      '')
    Left = 272
    Top = 40
  end
  object ProviderNivo1: TProvider
    DataSet = sqlNivo1
    Left = 184
    Top = 40
  end
  object tblNivo1: TClientDataSet
    Active = True
    ProviderName = 'ProviderNivo1'
    AfterPost = tblNivo1AfterPost
    AfterDelete = tblNivo1AfterDelete
    OnReconcileError = tblNivo1ReconcileError
    Left = 24
    Top = 40
    object tblNivo1NIVO1_ID: TFloatField
      DisplayLabel = 'Nivo1'
      FieldName = 'NIVO1_ID'
    end
    object tblNivo1NAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object dsNivo1: TDataSource
    DataSet = tblNivo1
    Left = 96
    Top = 40
  end
end
