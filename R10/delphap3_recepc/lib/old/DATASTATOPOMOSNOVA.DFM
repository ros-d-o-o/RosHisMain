inherited dmStatOpomOsnova: TdmStatOpomOsnova
  object tblStatOpom: TFDTable
    ConnectionName = 'opom'
    Exclusive = True
    TableName = 'StatOpom'
    Left = 80
    Top = 40
    object tblStatOpomSifra: TIntegerField
      DisplayLabel = '`ifra'
      FieldName = 'Sifra'
    end
    object tblStatOpomOpis: TStringField
      FieldName = 'Opis'
      Size = 30
    end
  end
end
