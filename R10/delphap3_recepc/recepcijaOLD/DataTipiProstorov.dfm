object dmTipiProstorov: TdmTipiProstorov
  OldCreateOrder = True
  OnCreate = dmTipiProstorovCreate
  Height = 193
  Width = 269
  object tblTipiProstorov: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select VRSTA_PROSTORA, TIP_PROSTOR_ID, NAZIV'
      'from TIP_PROSTOR'
      'order by VRSTA_PROSTORA,TIP_PROSTOR_ID')
    Left = 62
    Top = 38
    object tblTipiProstorovVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'

    end
    object tblTipiProstorovTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object tblTipiProstorovNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
end
