object dmKronolog: TdmKronolog
  OnCreate = dmKronologCreate
  Left = 200
  Top = 108
  Height = 150
  Width = 164
  object dbKronologija: TFDConnection
    ConnectionDefName = 'RCP0'
    Connected = True
    ConnectionName = 'dbKronolog'
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=rcp0/rcp0')

    TxOptions.Isolation = xiDirtyRead
    Left = 48
    Top = 24
  end
end
