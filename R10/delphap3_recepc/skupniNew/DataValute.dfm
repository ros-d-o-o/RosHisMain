inherited dmValute: TdmValute
  Left = 265
  Top = 292
  Width = 383
  object sqlValute: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM VALUTA'
      'ORDER BY NAZIV')
    Left = 288
    Top = 32
  end
  object ProviderValute: TProvider
    DataSet = sqlValute
    Left = 192
    Top = 32
  end
  object tblValute: TwwClientDataSet
    ProviderName = 'ProviderValute'
    AfterPost = tblValuteAfterPost
    AfterDelete = tblValuteAfterDelete
    OnReconcileError = tblValuteReconcileError
    ValidateWithMask = True
    Left = 24
    Top = 32
    object tblValuteVALUTA_ID: TFloatField
      DisplayLabel = 'Valuta'
      FieldName = 'VALUTA_ID'
    end
    object tblValuteOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object tblValuteNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblValuteEM: TFloatField
      FieldName = 'EM'
    end
    object tblValuteTIP_PLACILO_ID: TFloatField
      DisplayLabel = 'Tip plaila'
      FieldName = 'TIP_PLACILO_ID'
    end
  end
  object dsValute: TwwDataSource
    DataSet = tblValute
    Left = 104
    Top = 32
  end
end
