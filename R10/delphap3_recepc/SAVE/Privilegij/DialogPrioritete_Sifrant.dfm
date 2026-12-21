object Prioritete: TPrioritete
  Left = 356
  Top = 196
  Width = 458
  Height = 397
  Caption = 'Prioritete'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object wwDBGrid1: TwwDBGrid
    Left = 0
    Top = 0
    Width = 450
    Height = 321
    Selected.Strings = (
      'CAPTION'#9'60'#9'Kaj'#9'T'
      'STATUS'#9'6'#9'STATUS'#9'F')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = DSPOzicija
    TabOrder = 0
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    IndicatorColor = icBlack
  end
  object Panel1: TPanel
    Left = 0
    Top = 321
    Width = 450
    Height = 42
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 120
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object sqlPozicija: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT POZICIJA_ID, CAPTION, STATUS FROM PRIORITETE_PROJEKTOV'
      'WHERE PROJEKT_ID= :Projekt_ID')
    Params.Data = {010001000A50726F6A656B745F4944000304004B0000000001}
    Left = 40
    Top = 16
  end
  object ProviderPozicija: TProvider
    DataSet = sqlPozicija
    Left = 88
    Top = 16
  end
  object DSPOzicija: TwwDataSource
    DataSet = CDSPozicija
    Left = 184
    Top = 16
  end
  object CDSPozicija: TwwClientDataSet
    ProviderName = 'ProviderPozicija'
    ControlType.Strings = (
      'STATUS;CheckBox;1;0')
    ValidateWithMask = True
    Left = 136
    Top = 16
  end
end
