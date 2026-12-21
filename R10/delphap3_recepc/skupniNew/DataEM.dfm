inherited dmEM: TdmEM
  Left = 495
  Top = 340
  Width = 337
  object sqlEM: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM EMEREDAT'
      '')
    Left = 232
    Top = 40
  end
  object ProviderEM: TProvider
    DataSet = sqlEM
    Left = 184
    Top = 40
  end
  object dsEM: TDataSource
    DataSet = tblEM
    Left = 96
    Top = 40
  end
  object tblEM: TClientDataSet
    ProviderName = 'ProviderEM'
    AfterPost = tblEMAfterPost
    AfterDelete = tblEMAfterDelete
    OnNewRecord = tblEMNewRecord
    OnReconcileError = tblEMReconcileError
    Left = 40
    Top = 40
    object tblEMEMERE_ID: TFloatField
      DisplayLabel = 'EM'
      FieldName = 'EMERE_ID'
    end
    object tblEMENOTA_NAZIV: TStringField
      DisplayLabel = 'Kratek naziv'
      FieldName = 'ENOTA_NAZIV'
      Size = 7
    end
    object tblEMNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
    end
  end
end
