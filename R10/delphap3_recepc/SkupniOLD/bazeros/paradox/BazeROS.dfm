object dmBazeROS: TdmBazeROS
  OnCreate = dmBazeFaktureCreate
  Left = 302
  Top = 154
  Height = 178
  Width = 390
  object dbFakt: TFDConnection
    ConnectionDefName = 'FAKT'
    Connected = True
    ConnectionName = 'FAKTURE'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=FAK0/FAK0')

    TxOptions.Isolation = xiDirtyRead
    Left = 36
    Top = 24
  end
  object dbRecepcija: TFDConnection
    ConnectionDefName = 'RECEPCIJA'
    Connected = True
    ConnectionName = 'DBRECEPC'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=RCP0/RCP0')

    TxOptions.Isolation = xiDirtyRead
    Left = 96
    Top = 24
  end
  object dbGastro: TFDConnection
    ConnectionDefName = 'GASTRODB'
    Connected = True
    ConnectionName = 'GASTRO'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=GAST0/GAST0')

    TxOptions.Isolation = xiDirtyRead
    Left = 160
    Top = 24
  end
  object dbSkupni: TFDConnection
    ConnectionDefName = 'BAZASKUPNI'
    Connected = True
    ConnectionName = 'SKUPNI'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=SKUP0/SKUP0')

    TxOptions.Isolation = xiDirtyRead
    Left = 216
    Top = 24
  end
  object dbRecepcija1: TFDConnection
    ConnectionDefName = 'RECEPCIJA1'
    ConnectionName = 'DBRECEPC1'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=RCP0/RCP0')

    TxOptions.Isolation = xiDirtyRead
    Left = 280
    Top = 24
  end
  object Timer: TTimer
    Enabled = False
    Interval = 60000
    OnTimer = TimerTimer
    Left = 340
    Top = 28
  end
  object dbZdravstvo: TFDConnection
    ConnectionDefName = 'ZDRAVSTVO'
    Connected = True
    ConnectionName = 'DBZDR'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=ZDR0/ZDR0'
      '')

    TxOptions.Isolation = xiDirtyRead
    Left = 36
    Top = 88
  end
  object dbPSR: TFDConnection
    ConnectionDefName = 'PSRDB'
    Connected = True
    ConnectionName = 'PSR'
    HandleShared = True
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=PSR0/PSR0')

    TxOptions.Isolation = xiDirtyRead
    Left = 96
    Top = 88
  end
end
