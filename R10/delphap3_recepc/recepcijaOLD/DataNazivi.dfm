inherited dmNazivi: TdmNazivi
  Left = 345
  Top = 97
  inherited tblNazivi: TFDTable
    object tblNaziviNazivjezikovneskupine: TStringField [0]
      FieldName = 'Naziv jezikovne skupine'
      LookupDataSet = dmJS.tblJS
      LookupKeyFields = 'JEZIKOVNA_SKUPINA'
      LookupResultField = 'NAZIV'
      KeyFields = 'JEZIKOVNA_SKUPINA'
      Size = 30
      Lookup = True
    end
    inherited tblNaziviJEZIKOVNA_SKUPINA: TFloatField
      Visible = False
    end
    inherited tblNaziviVRSTA_STORITVE: TFloatField
      Visible = False
    end
    inherited tblNaziviSTORITEV_ID: TFloatField
      Visible = False
    end
  end
  object dsNazivi: TDataSource
    DataSet = tblNazivi
    Left = 112
    Top = 32
  end
end
