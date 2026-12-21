object frmImpulziDS: TfrmImpulziDS
  Left = 142
  Top = 144
  Caption = 'Impulzi - Dodatne Storitve'
  ClientHeight = 409
  ClientWidth = 715
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 390
    Width = 715
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 715
    Height = 113
    Align = alTop
    TabOrder = 1
    object Label2: TLabel
      Left = 8
      Top = 16
      Width = 46
      Height = 16
      Caption = 'Telefon'
    end
    object Label3: TLabel
      Left = 8
      Top = 48
      Width = 66
      Height = 16
      Caption = 'Od datuma'
    end
    object Label4: TLabel
      Left = 8
      Top = 72
      Width = 66
      Height = 16
      Caption = 'Do datuma'
    end
    object btnKab_1: TSpeedButton
      Left = 344
      Top = 5
      Width = 95
      Height = 25
      Caption = 'Kabina &1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnKab_1Click
    end
    object btnKab_3: TSpeedButton
      Left = 344
      Top = 55
      Width = 95
      Height = 25
      Caption = 'Kabina &3'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_3Click
    end
    object btnKab_4: TSpeedButton
      Left = 344
      Top = 80
      Width = 95
      Height = 25
      Caption = 'Kabina &4'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_4Click
    end
    object btnKab_2: TSpeedButton
      Left = 344
      Top = 30
      Width = 95
      Height = 25
      Caption = 'Kabina &2'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_2Click
    end
    object btnKab_5: TSpeedButton
      Left = 456
      Top = 5
      Width = 95
      Height = 25
      Caption = 'Kabina &5'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnKab_5Click
    end
    object btnKab_6: TSpeedButton
      Left = 456
      Top = 30
      Width = 95
      Height = 25
      Caption = 'Kabina &6'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_6Click
    end
    object btnKab_7: TSpeedButton
      Left = 456
      Top = 55
      Width = 95
      Height = 25
      Caption = 'Kabina &7'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_7Click
    end
    object btnKab_8: TSpeedButton
      Left = 456
      Top = 80
      Width = 95
      Height = 25
      Caption = 'Kabina &8'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        003333377777777777F3333091111111103333F7F3F3F3F3F7F3311098080808
        10333777F737373737F313309999999910337F373F3F3F3F3733133309808089
        03337FFF7F7373737FFF1000109999901000777777FFFFF77777701110000000
        111037F337777777F3373099901111109990373F373333373337330999999999
        99033373FFFFFFFFFF7333310000000001333337777777777733333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = btnKab_8Click
    end
    object EditTelefon: TEdit
      Left = 80
      Top = 12
      Width = 81
      Height = 24
      TabOrder = 0
      Text = 'EditTelefon'
      OnExit = EditTelefonExit
    end
    object EditDatumOd: TMaskEdit
      Left = 80
      Top = 46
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
      TabOrder = 1
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditUraOd: TMaskEdit
      Left = 176
      Top = 46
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
      TabOrder = 2
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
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
      TabOrder = 3
      Text = '  /  /    '
      OnExit = EditDatumOdExit
    end
    object EditUraDo: TMaskEdit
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
      TabOrder = 4
      Text = '  :  '
      OnExit = EditDatumOdExit
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 349
    Width = 715
    Height = 41
    Align = alBottom
    TabOrder = 2
    object Label1: TLabel
      Left = 24
      Top = 12
      Width = 47
      Height = 16
      Caption = 'Koli'#269'ina'
    end
    object Label5: TLabel
      Left = 168
      Top = 12
      Width = 54
      Height = 16
      Caption = 'Vrednost'
    end
    object BitBtn2: TBitBtn
      Left = 544
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object EditKol: TEdit
      Left = 80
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
      TabOrder = 2
      Text = 'EditKol'
    end
    object EditVred: TEdit
      Left = 232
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
      TabOrder = 3
      Text = 'EditVred'
    end
    object btnTiskaj: TBitBtn
      Left = 460
      Top = 8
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
      TabOrder = 0
      OnClick = btnTiskajClick
    end
  end
  object grdImpulzi: TDBGrid
    Left = 0
    Top = 113
    Width = 715
    Height = 236
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmImpulzi
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = grdImpulziDblClick
    OnKeyDown = grdImpulziKeyDown
    Columns = <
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
        FieldName = 'Znesek'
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
      
        'select IMPULZI_AI, SOBA_ID, TELEFON_ID, KLICNA_ID, DATUM_KLICA, ' +
        'IMPULZI,'
      '       URA_TRAJANJE, URA_KONEC, CENA, STATUS, DATUM_ZAPISA,'
      
        '       PRIJAVA_ID, RACUN_ID, RACUN_ZAP, nvl(VALUTA_ID,:VValuta) ' +
        'as VALUTA_ID'
      'from IMPULZI'
      'where TELEFON_ID=:Tel and'
      '      DATUM_KLICA>=:OdDat and'
      '      DATUM_KLICA<=:DoDat')
    Left = 602
    Top = 36
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Tel'
        DataType = ftInteger
        ParamType = ptInput
        Value = 420
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 35796d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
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
    object sqlImpulziZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlImpulziVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
  end
  object dmImpulzi: TDataSource
    DataSet = sqlImpulzi
    Left = 668
    Top = 36
  end
end
