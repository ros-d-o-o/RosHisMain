inherited dmDejavnostiOsnova: TdmDejavnostiOsnova
  object tblDejavnosti: TFDTable
    Active = True
    ConnectionName = 'SKUPNI'
    TableName = 'DEJAVNOST'
    Left = 44
    Top = 28
    object tblDejavnostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object tblDejavnostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
  end
end
