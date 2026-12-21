object dmAI_Rac: TdmAI_Rac
  OldCreateOrder = True
  OnCreate = dmAICreate
  Height = 150
  Width = 214
  object tblAI: TFDQuery
    ConnectionName = 'DBRECEPC'
    Left = 132
    Top = 40
  end
end
