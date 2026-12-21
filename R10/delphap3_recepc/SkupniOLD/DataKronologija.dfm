inherited dmKronologija: TdmKronologija
  Height = 180
  Width = 264
  inherited tblAi: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 96
    Top = 88
  end
  object SQL_Kronologija: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'insert into KRONOLOGIJA'
      
        '  (KRONOLOG_AI,OBRAT_ID, DATUM_URA, OSEBA_ID, OPIS_OPERACIJE, PR' +
        'OJEKT_ID)'
      'values'
      
        '  (:KRONOLOG_AI,:OBRAT_ID, :DATUM_URA, :OSEBA_ID, :OPIS_OPERACIJ' +
        'E, :PROJEKT_ID)')
    Left = 48
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'KRONOLOG_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OBRAT_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DATUM_URA'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OSEBA_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'OPIS_OPERACIJE'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PROJEKT_ID'
        ParamType = ptUnknown
      end>
  end
  object SQL_kron_last: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select MAX(KRONOLOG_AI) as ZadnjiAI from KRONOLOGIJA')
    Left = 144
    Top = 32
    object SQL_kron_lastZADNJIAI: TFloatField
      FieldName = 'ZADNJIAI'
    end
  end
end
