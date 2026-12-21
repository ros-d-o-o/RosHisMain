inherited dmTarife: TdmTarife
  Left = 339
  Top = 256
  Width = 396
  object sqlTarife: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM TARIFA'
      '')
    Left = 312
    Top = 40
  end
  object ProviderTarife: TProvider
    DataSet = sqlTarife
    Left = 216
    Top = 40
  end
  object dsTarife: TwwDataSource
    DataSet = tblTarife
    Left = 120
    Top = 32
  end
  object tblTarife: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderTarife'
    AfterPost = tblTarifeAfterPost
    AfterDelete = tblTarifeAfterDelete
    OnNewRecord = tblTarifeNewRecord
    OnReconcileError = tblTarifeReconcileError
    ValidateWithMask = True
    Left = 48
    Top = 32
    object tblTarifeTARIFA_ID: TFloatField
      DisplayLabel = 'Tarifa'
      FieldName = 'TARIFA_ID'
    end
    object tblTarifeNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblTarifeOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Size = 8
    end
    object tblTarifeDAVEK_PROC: TFloatField
      DisplayLabel = 'Davek %'
      FieldName = 'DAVEK_PROC'
    end
    object tblTarifeTIP: TStringField
      DisplayLabel = 'Tip'
      FieldName = 'TIP'
      Size = 1
    end
    object tblTarifeLASTNOSTI: TStringField
      DisplayLabel = 'Lastrnosti'
      FieldName = 'LASTNOSTI'
      Size = 30
    end
    object tblTarifeMETODA_ID: TFloatField
      DisplayLabel = 'Metoda'
      FieldName = 'METODA_ID'
    end
  end
end
