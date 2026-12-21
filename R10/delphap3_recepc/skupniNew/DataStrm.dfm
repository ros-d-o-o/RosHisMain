inherited dmStrm: TdmStrm
  Left = 315
  Top = 366
  Height = 153
  Width = 344
  object sqlSTRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  * FROM STR_MESTO '
      'ORDER BY NAZIV')
    Left = 240
    Top = 32
  end
  object ProviderSTRM: TProvider
    DataSet = sqlSTRM
    Left = 168
    Top = 32
  end
  object tblSTRM: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderSTRM'
    AfterPost = tblSTRMAfterPost
    AfterDelete = tblSTRMAfterPost
    OnNewRecord = tblSTRMNewRecord
    OnReconcileError = tblSTRMReconcileError
    ValidateWithMask = True
    Left = 32
    Top = 32
    object tblSTRMSTR_MESTO_ID: TFloatField
      DisplayLabel = 'Strm'
      FieldName = 'STR_MESTO_ID'
    end
    object tblSTRMTIP_STR_MESTO: TFloatField
      DisplayLabel = 'Tip'
      FieldName = 'TIP_STR_MESTO'
    end
    object tblSTRMNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblSTRMPOD_NAZIV: TStringField
      DisplayLabel = 'Naziv 2'
      FieldName = 'POD_NAZIV'
      Size = 30
    end
    object tblSTRMNAS_ULICA: TStringField
      DisplayLabel = 'Naslov ulica'
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblSTRMNAS_POSTA: TStringField
      DisplayLabel = 'Naslov poata'
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblSTRMNAS_KRAJ: TStringField
      DisplayLabel = 'Naslov kraj'
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblSTRMTEL: TStringField
      DisplayLabel = 'Telefon'
      FieldName = 'TEL'
      Size = 15
    end
    object tblSTRMFAX: TStringField
      DisplayLabel = 'Telefax'
      FieldName = 'FAX'
      Size = 15
    end
    object tblSTRMDIREKTOR: TStringField
      DisplayLabel = 'Direktor'
      FieldName = 'DIREKTOR'
      Size = 30
    end
    object tblSTRMOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblSTRMOCE_STR_MESTO_ID: TFloatField
      DisplayLabel = 'Obrat'
      FieldName = 'OCE_STR_MESTO_ID'
    end
  end
  object dsStrm: TwwDataSource
    DataSet = tblSTRM
    Left = 96
    Top = 32
  end
end
