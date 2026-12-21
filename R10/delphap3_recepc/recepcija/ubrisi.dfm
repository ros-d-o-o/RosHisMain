object Form1: TForm1
  Left = 246
  Top = 200
  Width = 415
  Height = 394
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
    Width = 401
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
    Width = 401
    Height = 134
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 4
    Caption = 'Panel2'
    TabOrder = 1
    object ScrollBox: TScrollBox
      Left = 6
      Top = 6
      Width = 389
      Height = 122
      HorzScrollBar.Margin = 6
      HorzScrollBar.Range = 326
      VertScrollBar.Margin = 6
      VertScrollBar.Range = 160
      Align = alClient
      AutoScroll = False
      BorderStyle = bsNone
      TabOrder = 0
      object Label1: TLabel
        Left = 6
        Top = 6
        Width = 49
        Height = 13
        Caption = 'Menjlist_id'
        FocusControl = EditMenjlist_id
      end
      object Label2: TLabel
        Left = 77
        Top = 6
        Width = 99
        Height = 13
        Caption = 'BLAG_DNEVNIK_ID'
        FocusControl = EditBLAG_DNEVNIK_ID
      end
      object Label3: TLabel
        Left = 182
        Top = 6
        Width = 31
        Height = 13
        Caption = 'Datum'
        FocusControl = EditDatum
      end
      object Label4: TLabel
        Left = 6
        Top = 44
        Width = 82
        Height = 13
        Caption = 'Vrsta_prometa_id'
        FocusControl = EditVrsta_prometa_id
      end
      object Label5: TLabel
        Left = 94
        Top = 44
        Width = 69
        Height = 13
        Caption = 'Strm_mesto_id'
        FocusControl = EditStrm_mesto_id
      end
      object Label6: TLabel
        Left = 169
        Top = 44
        Width = 28
        Height = 13
        Caption = 'Potlist'
        FocusControl = EditPotlist
      end
      object Label7: TLabel
        Left = 6
        Top = 82
        Width = 50
        Height = 13
        Caption = 'Imepriimek'
        FocusControl = EditImepriimek
      end
      object Label8: TLabel
        Left = 177
        Top = 82
        Width = 48
        Height = 13
        Caption = 'Drzava_id'
        FocusControl = EditDrzava_id
      end
      object Label9: TLabel
        Left = 248
        Top = 82
        Width = 47
        Height = 13
        Caption = 'NETOSIT'
        FocusControl = EditNETOSIT
      end
      object Label10: TLabel
        Left = 6
        Top = 120
        Width = 55
        Height = 13
        Caption = 'BRUTOSIT'
        FocusControl = EditBRUTOSIT
      end
      object Label11: TLabel
        Left = 77
        Top = 120
        Width = 39
        Height = 13
        Caption = 'Provizija'
        FocusControl = EditProvizija
      end
      object Label12: TLabel
        Left = 148
        Top = 120
        Width = 45
        Height = 13
        Caption = 'Oseba_id'
        FocusControl = EditOseba_id
      end
      object EditMenjlist_id: TDBEdit
        Left = 6
        Top = 21
        Width = 65
        Height = 21
        DataField = 'Menjlist_id'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 0
      end
      object EditBLAG_DNEVNIK_ID: TDBEdit
        Left = 77
        Top = 21
        Width = 65
        Height = 21
        DataField = 'BLAG_DNEVNIK_ID'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 1
      end
      object EditDatum: TDBEdit
        Left = 182
        Top = 21
        Width = 120
        Height = 21
        DataField = 'Datum'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 2
      end
      object EditVrsta_prometa_id: TDBEdit
        Left = 6
        Top = 59
        Width = 65
        Height = 21
        DataField = 'Vrsta_prometa_id'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 3
      end
      object EditStrm_mesto_id: TDBEdit
        Left = 94
        Top = 59
        Width = 65
        Height = 21
        DataField = 'Strm_mesto_id'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 4
      end
      object EditPotlist: TDBEdit
        Left = 169
        Top = 59
        Width = 115
        Height = 21
        DataField = 'Potlist'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 5
      end
      object EditImepriimek: TDBEdit
        Left = 6
        Top = 97
        Width = 165
        Height = 21
        DataField = 'Imepriimek'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 6
      end
      object EditDrzava_id: TDBEdit
        Left = 177
        Top = 97
        Width = 65
        Height = 21
        DataField = 'Drzava_id'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 7
      end
      object EditNETOSIT: TDBEdit
        Left = 248
        Top = 97
        Width = 65
        Height = 21
        DataField = 'NETOSIT'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 8
      end
      object EditBRUTOSIT: TDBEdit
        Left = 6
        Top = 135
        Width = 65
        Height = 21
        DataField = 'BRUTOSIT'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 9
      end
      object EditProvizija: TDBEdit
        Left = 77
        Top = 135
        Width = 65
        Height = 21
        DataField = 'Provizija'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 10
      end
      object EditOseba_id: TDBEdit
        Left = 148
        Top = 135
        Width = 65
        Height = 21
        DataField = 'Oseba_id'
        DataSource = DataSource1
        MaxLength = 0
        TabOrder = 11
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 175
    Width = 401
    Height = 186
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    Caption = 'Panel3'
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 6
      Top = 6
      Width = 389
      Height = 174
      Align = alClient
      BorderStyle = bsNone
      DataSource = DataSource2
      TabOrder = 0
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 287
    Top = 5
  end
  object DataSource2: TDataSource
    DataSet = Table2
    Left = 343
    Top = 5
  end
  object Table1: TFDTable
    ConnectionName = 'RECEPCIJA'
    TableName = 'menjlist.DB'
    Left = 259
    Top = 5
    object Table1Menjlist_id: TFloatField
      FieldName = 'Menjlist_id'
    end
    object Table1BLAG_DNEVNIK_ID: TFloatField
      FieldName = 'BLAG_DNEVNIK_ID'
    end
    object Table1Datum: TDateTimeField
      FieldName = 'Datum'
    end
    object Table1Vrsta_prometa_id: TFloatField
      FieldName = 'Vrsta_prometa_id'
    end
    object Table1Strm_mesto_id: TFloatField
      FieldName = 'Strm_mesto_id'
    end
    object Table1Potlist: TStringField
      FieldName = 'Potlist'
    end
    object Table1Imepriimek: TStringField
      FieldName = 'Imepriimek'
      Size = 30
    end
    object Table1Drzava_id: TFloatField
      FieldName = 'Drzava_id'
    end
    object Table1NETOSIT: TFloatField
      FieldName = 'NETOSIT'
    end
    object Table1BRUTOSIT: TFloatField
      FieldName = 'BRUTOSIT'
    end
    object Table1Provizija: TFloatField
      FieldName = 'Provizija'
    end
    object Table1Oseba_id: TFloatField
      FieldName = 'Oseba_id'
    end
  end
  object Table2: TFDTable
    ConnectionName = 'RECEPCIJA'
    IndexFieldNames = 'BLAG_DNEVNIK_ID'
    MasterFields = 'BLAG_DNEVNIK_ID'
    MasterSource = DataSource1
    TableName = 'MENJ_BLAGDNEVNIK.DB'
    Left = 315
    Top = 5
    object Table2BLAG_DNEVNIK_ID: TFloatField
      FieldName = 'BLAG_DNEVNIK_ID'
    end
    object Table2DATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object Table2VRSTA_PROMETA_ID: TFloatField
      FieldName = 'VRSTA_PROMETA_ID'
    end
    object Table2VALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object Table2STR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'
    end
    object Table2MENJLIST_ID: TFloatField
      FieldName = 'MENJLIST_ID'
    end
    object Table2OPOMBA_STCEKA: TStringField
      FieldName = 'OPOMBA_STCEKA'
      Size = 30
    end
    object Table2PARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object Table2ZAC_STANJE_VALUTE: TFloatField
      FieldName = 'ZAC_STANJE_VALUTE'
    end
    object Table2ZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object Table2SALDO_VALUTE: TFloatField
      FieldName = 'SALDO_VALUTE'
    end
    object Table2TECAJ: TFloatField
      FieldName = 'TECAJ'
    end
    object Table2PROVIZIJA: TFloatField
      FieldName = 'PROVIZIJA'
    end
    object Table2ZAC_STANJE_SIT: TFloatField
      FieldName = 'ZAC_STANJE_SIT'
    end
    object Table2SALDO_SIT: TFloatField
      FieldName = 'SALDO_SIT'
    end
    object Table2DATUM_OBRACUNA: TDateTimeField
      FieldName = 'DATUM_OBRACUNA'
    end
    object Table2STATUS: TStringField
      FieldName = 'STATUS'
      Size = 10
    end
  end
end
