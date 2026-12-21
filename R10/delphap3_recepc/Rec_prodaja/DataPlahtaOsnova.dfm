inherited dmPlahtaOsnova: TdmPlahtaOsnova
  object tblPlahta: TFDTable
    ConnectionName = 'DBLOKALNO'
    Exclusive = True
    IndexFieldNames = 'TIP_ZASEDENOSTI;DATUM;TIP_PROSTOR;PROSTOR_ID'
    TableName = 'R_PREGLED'
    Left = 44
    Top = 32
    object tblPlahtaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object tblPlahtaTIP_PROSTOR: TStringField
      FieldName = 'TIP_PROSTOR'
      Size = 10
    end
    object tblPlahtaPROSTO: TFloatField
      FieldName = 'PROSTO'
    end
    object tblPlahtaTIP_PROSTO: TStringField
      FieldName = 'TIP_PROSTO'
      Size = 10
    end
    object tblPlahtaZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object tblPlahtaKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object tblPlahtaAVANS: TFloatField
      FieldName = 'AVANS'
    end
    object tblPlahtaCENA: TFloatField
      FieldName = 'CENA'
    end
    object tblPlahtaPOPUST: TFloatField
      FieldName = 'POPUST'
    end
    object tblPlahtaTIP_ZASEDENOSTI: TFloatField
      FieldName = 'TIP_ZASEDENOSTI'
    end
    object tblPlahtaPROSTOR_ID: TStringField
      FieldName = 'PROSTOR_ID'
      Size = 9
    end
  end
end
