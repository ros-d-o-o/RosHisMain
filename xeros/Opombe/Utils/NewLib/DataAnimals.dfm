inherited dmAnimals: TdmAnimals
  object tblAnimals: TFDQuery
    Active = True
    ConnectionName = 'DBDEMOS'
    SQL.Strings = (
      'SELECT * FROM ANIMALS')
    Left = 80
    Top = 48
    object tblAnimalsNAME: TStringField
      FieldName = 'NAME'

      Size = 10
    end
    object tblAnimalsSIZE: TSmallintField
      FieldName = 'SIZE'

    end
    object tblAnimalsWEIGHT: TSmallintField
      FieldName = 'WEIGHT'

    end
    object tblAnimalsAREA: TStringField
      FieldName = 'AREA'

    end
    object tblAnimalsBMP: TBlobField
      FieldName = 'BMP'

      BlobType = ftTypedBinary
      Size = 1
    end
  end
end
