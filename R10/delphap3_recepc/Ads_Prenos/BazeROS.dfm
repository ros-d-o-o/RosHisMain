object dmBazeROS: TdmBazeROS
  OnCreate = dmBazeFaktureCreate
  Left = 287
  Top = 489
  Height = 154
  Width = 348
  object dbRecepcija: TFDConnection
    ConnectionDefName = 'RCP0'
    ConnectionName = 'DBRECEPC'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      '')

    TxOptions.Isolation = xiDirtyRead
    Left = 44
    Top = 24
  end
  object Timer: TTimer
    Enabled = False
    Interval = 60000
    OnTimer = TimerTimer
    Left = 228
    Top = 12
  end
end
