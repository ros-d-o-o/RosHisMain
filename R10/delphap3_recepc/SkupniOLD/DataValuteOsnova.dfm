inherited dmValuteOsnova: TdmValuteOsnova
  object tblValute: TwwTable
    OnNewRecord = tblValuteNewRecord
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'VALUTA_ID'
    TableName = 'VALUTA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 32
    Top = 32
    object tblValuteVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Required = True
    end
    object tblValuteOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblValuteNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblValuteEM: TFloatField
      DisplayWidth = 10
      FieldName = 'EM'
    end
    object tblValuteTIP_PLACILO_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PLACILO_ID'
    end
  end
  object sqlNazivValute: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT VALUTA_ID, OZNAKA, NAZIV FROM VALUTA'
      'WHERE VALUTA_ID=:0')
    Left = 80
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = '0'
        ParamType = ptUnknown
      end>
    object sqlNazivValuteVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object sqlNazivValuteOZNAKA: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlNazivValuteNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 40
    end
  end
  object sqlValute: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT OZNAKA, VALUTA_ID, NAZIV FROM VALUTA')
    Left = 144
    Top = 40
    object FloatField1: TFloatField
      FieldName = 'VALUTA_ID'

    end
    object StringField1: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
    object StringField2: TStringField
      FieldName = 'NAZIV'

      Size = 40
    end
  end
end
