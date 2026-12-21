object dmAIOsnovaSeq: TdmAIOsnovaSeq
  OldCreateOrder = True
  OnCreate = dmAICreate
  Height = 140
  Width = 215
  object tblAi: TFDQuery
    ConnectionName = 'GASTRO'
    Left = 72
    Top = 40
  end
end
