inherited dmTipiProstorovOsnova: TdmTipiProstorovOsnova
  object tblTipiProstorov: TFDTable
    ConnectionName = 'RECEPC_PROD'
    TableName = 'MTIPIOBJ'
    Left = 48
    Top = 48
    object tblTipiProstorovOBRAT_ID: TSmallintField
      FieldName = 'OBRAT_ID'
    end
    object tblTipiProstorovVRSTA_PROSTORA: TSmallintField
      FieldName = 'VRSTA_PROSTORA'
    end
    object tblTipiProstorovTIP_PROSTOR_ID: TSmallintField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblTipiProstorovNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 31
    end
    object tblTipiProstorovST_LEZISC: TWordField
      FieldName = 'ST_LEZISC'
    end
    object tblTipiProstorovST_POM_LEZISC: TWordField
      FieldName = 'ST_POM_LEZISC'
    end
  end
end
