inherited dmKronologija: TdmKronologija
  Height = 300
  Width = 405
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
        Name = 'KRONOLOG_AI'
        DataType = ftInteger
      end
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
      end
      item
        Name = 'DATUM_URA'
        DataType = ftDateTime
      end
      item
        Name = 'OSEBA_ID'
        DataType = ftInteger
      end
      item
        Name = 'OPIS_OPERACIJE'
        DataType = ftString
      end
      item
        Name = 'PROJEKT_ID'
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
  object sqlGdprGost: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_GOST ('
      '   VPISAL_OSEBA_ID,'
      '   GOST_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PGOST_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 56
    Top = 160
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PGOST_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object sqlGdprPartner: TFDQuery
    AutoCalcFields = False
    Connection = dmBazeRos.dbRecepcija
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_PARTNER ('
      '   VPISAL_OSEBA_ID,'
      '   PARTNER_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PPARTNER_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 168
    Top = 160
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PPARTNER_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object sqlGdprOseba: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_OSEBA ('
      '   VPISAL_OSEBA_ID,'
      '   OSEBA_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PZAOSEBA_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )'
      '')
    Left = 171
    Top = 216
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PZAOSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object sqlGdprRezervacija: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_REZERVACIJA ('
      '   VPISAL_OSEBA_ID,'
      '   REZERVACIJA_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PREZERVACIJA_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 59
    Top = 216
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PREZERVACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object sqlGdprRacun: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_RACUN ('
      '   VPISAL_OSEBA_ID,'
      '   RACUN_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PRACUN_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 264
    Top = 160
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRACUN_ID'
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
  object sqlGdprNapotnica: TFDQuery
    ConnectionName = 'DBRECEPC'
    ResourceOptions.AssignedValues = [rvDirectExecute]
    ResourceOptions.DirectExecute = True
    SQL.Strings = (
      'INSERT INTO GDPR_NAPOTNICA ('
      '   VPISAL_OSEBA_ID,'
      '   NAPOTNICA_ID,'
      '   IZVOR,'
      '   VRSTA_OPERACIJE,'
      '   OPIS)'
      '   VALUES ('
      '   :POSEBA_ID,'
      '   :PNAPOTNICA_ID,'
      '   :PIZVOR,'
      '   :PVO,'
      '   :POPIS'
      '   )')
    Left = 267
    Top = 216
    ParamData = <
      item
        Name = 'POSEBA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PNAPOTNICA_ID'
        ParamType = ptInput
      end
      item
        Name = 'PIZVOR'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PVO'
        DataType = ftInteger
        ParamType = ptInput
        Value = '1'
      end
      item
        Name = 'POPIS'
        DataType = ftString
        ParamType = ptInput
      end>
  end
end
