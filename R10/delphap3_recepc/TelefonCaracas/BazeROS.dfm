object dmBazeROS: TdmBazeROS
  OnCreate = dmBazeFaktureCreate
  Left = 494
  Top = 353
  Height = 236
  Width = 348
  object dbRecepcija: TFDConnection
    ConnectionName = 'DBRECEPC'
    DriverName = 'ORACLE'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=RCP0'
      'PASSWORD=RCP0'
      'SERVER NAME=ROS')

    TxOptions.Isolation = xiDirtyRead
    Left = 42
    Top = 28
  end
  object Timer: TTimer
    Enabled = False
    Interval = 60000
    OnTimer = TimerTimer
    Left = 228
    Top = 12
  end
  object dbKronologija: TFDConnection
    ConnectionDefName = 'RCP0'
    ConnectionName = 'dbKronolog'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=RCP0'
      'PASSWORD=RCP0')

    TxOptions.Isolation = xiDirtyRead
    Left = 272
    Top = 32
  end
  object sqlRecon: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM  IMPULZI_AI')
    Left = 147
    Top = 91
  end
end
