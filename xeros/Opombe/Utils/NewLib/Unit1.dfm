object Form1: TForm1
  Left = 200
  Top = 108
  Width = 544
  Height = 375
  Caption = 'Form1'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 48
    Top = 60
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 48
    Top = 104
    Width = 75
    Height = 25
    Caption = 'Button2'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 48
    Top = 148
    Width = 75
    Height = 25
    Caption = 'Button3'
    TabOrder = 2
    OnClick = Button3Click
  end
  object DBGrid1: TDBGrid
    Left = 136
    Top = 144
    Width = 361
    Height = 165
    DataSource = DataSource1
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button4: TButton
    Left = 48
    Top = 204
    Width = 75
    Height = 25
    Caption = 'Button4'
    TabOrder = 4
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 48
    Top = 248
    Width = 75
    Height = 25
    Caption = 'Button5'
    TabOrder = 5
    OnClick = Button5Click
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 320
    Top = 76
  end
  object Query1: TFDQuery
    Active = True
    ConnectionName = 'DBDEMOS'
    UpdateOptions.RequestLive = True
    SQL.Strings = (
      'SELECT * FROM ANIMALS ORDER BY NAME')
    Left = 232
    Top = 80
  end
  object Table1: TFDTable
    Active = True
    ConnectionName = 'DBDEMOS'
    TableName = 'ITEMS.DB'
    Left = 228
    Top = 28
  end
end
