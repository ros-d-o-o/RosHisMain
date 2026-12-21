object modulSALTO: TmodulSALTO
  Left = 0
  Top = 0
  BorderStyle = bsNone
  ClientHeight = 255
  ClientWidth = 377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object SALTOClientSocket: TClientSocket
    Active = False
    ClientType = ctNonBlocking
    Host = '192.168.2.36'
    Port = 8000
    OnConnecting = SALTOClientSocketConnecting
    OnConnect = SALTOClientSocketConnect
    OnDisconnect = SALTOClientSocketDisconnect
    OnRead = SALTOClientSocketRead
    OnError = SALTOClientSocketError
    Left = 64
    Top = 88
  end
  object AckTimer: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = AckTimerTimer
    Left = 184
    Top = 64
  end
  object ConnectTimer: TTimer
    Enabled = False
    Interval = 5000
    OnTimer = ConnectTimerTimer
    Left = 184
    Top = 120
  end
  object MessageRecieveTimer: TTimer
    Enabled = False
    Interval = 50000
    OnTimer = MessageRecieveTimerTimer
    Left = 184
    Top = 184
  end
end
