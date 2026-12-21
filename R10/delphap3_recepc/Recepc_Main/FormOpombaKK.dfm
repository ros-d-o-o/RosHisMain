object frmOpombaKK: TfrmOpombaKK
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsToolWindow
  Caption = 'VPOGLED V PODATKE KREDITNE KARTICE'
  ClientHeight = 111
  ClientWidth = 575
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 17
  object Label3: TLabel
    Left = 26
    Top = 29
    Width = 110
    Height = 16
    AutoSize = False
    Caption = 'Razlog vpogleda:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 575
    Height = 17
    Align = alTop
    Caption = 'Vpogled v podatke kreditne kartice'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = True
    ParentFont = False
    TabOrder = 0
    Visible = False
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 79
    Width = 575
    Height = 32
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      575
      32)
    object BtnOK: TBitBtn
      Left = 369
      Top = 4
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      Default = True
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
    end
    object BtnCancel: TBitBtn
      Left = 450
      Top = 4
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object edTekst: TcxTextEdit
    Left = 142
    Top = 26
    TabStop = False
    Style.BorderStyle = ebsOffice11
    TabOrder = 2
    Width = 403
  end
end
