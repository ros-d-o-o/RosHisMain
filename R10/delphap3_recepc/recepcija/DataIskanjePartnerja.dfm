object dmIskanjePartnerja: TdmIskanjePartnerja
  OldCreateOrder = True
  Height = 162
  Width = 215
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
    Caption = 'Iskanje'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecUpperCase
    Left = 36
    Top = 76
  end
end
