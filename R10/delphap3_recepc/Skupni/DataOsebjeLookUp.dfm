object dmOsebjeLookUp: TdmOsebjeLookUp
  OnCreate = dmOsebjeLookUpCreate
  Left = 249
  Top = 195
  Height = 191
  Width = 276
  object tblOsebje: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderOsebje'
    ValidateWithMask = True
    Left = 32
    Top = 24
  end
  object ProviderOsebje: TProvider
    DataSet = sqlOsebje
    OnGetData = ProviderOsebjeGetData
    Left = 120
    Top = 16
  end
  object sqlOsebje: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT OSEBA_ID,NAZIV,PRIVILEGIJI  FROM OSEBJE')
    Left = 112
    Top = 80
  end
  object IsciOsebje: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblOsebje
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    Left = 224
    Top = 24
  end
end
