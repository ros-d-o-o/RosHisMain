object Form1: TForm1
  Left = 200
  Top = 110
  Width = 544
  Height = 464
  Caption = 'Form1'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object LB1: TListBox
    Left = 184
    Top = 16
    Width = 121
    Height = 89
    ItemHeight = 13
    TabOrder = 0
  end
  object Button1: TButton
    Left = 324
    Top = 52
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 1
    OnClick = Button1Click
  end
  object LB2: TListBox
    Left = 184
    Top = 120
    Width = 121
    Height = 77
    ItemHeight = 13
    TabOrder = 2
  end
  object Edit1: TEdit
    Left = 408
    Top = 16
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'Edit1'
  end
  object LB3: TListBox
    Left = 408
    Top = 48
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 4
  end
  object Button2: TButton
    Left = 56
    Top = 84
    Width = 75
    Height = 25
    Caption = 'Button2'
    TabOrder = 5
    OnClick = Button2Click
  end
  object DBGrid1: TDBGrid
    Left = 20
    Top = 216
    Width = 477
    Height = 120
    DataSource = DataSource1
    TabOrder = 6
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        FieldName = 'Konto'
      end
      item
        FieldName = 'Vrsta analitike'
      end
      item
        FieldName = 'Analitika'
      end
      item
        FieldName = 'Datum PER'
      end
      item
        FieldName = 'Breme'
        Width = 118
      end
      item
        FieldName = 'Dobro'
      end>
  end
  object Button3: TButton
    Left = 360
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Button3'
    TabOrder = 7
    OnClick = Button3Click
  end
  object DBEdit1: TDBEdit
    Left = 196
    Top = 376
    Width = 73
    Height = 21
    DataField = 'Konto'
    DataSource = DataSource1
    TabOrder = 8
  end
  object Button4: TButton
    Left = 104
    Top = 372
    Width = 75
    Height = 25
    Caption = 'Button4'
    TabOrder = 9
    OnClick = Button4Click
  end
  object DB1: TFDConnection
    ConnectionDefName = 'ZDRAVSTVO'

    Left = 72
    Top = 28
  end
  object DataSource1: TDataSource
    DataSet = MipsTable1
    Left = 116
    Top = 156
  end
  object Query1: TFDQuery
    ConnectionName = 'SKUFIRMA'
    SQL.Strings = (
      'SELECT * FROM VALUTE'
      'WHERE ENOTA = :ENOTA')
    Params.Data = {0100010005454E4F544100030400010000000001}
    Left = 80
    Top = 156
  end
  object MipsTable1: TMipsTable
    Active = True
    ConnectionName = 'SKUFIRMA'
    TableName = 'kumulative'
    Left = 36
    Top = 156
  end
end
