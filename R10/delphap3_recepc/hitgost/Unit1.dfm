object Form1: TForm1
  Left = 250
  Top = 232
  Width = 696
  Height = 243
  Caption = 'Form1'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 512
    Top = 72
    Width = 75
    Height = 25
    Caption = 'Print'
    TabOrder = 0
    OnClick = Button1Click
  end
  object DBGrid1: TDBGrid
    Left = 16
    Top = 8
    Width = 481
    Height = 120
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 16
    Top = 136
    Width = 310
    Height = 25
    DataSource = DataSource1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 512
    Top = 16
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 512
    Top = 112
    Width = 75
    Height = 25
    Caption = 'Print - direkt'
    TabOrder = 4
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 560
    Top = 160
    Width = 75
    Height = 25
    Caption = 'Printer'
    TabOrder = 5
    OnClick = Button4Click
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 400
    Top = 168
  end
  object Query1: TFDQuery
    ConnectionName = 'RCP0'
    SQL.Strings = (
      
        'SELECT *  FROM GOST WHERE GOST_ID<19999000000000 AND GOST_ID>190' +
        '00000000000')
    Left = 488
    Top = 168
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 592
    Top = 56
  end
  object PrintDialog1: TPrintDialog
    Left = 240
    Top = 32
  end
end
