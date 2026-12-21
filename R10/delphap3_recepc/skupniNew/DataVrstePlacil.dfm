inherited dmVrstePlacil: TdmVrstePlacil
  Left = 372
  Top = 227
  Height = 154
  Width = 356
  object sqlVrstePlacil: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM NACPLAC')
    Left = 280
    Top = 40
  end
  object ProviderVrstePlacil: TProvider
    DataSet = sqlVrstePlacil
    Left = 200
    Top = 32
  end
  object dsVrstePlacil: TwwDataSource
    DataSet = tblVrstePlacil
    Left = 128
    Top = 32
  end
  object tblVrstePlacil: TwwClientDataSet
    ProviderName = 'ProviderVrstePlacil'
    AfterPost = tblVrstePlacilAfterPost
    AfterDelete = tblVrstePlacilAfterDelete
    OnCalcFields = tblVrstePlacilCalcFields
    OnNewRecord = tblVrstePlacilNewRecord
    OnReconcileError = tblVrstePlacilReconcileError
    ValidateWithMask = True
    Left = 40
    Top = 32
    object tblVrstePlacilPLACILO_ID: TFloatField
      FieldName = 'PLACILO_ID'
    end
    object tblVrstePlacilNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 14
    end
    object tblVrstePlacilKNJIG_SIFRA: TFloatField
      FieldName = 'KNJIG_SIFRA'
    end
    object tblVrstePlacilMETODA: TFloatField
      FieldName = 'METODA'
    end
    object tblVrstePlacilVRSTA: TFloatField
      FieldName = 'VRSTA'
    end
    object tblVrstePlacilMAGNETNA_KARTICA: TStringField
      FieldName = 'MAGNETNA_KARTICA'
      Size = 1
    end
    object tblVrstePlacilVZPOREDNO_KNJIZENJE_V: TStringField
      FieldName = 'VZPOREDNO_KNJIZENJE_V'
      Size = 1
    end
    object tblVrstePlacilSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblVrstePlacilINKASO: TFloatField
      FieldName = 'INKASO'
    end
    object tblVrstePlacilnaziv_inkaso: TStringField
      FieldName = 'naziv_inkaso'
      Calculated = True
    end
    object tblVrstePlacilnaziv_vrste: TStringField
      FieldName = 'naziv_vrste'
      Calculated = True
    end
    object tblVrstePlacilknjizenje: TStringField
      FieldName = 'knjizenje'
      Calculated = True
    end
    object tblVrstePlacilnaziv_metode: TStringField
      FieldName = 'naziv_metode'
      Calculated = True
    end
  end
end
