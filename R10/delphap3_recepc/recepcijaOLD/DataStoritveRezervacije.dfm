object dmStoritveRezervacije: TdmStoritveRezervacije
  OldCreateOrder = True
  Height = 157
  Width = 276
  object sqlStor_rez: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRSTA_STORITVE,STORITEV_ID,CENIK_AI,CENA,VALUTA_ID,POGODB' +
        'A_ID'
      'from REZERV_STORITVE'
      'where REZERVACIJA_ID = :Rez'
      '  and DOLOCILO_ID = :Dol'
      '  and VRSTA_STORITVE = :Vrst'
      '')
    Left = 74
    Top = 14
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Dol'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Vrst'
        ParamType = ptUnknown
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
  end
end
