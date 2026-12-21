object dmBazeROS: TdmBazeROS
  OldCreateOrder = False
  OnCreate = dmBazeFaktureCreate
  Height = 169
  Width = 349
  object dbRecepcija: TFDConnection
    ConnectionName = 'DBRECEPC'
    Params.Strings = (
      'USER NAME=RCPS'
      'PASSWORD=RCPS')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 40
    Top = 14
  end
  object dbGastro: TFDConnection
    ConnectionName = 'GASTRO'
    Params.Strings = (
      'USER NAME=GAST0'
      'PASSWORD=GAST0')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 104
    Top = 14
  end
  object Timer: TTimer
    Enabled = False
    Interval = 60000
    OnTimer = TimerTimer
    Left = 52
    Top = 68
  end
  object dbZdravstvo: TFDConnection
    ConnectionName = 'DBZDR'
    Params.Strings = (
      'USER NAME=ZDR0'
      'PASSWORD=ZDR0')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 172
    Top = 12
  end
  object dbKronologija: TFDConnection
    ConnectionName = 'dbKronolog'
    Params.Strings = (
      'USER NAME=RCP0'
      'PASSWORD=RCP0')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 246
    Top = 14
  end
  object sqlRecon: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM  IMPULZI_AI')
    Left = 115
    Top = 67
  end
end
