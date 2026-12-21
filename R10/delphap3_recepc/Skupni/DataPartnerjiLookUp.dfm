object dmPartnerjiLookUp: TdmPartnerjiLookUp
  OnCreate = dmPartnerjiLookUpCreate
  Left = 290
  Top = 241
  Height = 192
  Width = 312
  object tblPartnerji: TwwClientDataSet
    ProviderName = 'ProviderPartnerji'
    ValidateWithMask = True
    Left = 32
    Top = 24
  end
  object ProviderPartnerji: TProvider
    DataSet = sqlPartnerji
    Left = 104
    Top = 24
  end
  object sqlPartnerji: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT NAZIV, PARTNER_ID, TIP_PARTNER, NAS_ULICA, POSTA_ID, NAZI' +
        'VPOSTA, DAVCNASTEVILKA,PROVIZIJA, DOB_ROK_PLA'
      'FROM PARTNER WHERE PARTNER_ID > 0'
      '')
    Left = 176
    Top = 24
  end
  object IsciPartner: TwwLookupDialog
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = tblPartnerji
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    UserButton1Caption = '`ifra'
    UserButton2Caption = 'Davna'
    OnUserButton1Click = IsciPartnerUserButton1Click
    OnUserButton2Click = IsciPartnerUserButton2Click
    Left = 248
    Top = 16
  end
  object dsPartnerji: TwwDataSource
    DataSet = tblPartnerji
    Left = 48
    Top = 72
  end
end
