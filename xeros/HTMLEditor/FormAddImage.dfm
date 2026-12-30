object frmAddImage: TfrmAddImage
  Left = 473
  Top = 364
  BorderStyle = bsDialog
  Caption = 'Dodaj sliko'
  ClientHeight = 295
  ClientWidth = 526
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  TextHeight = 16
  object Label1: TLabel
    Left = 4
    Top = 4
    Width = 55
    Height = 16
    Caption = 'Datoteka:'
  end
  object Label2: TLabel
    Left = 4
    Top = 56
    Width = 44
    Height = 16
    Caption = 'ali URL:'
  end
  object SelectFileBtn: TSpeedButton
    Left = 499
    Top = 26
    Width = 23
    Height = 24
    Caption = '...'
    OnClick = SelectFileBtnClick
  end
  object Label3: TLabel
    Left = 281
    Top = 144
    Width = 38
    Height = 16
    Caption = #352'irina:'
  end
  object Label4: TLabel
    Left = 280
    Top = 176
    Width = 39
    Height = 16
    Caption = 'Vi'#353'ina:'
  end
  object FileNameEdit: TEdit
    Left = 4
    Top = 26
    Width = 489
    Height = 24
    TabOrder = 0
  end
  object URLEdit: TEdit
    Left = 4
    Top = 78
    Width = 518
    Height = 24
    TabOrder = 1
  end
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 108
    Width = 209
    Height = 149
    Caption = 'Poravnava'
    TabOrder = 2
  end
  object AlignInline: TRadioButton
    Left = 20
    Top = 132
    Width = 113
    Height = 17
    Caption = 'V vrsto'
    Checked = True
    TabOrder = 3
    TabStop = True
    OnClick = AlignBackgroundClick
  end
  object AlignLeft: TRadioButton
    Left = 20
    Top = 155
    Width = 113
    Height = 17
    Caption = 'Levo'
    TabOrder = 4
    OnClick = AlignBackgroundClick
  end
  object AlignRight: TRadioButton
    Left = 20
    Top = 180
    Width = 113
    Height = 17
    Caption = 'Desno'
    TabOrder = 5
    OnClick = AlignBackgroundClick
  end
  object OKBtn: TButton
    Left = 366
    Top = 264
    Width = 75
    Height = 25
    Caption = 'OK'
    ImageIndex = 56
    ImageMargins.Left = 3
    Images = frmHtmlEditor.ImageList1
    ModalResult = 1
    TabOrder = 6
  end
  object CancelBtn: TButton
    Left = 447
    Top = 264
    Width = 75
    Height = 25
    Caption = 'Prekli'#269'i'
    ImageIndex = 57
    ImageMargins.Left = 3
    Images = frmHtmlEditor.ImageList1
    ModalResult = 2
    TabOrder = 7
  end
  object WidthEdit: TSpinEdit
    Left = 325
    Top = 141
    Width = 97
    Height = 26
    MaxValue = 0
    MinValue = 0
    TabOrder = 8
    Value = 0
  end
  object AlignBackground: TRadioButton
    Left = 20
    Top = 203
    Width = 121
    Height = 17
    Caption = 'Nastavi kot ozadje'
    TabOrder = 9
    OnClick = AlignBackgroundClick
  end
  object HeightEdit: TSpinEdit
    Left = 325
    Top = 173
    Width = 97
    Height = 26
    MaxValue = 0
    MinValue = 0
    TabOrder = 10
    Value = 0
  end
  object ElementCombo: TComboBox
    Left = 104
    Top = 226
    Width = 105
    Height = 24
    Style = csDropDownList
    TabOrder = 11
    Visible = False
  end
  object EmbedBox: TCheckBox
    Left = 280
    Top = 116
    Width = 177
    Height = 17
    Caption = 'Vdelaj sliko v dokument'
    TabOrder = 12
  end
  object OpenDialog1: TOpenDialog
    Left = 476
    Top = 140
  end
end
