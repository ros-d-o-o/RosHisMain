inherited dmPlacilaOsnova: TdmPlacilaOsnova
  object tblPlacila: TwwTable
    ConnectionName = 'BAZASKUPNI'
    TableName = 'PLACILO'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 48
    object tblPlacilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object tblPlacilaTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object tblPlacilaKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'
      Size = 15
    end
    object tblPlacilaMETODA: TFloatField
      FieldName = 'METODA'
    end
    object tblPlacilaTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'
    end
  end
end
