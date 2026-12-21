object dmAIOsnova: TdmAIOsnova
  OldCreateOrder = True
  OnCreate = dmAICreate
  Height = 150
  Width = 215
  object tblAi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM AUTOINC')
    Left = 72
    Top = 40
  end
end
