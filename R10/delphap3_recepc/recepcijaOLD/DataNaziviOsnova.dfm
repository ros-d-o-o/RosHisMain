object dmNaziviOsnova: TdmNaziviOsnova
  OldCreateOrder = True
  OnCreate = dmNaziviCreate
  Height = 150
  Width = 215
  object tblNazivi: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'JEZIKOVNA_SKUPINA;VRSTA_STORITVE;STORITEV_ID'
    TableName = 'STORITEV_NAZIVI'
    Left = 40
    Top = 32
    object tblNaziviJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object tblNaziviVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblNaziviSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblNaziviNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblNaziviNAZIV_REZ: TStringField
      FieldName = 'NAZIV_REZ'
      Size = 255
    end
  end
end
