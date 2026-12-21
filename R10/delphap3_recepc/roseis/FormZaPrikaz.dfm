object frmZaPrikaz: TfrmZaPrikaz
  Left = 81
  Top = 139
  Caption = 'frmZaPrikaz'
  ClientHeight = 199
  ClientWidth = 663
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 180
    Width = 663
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 145
    Width = 663
    Height = 35
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 536
      Top = 5
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object Grid: TwwDBGrid
    Left = 0
    Top = 0
    Width = 663
    Height = 145
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsPrikaz
    TabOrder = 2
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = GridCalcCellColors
  end
  object sqlPrikaz: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '')
    ValidateWithMask = True
    Left = 24
    Top = 20
  end
  object dsPrikaz: TwwDataSource
    DataSet = sqlPrikaz
    Left = 88
    Top = 20
  end
end
