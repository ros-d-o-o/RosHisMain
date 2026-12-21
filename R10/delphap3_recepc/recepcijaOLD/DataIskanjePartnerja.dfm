object dmIskanjePartnerja: TdmIskanjePartnerja
  Left = 232
  Top = 186
  Height = 162
  Width = 215
  object tblPartnerji: TwwTable
    Active = True
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'NAZIV'
    TableName = 'PARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 40
    Top = 20
    object tblPartnerjiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Required = True
    end
    object tblPartnerjiNAZIV: TStringField
      FieldName = 'NAZIV'
      Required = True
      Size = 40
    end
    object tblPartnerjiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblPartnerjiPOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblPartnerjiKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'
      Size = 40
    end
    object tblPartnerjiNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 30
    end
    object tblPartnerjiPROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object tblPartnerjiNAC_OBRACUN: TFloatField
      FieldName = 'NAC_OBRACUN'
    end
    object tblPartnerjiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
  end
  object tblPartnerjiPom: TwwTable
    Active = True
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'NAZIV'
    TableName = 'PARTNER'
    SyncSQLByRange = True
    NarrowSearch = False
    ValidateWithMask = True
    Left = 120
    Top = 20
  end
  object sdIskanje: TwwSearchDialog
    Selected.Strings = (
      'NAZIV'#9'40'#9'NAZIV'
      'NAS_ULICA'#9'30'#9'Naslov'
      'POSTA_ID'#9'9'#9'Poata'
      'NAZIVPOSTA'#9'30'#9'Kraj')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = [opShowOKCancel]
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    SearchTable = tblPartnerji
    ShadowSearchTable = tblPartnerjiPom
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 36
    Top = 76
  end
end
