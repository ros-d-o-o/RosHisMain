object frmDiete: TfrmDiete
  Left = 328
  Top = 160
  Width = 467
  Height = 421
  Caption = 'frmDiete'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object pllGlava: TPanel
    Left = 0
    Top = 0
    Width = 459
    Height = 41
    Align = alTop
    Caption = 'SEZNAM DIET'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 327
    Width = 459
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 328
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 368
    Width = 459
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 459
    Height = 286
    Align = alClient
    DataSource = dsDiete
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'DIETA_ID'
        Title.Caption = 'Dieta'
      end
      item
        FieldName = 'NAZIV'
        Title.Caption = 'Naziv'
        Width = 350
      end>
  end
  object sqlDiete: TFDQuery
    AfterPost = sqlDieteAfterPost
    ConnectionName = 'DBRECEPC'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'select * from DIETA'
      'order by DIETA_ID')
    Left = 26
    Top = 156
    object sqlDieteDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'

    end
    object sqlDieteNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
  end
  object dsDiete: TDataSource
    DataSet = sqlDiete
    Left = 88
    Top = 160
  end
end
