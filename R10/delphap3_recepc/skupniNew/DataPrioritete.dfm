inherited dmPrioritete: TdmPrioritete
  Left = 256
  Top = 207
  Width = 369
  object sqlPrioritete: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM OSEBPRIOR')
    Left = 280
    Top = 40
  end
  object ProviderPrioritete: TProvider
    DataSet = sqlPrioritete
    Left = 200
    Top = 32
  end
  object dsPrioritete: TwwDataSource
    DataSet = tblPrioritete
    Left = 128
    Top = 32
  end
  object tblPrioritete: TwwClientDataSet
    ProviderName = 'ProviderPrioritete'
    AfterPost = tblPrioriteteAfterPost
    AfterDelete = tblPrioriteteAfterDelete
    OnNewRecord = tblPrioriteteNewRecord
    OnReconcileError = tblPrioriteteReconcileError
    ValidateWithMask = True
    Left = 40
    Top = 32
    object tblPrioriteteOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblPrioriteteINFO: TStringField
      FieldName = 'INFO'
      Size = 30
    end
    object tblPrioriteteNaziv_osebe: TStringField
      FieldName = 'Naziv_osebe'
      LookupDataSet = dmOsebje.tblOsebje
      LookupKeyFields = 'OSEBA_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'OSEBA_ID'
      Size = 30
      Lookup = True
    end
  end
end
