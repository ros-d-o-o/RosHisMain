object Form_Main: TForm_Main
  Left = 195
  Top = 111
  Width = 677
  Height = 234
  Caption = 'LCC Tool Test'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 6
    Top = 16
    Width = 66
    Height = 13
    Caption = 'DEI Filename:'
  end
  object Edit1: TEdit
    Left = 78
    Top = 12
    Width = 583
    Height = 21
    TabOrder = 0
  end
  object GroupBox1: TGroupBox
    Left = 6
    Top = 42
    Width = 655
    Height = 55
    Caption = 'Sale'
    TabOrder = 1
    object Button2: TButton
      Left = 12
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Create File'
      TabOrder = 0
      OnClick = Button2Click
    end
    object Button1: TButton
      Left = 96
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Execute File'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button3: TButton
      Left = 180
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Info'
      TabOrder = 2
      OnClick = Button3Click
    end
  end
  object GroupBox2: TGroupBox
    Left = 6
    Top = 108
    Width = 655
    Height = 55
    Caption = 'Info'
    TabOrder = 2
    object Button4: TButton
      Left = 12
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Create File'
      TabOrder = 0
      OnClick = Button4Click
    end
    object Button5: TButton
      Left = 96
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Execute File'
      TabOrder = 1
      OnClick = Button5Click
    end
    object Button6: TButton
      Left = 180
      Top = 18
      Width = 75
      Height = 25
      Caption = 'Info'
      TabOrder = 2
      OnClick = Button6Click
    end
  end
  object Button7: TButton
    Left = 588
    Top = 174
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 3
    OnClick = Button7Click
  end
end
