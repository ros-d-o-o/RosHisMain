object frmEmpty: TfrmEmpty
  Left = 651
  Top = 113
  Caption = 'frmEmpty'
  ClientHeight = 334
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  TextHeight = 13
  object StatusBar: TStatusBar
    Left = 0
    Top = 315
    Width = 522
    Height = 19
    Panels = <>
    SimplePanel = True
    ExplicitTop = 314
    ExplicitWidth = 518
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 280
    Width = 522
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitTop = 279
    ExplicitWidth = 518
    object btnOk: TButton
      Left = 4
      Top = 4
      Width = 77
      Height = 25
      Caption = 'Potrdi'
      ImageIndex = 3
      ImageMargins.Left = 2
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TButton
      Left = 87
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 2
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
end
