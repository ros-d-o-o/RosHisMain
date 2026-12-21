object DmEma: TDmEma
  OldCreateOrder = True
  OnCreate = DmEmaCreate
  Height = 207
  Width = 215
  object sqlLojalnost_Natakar: TFDQuery
    BeforeOpen = sqlLojalnost_NatakarBeforeOpen
    ConnectionName = 'GASTRO'
    SQL.Strings = (
      'SELECT * FROM LOJALNOST_NATAKAR'
      'WHERE NATAKAR_ID=:Natakar'
      'ORDER BY OPOMBA')
    Left = 56
    Top = 40
    ParamData = <
      item
        Name = 'Natakar'
        DataType = ftInteger
      end>
  end
  object LDLojalnost_Natakar: TwwLookupDialog
    Selected.Strings = (
      'OPOMBA'#9'30'#9'OPOMBA'#9'F'
      'BONITETNI_RAZRED'#9'6'#9'RAZRED'#9'F')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    Options = []
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlLojalnost_Natakar
    Caption = 'BONITETNI RAZRED'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    OnInitDialog = LDLojalnost_NatakarInitDialog
    Left = 136
    Top = 40
  end
end
