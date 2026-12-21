object dmRecepcija: TdmRecepcija
  OldCreateOrder = True
  OnCreate = dmRecepcijaCreate
  Height = 132
  Width = 204
  object dbRecepcija: TFDConnection
    ConnectionName = 'dbRecepc'
    Params.Strings = (
      'USER NAME=rcp0/rcp0'
      '')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 48
    Top = 24
  end
  object dbSkupni: TFDConnection
    ConnectionName = 'SKUPNI'
    Params.Strings = (
      'USER NAME=RCP0/RCP0')
    TxOptions.Isolation = xiDirtyRead
    LoginPrompt = False
    Left = 120
    Top = 24
  end
end
