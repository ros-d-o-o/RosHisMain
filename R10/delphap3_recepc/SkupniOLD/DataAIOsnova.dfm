object dmAIOsnova: TdmAIOsnova
  OnCreate = dmAICreate
  Left = 375
  Top = 203
  Height = 150
  Width = 215
  object tblAI: TFDTable
    ConnectionName = 'DBRECEPC'
    IndexFieldNames = 'ZAPOREDNA_STEVILKA'
    TableName = 'AUTOINC'
    Left = 56
    Top = 40
  end
end
