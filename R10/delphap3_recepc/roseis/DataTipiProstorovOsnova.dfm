inherited dmTipiProstorovOsnova: TdmTipiProstorovOsnova
  object tblTipiProstorov: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'VRSTA_PROSTORA;TIP_PROSTOR_ID'
    TableName = 'TIP_PROSTOR'
    Left = 48
    Top = 48
    object tblTipiProstorovVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Required = True
    end
    object tblTipiProstorovTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Required = True
    end
    object tblTipiProstorovNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 30
    end
    object tblTipiProstorovST_LEZISC: TFloatField
      FieldName = 'ST_LEZISC'
    end
    object tblTipiProstorovST_POM_LEZISC: TFloatField
      FieldName = 'ST_POM_LEZISC'
    end
    object tblTipiProstorovKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
  end
end
