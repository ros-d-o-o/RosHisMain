inherited dmRazlogiObravnaveOsnova: TdmRazlogiObravnaveOsnova
  object tblRazlogiObravnave: TFDTable
    ConnectionName = 'SKUPNI'
    TableName = 'RAZ_OBRAVNAVE'
    Left = 52
    Top = 32
    object tblRazlogiObravnaveRAZ_OBRAVNAVE_ID: TFloatField
      FieldName = 'RAZ_OBRAVNAVE_ID'
    end
    object tblRazlogiObravnaveNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
  end
end
