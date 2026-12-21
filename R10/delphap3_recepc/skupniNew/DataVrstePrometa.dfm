inherited dmVrstePrometa: TdmVrstePrometa
  Left = 299
  Top = 186
  Width = 348
  object tblVrstePrometa: TwwClientDataSet
    ProviderName = 'ProviderVP'
    OnReconcileError = tblVrstePrometaReconcileError
    ValidateWithMask = True
    Left = 48
    Top = 32
    object tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField
      DisplayLabel = 'Skupina VP'
      FieldName = 'SKUPINA_PROMETA_ID'
    end
    object tblVrstePrometaVRSTA_PROMETA_ID: TFloatField
      DisplayLabel = 'VP'
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object tblVrstePrometaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblVrstePrometaOPOMBA: TStringField
      DisplayLabel = 'Metoda'
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblVrstePrometaKONTO: TStringField
      DisplayLabel = 'Konto'
      FieldName = 'KONTO'
      Size = 6
    end
    object tblVrstePrometaAKTIVNA_VP: TFloatField
      FieldName = 'AKTIVNA_VP'
    end
  end
  object ProviderVP: TProvider
    DataSet = sqlVP
    Left = 200
    Top = 32
  end
  object sqlVP: TFDQuery
    ConnectionName = 'GASTRO'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM VRSTA_PROMETA')
    Left = 264
    Top = 32
  end
  object dsVrstePrometa: TwwDataSource
    DataSet = tblVrstePrometa
    Left = 128
    Top = 32
  end
end
