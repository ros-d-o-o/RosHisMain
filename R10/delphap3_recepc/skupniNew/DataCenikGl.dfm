inherited dmCenikGl: TdmCenikGl
  Left = 272
  Top = 256
  Width = 300
  object sqlCenikGl: TFDQuery
    BeforeOpen = sqlCenikGlBeforeOpen
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT *  FROM CENIKGL'
      'WHERE STROSKOVNO_ID=:Strm')
    Params.Data = {01000100045374726D00030400000000000000}
    Left = 216
    Top = 40
  end
  object ProviderCenikGl: TProvider
    DataSet = sqlCenikGl
    Left = 152
    Top = 40
  end
  object dsCenikGl: TwwDataSource
    DataSet = tblCenikGl
    Left = 88
    Top = 40
  end
  object tblCenikGl: TwwClientDataSet
    ProviderName = 'ProviderCenikGl'
    AfterPost = tblCenikGlAfterPost
    AfterDelete = tblCenikGlAfterDelete
    OnNewRecord = tblCenikGlNewRecord
    OnReconcileError = tblCenikGlReconcileError
    ValidateWithMask = True
    Left = 32
    Top = 40
    object tblCenikGlCENIK_ID: TFloatField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK_ID'
    end
    object tblCenikGlSTROSKOVNO_ID: TFloatField
      DisplayLabel = 'Strm'
      FieldName = 'STROSKOVNO_ID'
    end
    object tblCenikGlNazivstrm: TStringField
      FieldName = 'Naziv strm'
      LookupDataSet = dmStrm.tblSTRM
      LookupKeyFields = 'STR_MESTO_ID'
      LookupResultField = 'NAZIV'
      KeyFields = 'STROSKOVNO_ID'
      Size = 30
      Lookup = True
    end
    object tblCenikGlDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
    end
    object tblCenikGlNAZIV: TStringField
      DisplayLabel = 'Naziv'
      FieldName = 'NAZIV'
    end
    object tblCenikGlOPISCENIKA: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'OPISCENIKA'
      Size = 240
    end
  end
end
