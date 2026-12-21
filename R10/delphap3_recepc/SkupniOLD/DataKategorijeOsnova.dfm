inherited dmKategorijeOsnova: TdmKategorijeOsnova
  object tblKategorije: TFDTable
    ConnectionName = 'SKUPNI'
    TableName = 'KATEGORIJA'
    Left = 40
    Top = 36
    object tblKategorijeKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object tblKategorijeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
  end
end
