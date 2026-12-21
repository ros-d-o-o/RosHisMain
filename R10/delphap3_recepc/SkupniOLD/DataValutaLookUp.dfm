object dmValuteLookUp: TdmValuteLookUp
  OnCreate = dmValuteLookUpCreate
  Left = 268
  Top = 182
  Height = 159
  Width = 279
  object sqlValute: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT VALUTA_ID,OZNAKA, NAZIV, EM FROM VALUTA')
    Left = 168
    Top = 24
  end
  object ProviderValute: TProvider
    DataSet = sqlValute
    OnGetData = ProviderValuteGetData
    Left = 104
    Top = 24
  end
  object IsciValuta: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblValute
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    UserButton1Caption = 'Oznaka'
    UserButton2Caption = 'Naziv'
    OnUserButton1Click = IsciValutaUserButton1Click
    OnUserButton2Click = IsciValutaUserButton2Click
    OnInitDialog = IsciValutaInitDialog
    Left = 224
    Top = 24
  end
  object tblValute: TwwClientDataSet
    Active = True
    ProviderName = 'ProviderValute'
    ValidateWithMask = True
    Left = 32
    Top = 24
  end
end
