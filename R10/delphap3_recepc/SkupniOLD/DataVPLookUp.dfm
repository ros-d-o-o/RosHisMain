object dmVPLookUp: TdmVPLookUp
  OnCreate = dmVPLookUpCreate
  Left = 243
  Top = 253
  Height = 178
  Width = 368
  object IsciVP: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblVrstePrometa
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    UserButton1Caption = 'Oznaka'
    UserButton2Caption = 'Naziv'
    Left = 248
    Top = 24
  end
  object sqlVrstePrometa: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  * FROM VRSTA_PROMETA')
    Left = 192
    Top = 64
  end
  object ProviderVrstePrometa: TProvider
    DataSet = sqlVrstePrometa
    OnGetData = ProviderVrstePrometaGetData
    Left = 120
    Top = 16
  end
  object tblVrstePrometa: TwwClientDataSet
    ProviderName = 'ProviderVrstePrometa'
    ValidateWithMask = True
    Left = 32
    Top = 40
    object tblVrstePrometaSKUPINA_PROMETA_ID: TFloatField
      FieldName = 'SKUPINA_PROMETA_ID'
    end
    object tblVrstePrometaVRSTA_PROMETA_ID: TFloatField
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object tblVrstePrometaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblVrstePrometaOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 30
    end
    object tblVrstePrometaKONTO: TStringField
      FieldName = 'KONTO'
      Size = 6
    end
  end
  object dsVP: TwwDataSource
    DataSet = tblVrstePrometa
    Left = 32
    Top = 96
  end
end
