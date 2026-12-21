object frmPrenos: TfrmPrenos
  Left = 191
  Top = 102
  Width = 544
  Height = 467
  Caption = 'frmPrenos'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 152
    Top = 12
    Width = 25
    Height = 25
    Caption = 'P'
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 196
    Top = 12
    Width = 25
    Height = 25
    Caption = 'B'
    OnClick = SpeedButton2Click
  end
  object DBGrid1: TDBGrid
    Left = 20
    Top = 52
    Width = 489
    Height = 120
    DataSource = dmBTF.dsDatkudo
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 20
    Top = 176
    Width = 480
    Height = 25
    DataSource = dmBTF.dsDatkudo
    TabOrder = 1
  end
  object DBGrid2: TDBGrid
    Left = 20
    Top = 208
    Width = 481
    Height = 120
    DataSource = dmPartnerjiOsnova.dsPartnerji
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial Narrow CE'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator2: TDBNavigator
    Left = 24
    Top = 340
    Width = 470
    Height = 25
    DataSource = dmPartnerjiOsnova.dsPartnerji
    TabOrder = 3
  end
  object DBRECEPCIJA: TFDConnection
    Connected = True
    ConnectionName = 'DBRECEPC'
    DriverName = 'ORACLE'
    LoginPrompt = False
    Params.Strings = (
      'SERVER NAME=NT-MARJAN'
      'USER NAME=RCP0'
      'NET PROTOCOL=TNS'
      'OPEN MODE=READ/WRITE'
      'SCHEMA CACHE SIZE=8'
      'LANGDRIVER='
      'SQLQRYMODE='
      'SQLPASSTHRU MODE=SHARED AUTOCOMMIT'
      'SCHEMA CACHE TIME=-1'
      'MAX ROWS=-1'
      'BATCH COUNT=200'
      'ENABLE SCHEMA CACHE=FALSE'
      'SCHEMA CACHE DIR='
      'ENABLE BCD=FALSE'
      'ENABLE INTEGERS=FALSE'
      'LIST SYNONYMS=NONE'
      'ROWSET SIZE=20'
      'BLOBS TO CACHE=64'
      'BLOB SIZE=32'
      'PASSWORD=RCP0')

    Left = 60
    Top = 4
  end
end
