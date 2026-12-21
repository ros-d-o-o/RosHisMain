object dmStoritveRezervacije: TdmStoritveRezervacije
  OldCreateOrder = True
  Height = 157
  Width = 276
  object sqlStor_rez: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select VRSTA_STORITVE,STORITEV_ID,CENIK_AI,CENA,VALUTA_ID,POGODB' +
        'A_ID,DATUM'
      'from REZERV_STORITVE_DNEVNI'
      'where REZERVACIJA_ID = :Rez'
      '  and DOLOCILO_ID = :Dol'
      '  and VRSTA_STORITVE = :Vrst'
      'order by DATUM')
    Left = 74
    Top = 14
    ParamData = <
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dol'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Vrst'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlStor_rezVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStor_rezSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStor_rezCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
    object sqlStor_rezCENA: TFloatField
      FieldName = 'CENA'
    end
    object sqlStor_rezVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlStor_rezPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
    end
    object sqlStor_rezDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
      Required = True
    end
  end
end
