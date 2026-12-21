object Form1: TForm1
  Left = 236
  Top = 450
  Width = 418
  Height = 263
  ActiveControl = Panel1
  Caption = 'Form1'
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 404
    Height = 41
    Align = alTop
    TabOrder = 0
    object DBNavigator: TDBNavigator
      Left = 8
      Top = 8
      Width = 240
      Height = 25
      DataSource = DataSource1
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 404
    Height = 189
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    Caption = 'Panel2'
    TabOrder = 1
    object ScrollBox: TScrollBox
      Left = 6
      Top = 6
      Width = 392
      Height = 177
      HorzScrollBar.Margin = 6
      HorzScrollBar.Range = 328
      VertScrollBar.Margin = 6
      VertScrollBar.Range = 274
      Align = alClient
      AutoScroll = False
      BorderStyle = bsNone
      TabOrder = 0
      object Label1: TLabel
        Left = 6
        Top = 6
        Width = 53
        Height = 13
        Caption = 'OSEBA_ID'
        FocusControl = EditOSEBA_ID
      end
      object Label2: TLabel
        Left = 6
        Top = 44
        Width = 32
        Height = 13
        Caption = 'NAZIV'
        FocusControl = EditNAZIV
      end
      object Label3: TLabel
        Left = 6
        Top = 82
        Width = 59
        Height = 13
        Caption = 'NAS_ULICA'
        FocusControl = EditNAS_ULICA
      end
      object Label4: TLabel
        Left = 6
        Top = 120
        Width = 64
        Height = 13
        Caption = 'NAS_POSTA'
        FocusControl = EditNAS_POSTA
      end
      object Label5: TLabel
        Left = 6
        Top = 158
        Width = 55
        Height = 13
        Caption = 'NAS_KRAJ'
        FocusControl = EditNAS_KRAJ
      end
      object Label6: TLabel
        Left = 177
        Top = 158
        Width = 51
        Height = 13
        Caption = 'FUNKCIJA'
        FocusControl = EditFUNKCIJA
      end
      object Label7: TLabel
        Left = 248
        Top = 158
        Width = 83
        Height = 13
        Caption = 'STR_MESTO_ID'
        FocusControl = EditSTR_MESTO_ID
      end
      object Label8: TLabel
        Left = 6
        Top = 196
        Width = 85
        Height = 13
        Caption = 'KAD_NORMATIV'
        FocusControl = EditKAD_NORMATIV
      end
      object Label9: TLabel
        Left = 97
        Top = 196
        Width = 104
        Height = 13
        Caption = 'REG_ST_ZDRAVNIK'
        FocusControl = EditREG_ST_ZDRAVNIK
      end
      object Label10: TLabel
        Left = 207
        Top = 196
        Width = 61
        Height = 13
        Caption = 'SIS_KONTO'
        FocusControl = EditSIS_KONTO
      end
      object Label11: TLabel
        Left = 6
        Top = 234
        Width = 68
        Height = 13
        Caption = 'KNJIG_SIFRA'
        FocusControl = EditKNJIG_SIFRA
      end
      object EditOSEBA_ID: TDBEdit
        Left = 6
        Top = 21
        Width = 65
        Height = 21
        DataField = 'OSEBA_ID'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 0
      end
      object EditNAZIV: TDBEdit
        Left = 6
        Top = 59
        Width = 265
        Height = 21
        DataField = 'NAZIV'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 1
      end
      object EditNAS_ULICA: TDBEdit
        Left = 6
        Top = 97
        Width = 165
        Height = 21
        DataField = 'NAS_ULICA'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 2
      end
      object EditNAS_POSTA: TDBEdit
        Left = 6
        Top = 135
        Width = 165
        Height = 21
        DataField = 'NAS_POSTA'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 3
      end
      object EditNAS_KRAJ: TDBEdit
        Left = 6
        Top = 173
        Width = 165
        Height = 21
        DataField = 'NAS_KRAJ'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 4
      end
      object EditFUNKCIJA: TDBEdit
        Left = 177
        Top = 173
        Width = 65
        Height = 21
        DataField = 'FUNKCIJA'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 5
      end
      object EditSTR_MESTO_ID: TDBEdit
        Left = 248
        Top = 173
        Width = 65
        Height = 21
        DataField = 'STR_MESTO_ID'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 6
      end
      object EditKAD_NORMATIV: TDBEdit
        Left = 6
        Top = 211
        Width = 40
        Height = 21
        DataField = 'KAD_NORMATIV'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 7
      end
      object EditREG_ST_ZDRAVNIK: TDBEdit
        Left = 97
        Top = 211
        Width = 65
        Height = 21
        DataField = 'REG_ST_ZDRAVNIK'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 8
      end
      object EditSIS_KONTO: TDBEdit
        Left = 207
        Top = 211
        Width = 115
        Height = 21
        DataField = 'SIS_KONTO'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 9
      end
      object EditKNJIG_SIFRA: TDBEdit
        Left = 6
        Top = 249
        Width = 65
        Height = 21
        DataField = 'KNJIG_SIFRA'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 10
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 287
    Top = 5
  end
  object Table1: TFDTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'osebje.DB'
    Left = 259
    Top = 5
    object Table1OSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object Table1NAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object Table1NAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object Table1NAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 30
    end
    object Table1NAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object Table1FUNKCIJA: TFloatField
      FieldName = 'FUNKCIJA'
    end
    object Table1STR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object Table1KAD_NORMATIV: TStringField
      FieldName = 'KAD_NORMATIV'
      Size = 5
    end
    object Table1REG_ST_ZDRAVNIK: TFloatField
      FieldName = 'REG_ST_ZDRAVNIK'
    end
    object Table1SIS_KONTO: TStringField
      FieldName = 'SIS_KONTO'
    end
    object Table1KNJIG_SIFRA: TFloatField
      FieldName = 'KNJIG_SIFRA'
    end
  end
end
