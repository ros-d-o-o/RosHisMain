object FrmMain: TFrmMain
  Left = 388
  Top = 103
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'FDS <-> ROS'
  ClientHeight = 533
  ClientWidth = 517
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Icon.Data = {
    0000010001002020100000000000E80200001600000028000000200000004000
    0000010004000000000080020000000000000000000000000000000000000000
    000000008000008000000080800080000000800080008080000080808000C0C0
    C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000330000000000000000000000033303303303300000000000000
    0003303330333003003300000000000000033003330330002333000000000000
    0030000033003033333000000000000033333330000003330003330000000803
    33333333333333300233330000000F033333333333333302333BB03000004F83
    33333333333333333BB003BB00004FF3333333333333B33BB0033BBB00004FF3
    33333333B3BB3BB0033BBBB000004FF83B333B3B3B3BBBB03BBBBB0300F04FFF
    33B3B3B3BBBBBBBBBBBB00330FF04FFF8B3B3333BBBBBBBBBB0033330FF044FF
    F8BBB03033BBBBB330333330FFF444FFF8BB0BB3003B330003333330FF44444F
    F88B3BBB300000033333B33FFF44444FFF3BB0BBB3000333B33BB38FF4444444
    FF003B0BB333333BBBBBB3FFF44444444FF00030BBBBBBBBBBBBBBFF44444444
    0000000303BBB3300000BFF444444400000000000000000000000FF444440000
    0000000000000000000000444444000000000000000000000000000044440000
    0000000000000000000000000444000000000000000000000000000000040000
    000000000000000000000000000000000000000000000000000000000000FFFF
    FFFFFFFFFFFFFFFF1FFFFF8003FFFC0000FFF800007FF800007FE000003F0000
    001F0000001F0000000F00000007000000070000000000000000000000000000
    00000000000000000000000000000000000000000000000000000000000000C0
    00000FE01F003FFFFF80FFFFFFC0FFFFFFF0FFFFFFF8FFFFFFFEFFFFFFFF}
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 400
    Top = 8
    Width = 113
    Height = 25
    Caption = 'Daj v InBuffer'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 8
    Top = 8
    Width = 385
    Height = 21
    TabOrder = 1
  end
  object MemoLog: TMemo
    Left = 8
    Top = 88
    Width = 505
    Height = 121
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 8454143
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object MemoOut: TMemo
    Left = 8
    Top = 216
    Width = 505
    Height = 153
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 3
  end
  object Button2: TButton
    Left = 400
    Top = 40
    Width = 113
    Height = 25
    Caption = 'Daj v OutBuffer'
    TabOrder = 4
    OnClick = Button2Click
  end
  object PnlDebug: TPanel
    Left = 8
    Top = 32
    Width = 113
    Height = 49
    TabOrder = 5
    object ApdStatusLight1: TApdStatusLight
      Left = 8
      Top = 8
      Width = 13
      Height = 13
      Lit = False
    end
    object ApdStatusLight2: TApdStatusLight
      Left = 8
      Top = 24
      Width = 13
      Height = 13
      Lit = False
    end
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 19
      Height = 13
      Caption = 'Rxd'
    end
    object Label2: TLabel
      Left = 24
      Top = 24
      Width = 18
      Height = 13
      Caption = 'Txd'
    end
  end
  object Memo1: TMemo
    Left = 8
    Top = 368
    Width = 505
    Height = 145
    Lines.Strings = (
      'Memo1')
    TabOrder = 6
  end
  object ApdComPort: TApdComPort
    Baud = 9600
    InSize = 8192
    OutSize = 8192
    AutoOpen = False
    TraceName = 'APRO.TRC'
    LogName = 'APRO.LOG'
    OnTriggerAvail = ApdComPortTriggerAvail
    Left = 128
    Top = 40
  end
  object TimerMain: TTimer
    Enabled = False
    Interval = 47
    OnTimer = TimerMainTimer
    Left = 176
    Top = 40
  end
  object TimerOut: TTimer
    Enabled = False
    Interval = 110
    OnTimer = TimerOutTimer
    Left = 232
    Top = 40
  end
  object TimeOut: TTimer
    Enabled = False
    Interval = 4000
    OnTimer = TimeOutTimer
    Left = 280
    Top = 40
  end
  object Controller: TApdSLController
    ComPort = ApdComPort
    Lights.TXDLight = ApdStatusLight2
    Lights.RXDLight = ApdStatusLight1
    Left = 352
    Top = 40
  end
end
