object dmTarifeLookUp: TdmTarifeLookUp
  OnCreate = dmTarifeLookUpCreate
  Left = 375
  Top = 208
  Height = 176
  Width = 355
  object tblTarife: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderTarife'
    ValidateWithMask = True
    Left = 56
    Top = 32
    object tblTarifeTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object tblTarifeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblTarifeOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 8
    end
    object tblTarifeDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object tblTarifeTIP: TStringField
      FieldName = 'TIP'
      Size = 1
    end
    object tblTarifeLASTNOSTI: TStringField
      FieldName = 'LASTNOSTI'
      Size = 30
    end
    object tblTarifeMETODA_ID: TFloatField
      FieldName = 'METODA_ID'
    end
  end
  object ProviderTarife: TProvider
    DataSet = sqlTarife
    Left = 136
    Top = 32
  end
  object sqlTarife: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT  * FROM TARIFA')
    Left = 216
    Top = 32
  end
end
