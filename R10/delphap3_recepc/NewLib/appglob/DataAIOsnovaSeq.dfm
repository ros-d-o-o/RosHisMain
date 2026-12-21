object dmAIOsnovaSeq: TdmAIOsnovaSeq
  OnCreate = dmAICreate
  Left = 350
  Top = 128
  Height = 150
  Width = 215
  object tblAI: TFDTable
    AfterPost = tblAIAfterPost
    ConnectionName = 'DBZDR'
    IndexFieldNames = 'ZAPOREDNA_STEVILKA'
    TableName = 'AUTOINCZDR'
    Left = 80
    Top = 40
  end
end
