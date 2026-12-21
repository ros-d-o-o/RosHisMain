inherited dmSifreUrs: TdmSifreUrs
  Left = 185
  Top = 288
  Width = 416
  object sqlSifreURS: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM SIFREURS'
      '')
    Left = 312
    Top = 40
  end
  object ProviderURS: TProvider
    DataSet = sqlSifreURS
    Left = 216
    Top = 40
  end
  object dsSifreURS: TwwDataSource
    DataSet = tblSifreURS
    Left = 120
    Top = 32
  end
  object tblSifreURS: TwwClientDataSet
    ProviderName = 'ProviderURS'
    AfterPost = tblSifreURSAfterPost
    AfterDelete = tblSifreURSAfterDelete
    OnReconcileError = tblSifreURSReconcileError
    ValidateWithMask = True
    Left = 48
    Top = 32
    object tblSifreURSURS_ID: TFloatField
      DisplayLabel = 'Sifra URS'
      FieldName = 'URS_ID'
    end
    object tblSifreURSNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 80
    end
    object tblSifreURSENOTA_MERE_ID: TFloatField
      DisplayLabel = 'EM'
      FieldName = 'ENOTA_MERE_ID'
    end
    object tblSifreURSNazivEM: TStringField
      FieldName = 'Naziv EM'
      LookupDataSet = dmEM.tblEM
      LookupKeyFields = 'EMERE_ID'
      LookupResultField = 'ENOTA_NAZIV'
      KeyFields = 'ENOTA_MERE_ID'
      Size = 10
      Lookup = True
    end
  end
end
