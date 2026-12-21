object dmJS: TdmJS
  OldCreateOrder = True
  Height = 150
  Width = 215
  object tblJS: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'JEZIKOVNA_SKUPINA'
    Left = 40
    Top = 52
    object tblJSJEZIKOVNA_SKUPINA: TFloatField
      FieldName = 'JEZIKOVNA_SKUPINA'
    end
    object tblJSNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
  end
  object dsJS: TDataSource
    DataSet = tblJS
    Left = 128
    Top = 52
  end
end
