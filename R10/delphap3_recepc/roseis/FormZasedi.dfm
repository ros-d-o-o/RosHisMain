object frmZasedi: TfrmZasedi
  Left = 197
  Top = 111
  Width = 526
  Height = 490
  Caption = 'frmZasedi'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 56
    Top = 32
    Width = 39
    Height = 13
    Caption = 'DATUM'
  end
  object Label2: TLabel
    Left = 56
    Top = 120
    Width = 76
    Height = 13
    Caption = 'TIP_PROSTOR'
  end
  object Label3: TLabel
    Left = 16
    Top = 56
    Width = 14
    Height = 13
    Caption = 'Od'
  end
  object Label4: TLabel
    Left = 16
    Top = 88
    Width = 14
    Height = 13
    Caption = 'Do'
  end
  object Label5: TLabel
    Left = 16
    Top = 136
    Width = 27
    Height = 13
    Caption = 'Za tip'
  end
  object Label6: TLabel
    Left = 16
    Top = 168
    Width = 29
    Height = 13
    Caption = 'Koliko'
  end
  object SpeedButton1: TSpeedButton
    Left = 232
    Top = 176
    Width = 49
    Height = 25
    Caption = 'Go'
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 288
    Top = 176
    Width = 41
    Height = 25
    Caption = 'Avansi'
    OnClick = SpeedButton2Click
  end
  object SpeedButton3: TSpeedButton
    Left = 344
    Top = 104
    Width = 49
    Height = 25
    Caption = 'Null Out'
    OnClick = SpeedButton3Click
  end
  object SpeedButton4: TSpeedButton
    Left = 344
    Top = 136
    Width = 49
    Height = 33
    Caption = 'Rezerv'
    OnClick = SpeedButton4Click
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 56
    Top = 56
    Width = 137
    Height = 21
    DataField = 'DATUM'
    DataSource = DataSource1
    KeyField = 'DATUM'
    ListField = 'DATUM'
    ListSource = DataSource2
    TabOrder = 0
    OnExit = DBLookupComboBox1Exit
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 56
    Top = 88
    Width = 137
    Height = 21
    DataField = 'DATUM'
    DataSource = DataSource1
    KeyField = 'DATUM'
    ListField = 'DATUM'
    ListSource = DataSource2
    TabOrder = 1
    OnExit = DBLookupComboBox2Exit
  end
  object Koliko: TEdit
    Left = 56
    Top = 168
    Width = 81
    Height = 21
    TabOrder = 2
    Text = '4'
    OnExit = KolikoExit
  end
  object edZac: TMaskEdit
    Left = 200
    Top = 56
    Width = 81
    Height = 21
    TabOrder = 3
    Text = '12.06.1997'
    OnExit = edZacExit
  end
  object edkon: TMaskEdit
    Left = 200
    Top = 88
    Width = 81
    Height = 21
    TabOrder = 4
    Text = '12.06.1997'
    OnExit = edkonExit
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 216
    Width = 465
    Height = 161
    DataSource = DataSource1
    TabOrder = 5
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 8
    Top = 384
    Width = 460
    Height = 33
    DataSource = DataSource1
    TabOrder = 6
  end
  object edTip: TEdit
    Left = 56
    Top = 136
    Width = 81
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 7
    Text = '2P-SOBA'
    OnExit = KolikoExit
  end
  object edavansi: TEdit
    Left = 184
    Top = 136
    Width = 97
    Height = 21
    TabOrder = 8
    Text = '100.00'
  end
  object DataSource1: TDataSource
    Left = 292
    Top = 11
  end
  object tblR_pregled: TFDTable
    ConnectionName = 'DBRECEPC'
    TableName = 'R_PREGLED'
    Left = 296
    Top = 64
    object tblR_pregledDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object tblR_pregledTIP_PROSTOR: TStringField
      FieldName = 'TIP_PROSTOR'
      Size = 10
    end
    object tblR_pregledPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object tblR_pregledPROSTO: TFloatField
      FieldName = 'PROSTO'
    end
    object tblR_pregledTIP_PROSTO: TStringField
      FieldName = 'TIP_PROSTO'
      Size = 10
    end
    object tblR_pregledZASEDENO: TFloatField
      FieldName = 'ZASEDENO'
    end
    object tblR_pregledKAPACITETA: TFloatField
      FieldName = 'KAPACITETA'
    end
    object tblR_pregledAVANS: TFloatField
      FieldName = 'AVANS'
    end
    object tblR_pregledCENA: TFloatField
      FieldName = 'CENA'
    end
    object tblR_pregledPOPUST: TFloatField
      FieldName = 'POPUST'
    end
  end
  object DataSource2: TDataSource
    DataSet = tblR_pregled
    Left = 296
    Top = 104
  end
end
