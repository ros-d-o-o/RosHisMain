object dmObdelavaPlahte: TdmObdelavaPlahte
  OldCreateOrder = True
  Height = 166
  Width = 308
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
  object sqlInverti_tipi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,TIP_PROSTOR_ID,KAPACITETA,KAPACITETA_L,'
      '       ZASEDENO,ZASEDENO_M,ZASEDENO_Z,'
      '       POTRJENO,POTRJENO_M,POTRJENO_Z,'
      '       REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z'
      'FROM INVERTI'
      'WHERE OBRAT_ID = :Obrat AND'
      '      PROSTOR_ID = 0 AND'
      '      TIP_PROSTOR_ID BETWEEN :OdTip AND :DoTip AND'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'ORDER BY DATUM,TIP_PROSTOR_ID')
    Left = 44
    Top = 76
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1102011
      end
      item
        DataType = ftInteger
        Name = 'OdTip'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'DoTip'
        ParamType = ptUnknown
        Value = 999
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36472d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36486d
      end>
    object sqlInverti_tipiDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlInverti_tipiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlInverti_tipiKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

    end
    object sqlInverti_tipiKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'

    end
    object sqlInverti_tipiZASEDENO: TFloatField
      FieldName = 'ZASEDENO'

    end
    object sqlInverti_tipiZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'

    end
    object sqlInverti_tipiZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'

    end
    object sqlInverti_tipiPOTRJENO: TFloatField
      FieldName = 'POTRJENO'

    end
    object sqlInverti_tipiPOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'

    end
    object sqlInverti_tipiPOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'

    end
    object sqlInverti_tipiREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'

    end
    object sqlInverti_tipiREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'

    end
    object sqlInverti_tipiREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'

    end
  end
  object sqlInverti_sobe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,TIP_PROSTOR_ID,PROSTOR_ID,KAPACITETA,KAPACITETA_L,'
      '       ZASEDENO,ZASEDENO_M,ZASEDENO_Z,'
      '       POTRJENO,POTRJENO_M,POTRJENO_Z,'
      '       REZERVIRANO,REZERVIRANO_M,REZERVIRANO_Z'
      'FROM INVERTI'
      'WHERE OBRAT_ID = :Obrat AND'
      '      PROSTOR_ID <> 0 AND'
      '      TIP_PROSTOR_ID BETWEEN :OdTip AND :DoTip AND'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'ORDER BY DATUM,TIP_PROSTOR_ID,PROSTOR_ID'
      '')
    Left = 132
    Top = 76
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1102011
      end
      item
        DataType = ftInteger
        Name = 'OdTip'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'DoTip'
        ParamType = ptUnknown
        Value = 999
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36472d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36486d
      end>
    object sqlInverti_sobeDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlInverti_sobeTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlInverti_sobePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlInverti_sobeKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'

    end
    object sqlInverti_sobeKAPACITETA_L: TFloatField
      FieldName = 'KAPACITETA_L'

    end
    object sqlInverti_sobeZASEDENO: TFloatField
      FieldName = 'ZASEDENO'

    end
    object sqlInverti_sobeZASEDENO_M: TFloatField
      FieldName = 'ZASEDENO_M'

    end
    object sqlInverti_sobeZASEDENO_Z: TFloatField
      FieldName = 'ZASEDENO_Z'

    end
    object sqlInverti_sobePOTRJENO: TFloatField
      FieldName = 'POTRJENO'

    end
    object sqlInverti_sobePOTRJENO_M: TFloatField
      FieldName = 'POTRJENO_M'

    end
    object sqlInverti_sobePOTRJENO_Z: TFloatField
      FieldName = 'POTRJENO_Z'

    end
    object sqlInverti_sobeREZERVIRANO: TFloatField
      FieldName = 'REZERVIRANO'

    end
    object sqlInverti_sobeREZERVIRANO_M: TFloatField
      FieldName = 'REZERVIRANO_M'

    end
    object sqlInverti_sobeREZERVIRANO_Z: TFloatField
      FieldName = 'REZERVIRANO_Z'

    end
  end
  object sqlOznakeSob: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PROSTOR_ID, KAPACITETA'
      'from  PROSTOR'
      'where OBRAT_ID=:Obrat and'
      '      VRSTA_PROSTORA=0 and'
      '      nvl(KAPACITETA,0)<>0'
      'order by PROSTOR_ID'
      '')
    Left = 132
    Top = 12
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1001
      end>
    object sqlOznakeSobPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlOznakeSobKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
  end
  object sqlDelSegment: TFDQuery
    ConnectionName = 'DBLOKALNO'
    SQL.Strings = (
      'delete from R_PREGLED'
      'where DATUM>=:DatOd and'
      '      DATUM<=:DatDo and'
      '      TIP_PROSTOR=:Tip')
    Left = 224
    Top = 12
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptUnknown
      end>
  end
  object sqlInverti_zakup: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DATUM,TIP_PROSTOR_ID,'
      '       SUM(KOLIKO_S) as Zakup'
      'from INVERT_KRED'
      'where OZNAKA = '#39' Z'#39' AND'
      '      OBRAT_ID = :Obrat AND'
      '      TIP_PROSTOR_ID BETWEEN :OdTip AND :DoTip AND'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'group by DATUM,TIP_PROSTOR_ID'
      'order by DATUM,TIP_PROSTOR_ID')
    Left = 224
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OdTip'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DoTip'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
    object sqlInverti_zakupDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlInverti_zakupTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlInverti_zakupZAKUP: TFloatField
      FieldName = 'ZAKUP'

    end
  end
end
