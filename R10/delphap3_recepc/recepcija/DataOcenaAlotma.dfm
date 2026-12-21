inherited dmOcenaAlotma: TdmOcenaAlotma
  Left = 258
  Top = 161
  object tblOcenaAlotma: TFDTable
    OnCalcFields = tblOcenaAlotmaCalcFields
    OnNewRecord = tblOcenaAlotmaNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'POGODBA_ID;OBRAT_ID;TIP_PROSTOR_ID;DATUM_OD;DATUM_DO'
    TableName = 'OCENA_ALOTMA'
    Left = 48
    Top = 32
    object tblOcenaAlotmaPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Required = True
    end
    object tblOcenaAlotmaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblOcenaAlotmaTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object tblOcenaAlotmaDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblOcenaAlotmaDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      DisplayFormat = 'dd.mm.yyyy'
      EditMask = '!99/99/0000;1; '
    end
    object tblOcenaAlotmaPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblOcenaAlotmaSTEVILO: TFloatField
      FieldName = 'STEVILO'
    end
    object tblOcenaAlotmaOpistipa: TStringField
      FieldName = 'Opis tipa'
      LookupDataSet = dmTipiProstorov.tblTipiProstorov
      LookupKeyFields = 'TIP_PROSTOR_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'TIP_PROSTOR_ID'
      Size = 30
      Lookup = True
    end
    object tblOcenaAlotmaNazivobrata: TStringField
      DisplayWidth = 30
      FieldName = 'Naziv obrata'
      Size = 30
      Calculated = True
    end
  end
  object dsOcenaAlotma: TDataSource
    DataSet = tblOcenaAlotma
    Left = 136
    Top = 32
  end
end
