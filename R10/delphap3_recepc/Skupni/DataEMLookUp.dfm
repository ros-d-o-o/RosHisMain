object dmEMLookUp: TdmEMLookUp
  OnCreate = dmEMLookUpCreate
  Left = 285
  Top = 192
  Height = 183
  Width = 364
  object IsciEM: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblEM
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    UserButton1Caption = 'Oznaka'
    UserButton2Caption = 'Naziv'
    OnUserButton1Click = IsciEMUserButton1Click
    OnUserButton2Click = IsciEMUserButton2Click
    OnInitDialog = IsciEMInitDialog
    Left = 224
    Top = 24
  end
  object sqlEM: TFDQuery
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT  EMERE_ID, ENOTA_NAZIV, NAZIV FROM EMEREDAT')
    Left = 168
    Top = 24
  end
  object ProviderEM: TProvider
    DataSet = sqlEM
    OnGetData = ProviderEMGetData
    Left = 104
    Top = 24
  end
  object tblEM: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderEM'
    ValidateWithMask = True
    Left = 32
    Top = 24
  end
  object dsEM: TwwDataSource
    DataSet = tblEM
    Left = 32
    Top = 80
  end
end
