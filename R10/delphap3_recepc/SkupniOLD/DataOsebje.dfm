inherited dmOsebje: TdmOsebje
  Left = 546
  Top = 121
  inherited tblOsebje: TwwTable
    AfterPost = tblOsebjeAfterPost
    Left = 40
    Top = 24
  end
  object dsOsebje: TwwDataSource
    DataSet = tblOsebje
    Left = 96
    Top = 24
  end
  object sqlzdravniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from osebje where reg_st_zdravnik>0')
    ValidateWithMask = True
    Left = 40
    Top = 72
    object sqlzdravnikiNAZIV: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV'

      Size = 50
    end
    object sqlzdravnikiFUNKCIJA: TFloatField
      DisplayWidth = 10
      FieldName = 'FUNKCIJA'

    end
    object sqlzdravnikiOSEBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID'

    end
    object sqlzdravnikiKAD_NORMATIV: TStringField
      DisplayWidth = 5
      FieldName = 'KAD_NORMATIV'

      Size = 5
    end
    object sqlzdravnikiREG_ST_ZDRAVNIK: TFloatField
      DisplayWidth = 10
      FieldName = 'REG_ST_ZDRAVNIK'

    end
  end
  object ldzdravniki: TwwLookupDialog
    Selected.Strings = (
      'NAZIV'#9'50'#9'NAZIV'
      'FUNKCIJA'#9'10'#9'FUNKCIJA'
      'OSEBA_ID'#9'10'#9'OSEBA_ID'
      'KAD_NORMATIV'#9'5'#9'KAD_NORMATIV'
      'REG_ST_ZDRAVNIK'#9'10'#9'REG_ST_ZDRAVNIK')
    GridTitleAlignment = taLeftJustify
    GridColor = clWhite
    GridOptions = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgPerfectRowFit]
    LookupTable = sqlzdravniki
    Caption = 'Lookup'
    MaxWidth = 0
    MaxHeight = 209
    CharCase = ecNormal
    Left = 104
    Top = 72
  end
end
