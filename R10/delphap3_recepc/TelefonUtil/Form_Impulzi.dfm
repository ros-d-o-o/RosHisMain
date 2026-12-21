object frm_Impulzi: Tfrm_Impulzi
  Left = 52
  Top = 55
  Caption = 'frm_Impulzi'
  ClientHeight = 634
  ClientWidth = 1047
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 615
    Width = 1047
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1047
    Height = 133
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 16
      Width = 67
      Height = 16
      Caption = 'Od '#353'tevilke'
    end
    object Label3: TLabel
      Left = 8
      Top = 72
      Width = 66
      Height = 16
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 8
      Top = 96
      Width = 66
      Height = 16
      Caption = 'Do datuma'
    end
    object Label6: TLabel
      Left = 8
      Top = 44
      Width = 67
      Height = 16
      Caption = 'Do '#353'tevilke'
    end
    object Label7: TLabel
      Left = 283
      Top = 16
      Width = 234
      Height = 16
      Caption = 'PREGLED TELEFONSKIH KLICEV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object EditTelefonOd: TEdit
      Left = 80
      Top = 12
      Width = 81
      Height = 24
      TabOrder = 0
      Text = 'EditTelefonOd'
      OnExit = EditTelefonOdExit
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 70
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditUraOd: TMaskEdit
      Left = 176
      Top = 70
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 3
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 80
      Top = 94
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditUraDo: TMaskEdit
      Left = 176
      Top = 94
      Width = 41
      Height = 21
      AutoSelect = False
      EditMask = '00:00;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 5
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
    object EditTelefonDo: TEdit
      Left = 80
      Top = 40
      Width = 81
      Height = 24
      TabOrder = 1
      Text = 'EditTelefon'
      OnExit = EditTelefonDoExit
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 518
    Width = 1047
    Height = 97
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 120
      Top = 12
      Width = 41
      Height = 16
      Caption = 'Impulzi'
    end
    object Label5: TLabel
      Left = 240
      Top = 12
      Width = 54
      Height = 16
      Caption = 'Vrednost'
    end
    object Label8: TLabel
      Left = 28
      Top = 12
      Width = 58
      Height = 16
      Caption = 'SKUPAJ :'
    end
    object Label9: TLabel
      Left = 28
      Top = 40
      Width = 69
      Height = 16
      Caption = 'PLA'#268'ANO :'
    end
    object Label10: TLabel
      Left = 28
      Top = 68
      Width = 64
      Height = 16
      Caption = 'ODPRTO :'
    end
    object Label11: TLabel
      Left = 120
      Top = 40
      Width = 41
      Height = 16
      Caption = 'Impulzi'
    end
    object Label12: TLabel
      Left = 240
      Top = 40
      Width = 54
      Height = 16
      Caption = 'Vrednost'
    end
    object Label13: TLabel
      Left = 120
      Top = 68
      Width = 41
      Height = 16
      Caption = 'Impulzi'
    end
    object Label14: TLabel
      Left = 240
      Top = 68
      Width = 54
      Height = 16
      Caption = 'Vrednost'
    end
    object BitBtn2: TBitBtn
      Left = 708
      Top = 64
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object EditKol: TEdit
      Left = 176
      Top = 8
      Width = 49
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Text = 'EditKol'
    end
    object EditVred: TEdit
      Left = 304
      Top = 8
      Width = 89
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'EditVred'
    end
    object btnTiskaj: TBitBtn
      Left = 588
      Top = 64
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajClick
    end
    object EditKol_OK: TEdit
      Left = 176
      Top = 36
      Width = 49
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Text = 'EditKol'
    end
    object EditVred_OK: TEdit
      Left = 304
      Top = 36
      Width = 89
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Text = 'EditVred'
    end
    object EditKol_O: TEdit
      Left = 176
      Top = 64
      Width = 49
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Text = 'EditKol'
    end
    object EditVred_O: TEdit
      Left = 304
      Top = 64
      Width = 89
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      Text = 'EditVred'
    end
  end
  object grdImpulzi: TDBGrid
    Left = 0
    Top = 133
    Width = 1047
    Height = 385
    Align = alClient
    DataSource = dmImpulzi
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'TELEFON_ID'
        Title.Caption = #352't. telefona'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SOBA_ID'
        Title.Caption = 'Soba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KLICNA_ID'
        Title.Caption = 'Klicna '#353'tevilka'
        Width = 162
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMPULZI'
        Title.Caption = 'Impulzi'
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CENA'
        Title.Caption = 'Cena'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OznakaStatus'
        Title.Caption = 'Status'
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_KLICA'
        Title.Caption = 'Datum klica'
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'URA_TRAJANJE'
        Title.Caption = 'Trajanje'
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATUM_ZAPISA'
        Title.Caption = 'Datum zapisa'
        Width = 101
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Title.Caption = 'Prijava gosta'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RACUN_ID'
        Title.Caption = 'Ra'#269'un'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RACUN_ZAP'
        Title.Caption = 'Zaporedni'
        Visible = True
      end>
  end
  object sqlImpulzi: TFDQuery
    OnCalcFields = sqlImpulziCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from IMPULZI'
      'where TELEFON_ID>=:TelOd and'
      '      TELEFON_ID<=:TelDo and'
      '      SOBA_ID<>:Soba and'
      '      DATUM_KLICA>=:OdDat and'
      '      DATUM_KLICA<=:DoDat')
    Left = 388
    Top = 56
    ParamData = <
      item
        Name = 'TelOd'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'TelDo'
        DataType = ftInteger
        Value = 99999
      end
      item
        Name = 'Soba'
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 36161d
      end>
    object sqlImpulziIMPULZI_AI: TFloatField
      FieldName = 'IMPULZI_AI'
    end
    object sqlImpulziSOBA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SOBA_ID'
    end
    object sqlImpulziTELEFON_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'TELEFON_ID'
    end
    object sqlImpulziKLICNA_ID: TStringField
      FieldName = 'KLICNA_ID'
      Size = 30
    end
    object sqlImpulziDATUM_KLICA: TDateTimeField
      FieldName = 'DATUM_KLICA'
    end
    object sqlImpulziIMPULZI: TFloatField
      Alignment = taLeftJustify
      FieldName = 'IMPULZI'
    end
    object sqlImpulziURA_TRAJANJE: TDateTimeField
      FieldName = 'URA_TRAJANJE'
      DisplayFormat = 'h.nn.ss'
    end
    object sqlImpulziURA_KONEC: TDateTimeField
      FieldName = 'URA_KONEC'
    end
    object sqlImpulziCENA: TFloatField
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlImpulziSTATUS: TFloatField
      Alignment = taLeftJustify
      FieldName = 'STATUS'
    end
    object sqlImpulziDATUM_ZAPISA: TDateTimeField
      FieldName = 'DATUM_ZAPISA'
    end
    object sqlImpulziPRIJAVA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PRIJAVA_ID'
    end
    object sqlImpulziRACUN_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RACUN_ID'
    end
    object sqlImpulziRACUN_ZAP: TFloatField
      Alignment = taLeftJustify
      FieldName = 'RACUN_ZAP'
    end
    object sqlImpulziOznakaStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'OznakaStatus'
      Calculated = True
    end
    object sqlImpulziVrednost: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dmImpulzi: TDataSource
    DataSet = sqlImpulzi
    Left = 452
    Top = 56
  end
end
