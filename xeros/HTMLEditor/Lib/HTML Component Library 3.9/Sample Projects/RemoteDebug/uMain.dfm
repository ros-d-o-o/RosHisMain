object Form42: TForm42
  Left = 0
  Top = 0
  Caption = 'Script Debugger Client'
  ClientHeight = 224
  ClientWidth = 485
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 32
    Top = 21
    Width = 22
    Height = 13
    Caption = 'Host'
  end
  object Label2: TLabel
    Left = 32
    Top = 77
    Width = 20
    Height = 13
    Caption = 'Port'
  end
  object Label3: TLabel
    Left = 136
    Top = 77
    Width = 46
    Height = 13
    Caption = 'Password'
  end
  object HostEdit: TEdit
    Left = 32
    Top = 40
    Width = 289
    Height = 21
    TabOrder = 0
    Text = 'localhost'
  end
  object PortEdit: TEdit
    Left = 32
    Top = 96
    Width = 73
    Height = 21
    TabOrder = 1
    Text = '2880'
  end
  object CheckBox1: TCheckBox
    Left = 32
    Top = 136
    Width = 185
    Height = 17
    Caption = 'Intercept all scripts'
    TabOrder = 2
  end
  object Button1: TButton
    Left = 32
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Connect'
    TabOrder = 3
    OnClick = Button1Click
  end
  object PassEdit: TEdit
    Left = 136
    Top = 96
    Width = 121
    Height = 21
    PasswordChar = '*'
    TabOrder = 4
    Text = '12345'
  end
end
