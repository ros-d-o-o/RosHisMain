object SGLinestyleDlg: TSGLinestyleDlg
  Left = 754
  Top = 386
  BorderStyle = bsDialog
  Caption = 'SG Linestyle Editor v1.06'
  ClientHeight = 228
  ClientWidth = 441
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 19
  object SpeedButton1: TSpeedButton
    Left = 72
    Top = 24
    Width = 65
    Height = 25
    Caption = 'Color'
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 256
    Top = 160
    Width = 121
    Height = 41
    Caption = 'OK'
    OnClick = SpeedButton2Click
  end
  object SpeedButton3: TSpeedButton
    Left = 56
    Top = 160
    Width = 121
    Height = 41
    Caption = 'Cancel'
    OnClick = SpeedButton3Click
  end
  object Label2: TLabel
    Left = 72
    Top = 74
    Width = 46
    Height = 25
    AutoSize = False
    Caption = 'Width'
  end
  object Label3: TLabel
    Left = 72
    Top = 110
    Width = 46
    Height = 33
    AutoSize = False
    Caption = 'Style'
  end
  object Shape1: TShape
    Left = 144
    Top = 24
    Width = 81
    Height = 25
  end
  object Image1: TImage
    Left = 256
    Top = 8
    Width = 169
    Height = 113
  end
  object Edit1: TEdit
    Left = 259
    Top = 127
    Width = 177
    Height = 27
    TabOrder = 0
    Text = 'Edit1'
    Visible = False
  end
  object UpDown1: TUpDown
    Left = 158
    Top = 71
    Width = 16
    Height = 27
    Associate = Edit2
    Min = 1
    Position = 1
    TabOrder = 1
    OnClick = UpDown1Click
  end
  object Edit2: TEdit
    Left = 124
    Top = 71
    Width = 34
    Height = 27
    TabOrder = 2
    Text = '1'
    OnChange = Edit2Change
  end
  object ComboBox1: TComboBox
    Left = 124
    Top = 107
    Width = 97
    Height = 27
    TabOrder = 3
    Text = 'ComboBox1'
    OnChange = ComboBox1Change
    OnClick = ComboBox1Click
    Items.Strings = (
      'psClear'
      'psSolid'
      'psDash'
      'psDot')
  end
  object ColorDialog1: TColorDialog
    Left = 24
    Top = 8
  end
end
