object dmBazeROS: TdmBazeROS
  OldCreateOrder = False
  OnCreate = dmBazeFaktureCreate
  Height = 169
  Width = 349
  object dbRecepcija: TFDConnection
    ConnectionDefName = 'RCP0'
    ConnectionName = 'DBRECEPC'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=RCPS'
      'PASSWORD=RCPS')

    TxOptions.Isolation = xiDirtyRead
    Left = 42
    Top = 14
  end
  object dbGastro: TFDConnection
    ConnectionDefName = 'GAST0'
    ConnectionName = 'GASTRO'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=GAST0'
      'PASSWORD=GAST0')

    TxOptions.Isolation = xiDirtyRead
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
    ConnectionDefName = 'ZDR0'
    ConnectionName = 'DBZDR'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=ZDR0'
      'PASSWORD=ZDR0')

    TxOptions.Isolation = xiDirtyRead
    Left = 172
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
