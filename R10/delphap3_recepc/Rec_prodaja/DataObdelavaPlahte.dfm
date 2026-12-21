object dmObdelavaPlahte: TdmObdelavaPlahte
  Left = 200
  Top = 108
  Height = 150
  Width = 215
  object sqlInverti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '')
    Left = 44
    Top = 28
    object sqlInvertiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlInvertiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlInvertiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlInvertiKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

    end
    object sqlInvertiZASEDENO: TFloatField
      FieldName = 'ZASEDENO'

    end
    object sqlInvertiREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'

    end
    object sqlInvertiPOTRJENO: TFloatField
      FieldName = 'POTRJENO'
    end
  end
end
