object frmRacuni: TfrmRacuni
  Left = 13
  Top = 151
  Caption = 'Ra'#269'uni'
  ClientHeight = 291
  ClientWidth = 930
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 272
    Width = 930
    Height = 19
    Panels = <>
    ExplicitTop = 247
    ExplicitWidth = 730
  end
  object pnlNoga: TPanel
    Left = 0
    Top = 231
    Width = 930
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 206
    ExplicitWidth = 730
    object BtnOK: TBitBtn
      Left = 344
      Top = 8
      Width = 75
      Height = 25
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
    end
    object BtnCancel: TBitBtn
      Left = 480
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object grdRacuni: TDBGrid
    Left = 0
    Top = 41
    Width = 930
    Height = 190
    Align = alClient
    DataSource = ds_sqlRacuni
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyPress = grdRacuniKeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'NAZIV'
        Title.Caption = 'Ime gosta'
        Width = 280
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ImeSkupine'
        Title.Caption = 'Skupina'
        Width = 169
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'RACUN_ID'
        Title.Caption = 'Ra'#269'un'
        Width = 57
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_zapored'
        Title.Caption = 'Zaporedni'
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_RACUNA'
        Title.Caption = 'Datum ra'#269'una'
        Width = 101
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_status'
        Title.Caption = 'Status'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Opis_vrsta'
        Title.Caption = 'Vrsta'
        Visible = True
      end>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 930
    Height = 41
    Align = alTop
    Color = 12477460
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 730
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 59
      Height = 16
      Caption = 'Ime gosta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object edtSearch: TEdit
      Left = 88
      Top = 10
      Width = 121
      Height = 24
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 0
    end
  end
  object sqlRacuni: TFDQuery
    OnCalcFields = sqlRacuniCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select racuni.racun_id, racuni.racun_zap, racuni.datum_racuna,'
      '       racuni.status, racuni.hotel_prost, racuni.partner_id,'
      
        '       substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZ' +
        'IV),1,35) as NAZIV'
      'from racuni, gost'
      'where racuni.gost_id = gost.gost_id(+) and'
      '      racuni.obrat_id = :Obrat'
      'order by naziv')
    Left = 120
    Top = 221
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end>
    object sqlRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuniDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacuniNAZIV: TStringField
      DisplayWidth = 35
      FieldName = 'NAZIV'
      Size = 35
    end
    object sqlRacuniSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacuniHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuniOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Size = 15
      Calculated = True
    end
    object sqlRacuniOpis_status: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_status'
      Size = 15
      Calculated = True
    end
    object sqlRacuniOpis_vrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Size = 15
      Calculated = True
    end
    object sqlRacuniPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRacuniImeSkupine: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeSkupine'
      Size = 30
      Calculated = True
    end
  end
  object ds_sqlRacuni: TDataSource
    DataSet = sqlRacuni
    Left = 48
    Top = 221
  end
end
