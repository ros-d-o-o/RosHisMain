object dmRecpGlob: TdmRecpGlob
  OnCreate = dmRecpGlobCreate
  Left = 223
  Top = 195
  Height = 150
  Width = 215
  object tblStrMesta: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'STR_MESTO'
    Left = 40
    Top = 32
    object tblStrMestaSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object tblStrMestaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblStrMestaTIP_STR_MESTO: TFloatField
      FieldName = 'TIP_STR_MESTO'
    end
    object tblStrMestaOCE_STR_MESTO_ID: TFloatField
      FieldName = 'OCE_STR_MESTO_ID'
    end
  end
end
