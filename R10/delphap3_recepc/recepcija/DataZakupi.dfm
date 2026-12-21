inherited dmZakupi: TdmZakupi
  inherited tblZakupi: TFDTable
    BeforePost = tblZakupiBeforePost
    BeforeDelete = tblZakupiBeforeDelete
    OnCalcFields = tblZakupiCalcFields
    OnNewRecord = tblZakupiNewRecord
    object tblZakupiOpistipa: TStringField [0]
      FieldName = 'Opis tipa'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTOR_ID'
      Size = 30
      Lookup = True
    end
    object tblZakupiNazivobrata: TStringField [1]
      DisplayWidth = 30
      FieldName = 'Naziv obrata'
      Size = 30
      Calculated = True
    end
  end
  object dsZakupi: TDataSource
    DataSet = tblZakupi
    Left = 128
    Top = 44
  end
end
