inherited dmKategorijeOsnova: TdmKategorijeOsnova
  object tblKategorije: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'KATEGORIJA_ID'
    TableName = 'KATEGORIJA'
    Left = 60
    Top = 40
    object tblKategorijeKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object tblKategorijeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblKategorijeSTROSKOVNO_MESTO: TFloatField
      FieldName = 'STROSKOVNO_MESTO'
    end
  end
end
