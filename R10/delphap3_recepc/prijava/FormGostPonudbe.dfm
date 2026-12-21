object frmGostPonudbe: TfrmGostPonudbe
  Left = 680
  Top = 30
  Caption = 'Gosti Ponudbe'
  ClientHeight = 248
  ClientWidth = 384
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 384
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    Caption = 'TIP GOSTA'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    Visible = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 192
    Width = 384
    Height = 37
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      384
      37)
    object BitBtn2: TButton
      Left = 304
      Top = 6
      Width = 75
      Height = 24
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 1
    end
    object BitBtn1: TButton
      Left = 223
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 229
    Width = 384
    Height = 19
    Panels = <>
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 26
    Width = 384
    Height = 166
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitHeight = 177
    object clbTipi: TCheckListBox
      AlignWithMargins = True
      Left = 5
      Top = 5
      Width = 370
      Height = 152
      Margins.Left = 5
      Margins.Top = 5
      Margins.Right = 5
      Margins.Bottom = 5
      Align = alClient
      BorderStyle = bsNone
      Color = clBtnFace
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 20
      Items.Strings = (
        'TIP 1'
        'TIP 2'
        'TIP 3'
        'TIP 4'
        'MMMMMMMMMMOOOOOOOOOONNNNNNNNNN')
      ParentCtl3D = False
      ParentFont = False
      Style = lbOwnerDrawFixed
      TabOrder = 0
      ExplicitLeft = 8
      ExplicitTop = 4
      ExplicitWidth = 340
      ExplicitHeight = 100
    end
  end
  object sqlPonudbe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PONUDBE order by PONUDBA_ID')
    Left = 288
    Top = 4
    object sqlPonudbePONUDBA_ID: TFloatField
      FieldName = 'PONUDBA_ID'
    end
    object sqlPonudbeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlPonudbeOPIS: TStringField
      FieldName = 'OPIS'
      Size = 250
    end
  end
end
