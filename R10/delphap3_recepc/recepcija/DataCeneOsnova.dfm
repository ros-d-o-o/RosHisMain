object dmCeneOsnova: TdmCeneOsnova
  OldCreateOrder = True
  OnCreate = dmCeneOsnovaCreate
  Height = 140
  Width = 215
  object tblCene: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'SES_CENIK_AI;VALUTA_ID'
    TableName = 'CENIK_VR'
    Left = 52
    Top = 30
    object tblCeneSES_CENIK_AI: TFloatField
      FieldName = 'SES_CENIK_AI'
    end
    object tblCeneVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object tblCeneCENA: TFloatField
      FieldName = 'CENA'
    end
  end
end
