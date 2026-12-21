object dmSTRMLookUp: TdmSTRMLookUp
  OnCreate = dmSTRMLookUpCreate
  Left = 326
  Top = 290
  Height = 286
  Width = 352
  object tblSTRM: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderSTRM'
    ValidateWithMask = True
    Left = 32
    Top = 8
  end
  object ProviderSTRM: TProvider
    DataSet = sqlSTRM
    Left = 104
    Top = 8
  end
  object sqlSTRM: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT  STR_MESTO_ID,TIP_STR_MESTO, NAZIV, KNJIG_SIFRA'
      'FROM STR_MESTO '
      'ORDER BY NAZIV')
    Left = 176
    Top = 8
  end
  object dsSTRM: TwwDataSource
    DataSet = tblSTRM
    Left = 80
    Top = 56
  end
  object IsciSTRM: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'30'#9'NAZIV'
      'STR_MESTO_ID'#9'10'#9'STR_MESTO_ID'
      'TIP_STR_MESTO'#9'10'#9'TIP_STR_MESTO'
      'KNJIG_SIFRA'#9'15'#9'KNJIG_SIFRA')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblSTRM
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = '`ifra'
    UserButton2Caption = 'Naziv'
    OnUserButton1Click = IsciSTRMUserButton1Click
    OnUserButton2Click = IsciSTRMUserButton2Click
    OnInitDialog = IsciSTRMInitDialog
    Left = 248
    Top = 16
  end
end
