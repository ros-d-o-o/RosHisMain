inherited dmTipiPlacilOsnova: TdmTipiPlacilOsnova
  Height = 145
  Width = 170
  object tblTipiPlacil: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PLACILO'
      'order by TIP_PLACILO_ID')
    Left = 60
    Top = 32
    object tblTipiPlacilTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'

    end
    object tblTipiPlacilTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'

    end
    object tblTipiPlacilKNJ_SIFRA: TStringField
      FieldName = 'KNJ_SIFRA'

      Size = 15
    end
    object tblTipiPlacilMETODA: TFloatField
      FieldName = 'METODA'

    end
    object tblTipiPlacilTIP_PARTNER: TFloatField
      FieldName = 'TIP_PARTNER'

    end
    object tblTipiPlacilZAVEZANEC: TFloatField
      FieldName = 'ZAVEZANEC'

    end
  end
end
