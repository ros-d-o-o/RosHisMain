inherited dmVrstePrometaOsnova: TdmVrstePrometaOsnova
  Left = 530
  Top = 205
  object tblVrstePrometa: TwwTable
    ConnectionName = 'DBRECEPC'
    TableName = 'VRSTA_PROMETA'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 80
    Top = 40
    object tblVrstePrometaVRSTA_PROMETA_ID: TFloatField
      DisplayLabel = '`ifra'
      DisplayWidth = 10
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object tblVrstePrometaNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblVrstePrometaOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 30
      FieldName = 'OPOMBA'
      Visible = False
      Size = 30
    end
    object tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField
      FieldName = 'SKUPINA_PROMETA_ID'
      Visible = False
    end
    object tblVrstePrometaKONTO: TStringField
      FieldName = 'KONTO'
      Visible = False
      Size = 6
    end
  end
end
