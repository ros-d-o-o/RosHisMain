object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Kartica'
  ClientHeight = 89
  ClientWidth = 346
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 114
    Height = 13
    Caption = #352'tevilka kreditne kartice'
  end
  object Label2: TLabel
    Left = 72
    Top = 35
    Width = 50
    Height = 13
    Caption = 'Veljavnost'
  end
  object Label3: TLabel
    Left = 102
    Top = 62
    Width = 20
    Height = 13
    Caption = 'CVC'
  end
  object Edit1: TEdit
    Left = 128
    Top = 5
    Width = 209
    Height = 21
    TabOrder = 0
    OnKeyPress = Edit1KeyPress
  end
  object Edit2: TEdit
    Left = 128
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 1
    OnKeyPress = Edit2KeyPress
  end
  object Edit3: TEdit
    Left = 128
    Top = 59
    Width = 57
    Height = 21
    TabOrder = 2
  end
end
