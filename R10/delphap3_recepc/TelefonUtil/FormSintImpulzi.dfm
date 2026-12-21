object frmSintImpulzi: TfrmSintImpulzi
  Left = 46
  Top = 91
  Caption = 'frmSintImpulzi'
  ClientHeight = 629
  ClientWidth = 954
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
    Top = 610
    Width = 954
    Height = 19
    Panels = <>
    ExplicitWidth = 831
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 954
    Height = 133
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 831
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
    Top = 511
    Width = 954
    Height = 58
    Align = alBottom
    TabOrder = 2
    ExplicitWidth = 831
    object Label8: TLabel
      Left = 724
      Top = 4
      Width = 58
      Height = 16
      Caption = 'SKUPAJ :'
    end
    object Label9: TLabel
      Left = 270
      Top = 4
      Width = 69
      Height = 16
      Caption = 'PLA'#268'ANO :'
    end
    object Label10: TLabel
      Left = 496
      Top = 4
      Width = 64
      Height = 16
      Caption = 'ODPRTO :'
    end
    object EditKol: TEdit
      Left = 724
      Top = 22
      Width = 80
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditKol'
    end
    object EditVred: TEdit
      Left = 824
      Top = 22
      Width = 100
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Text = 'EditVred'
    end
    object EditKol_OK: TEdit
      Left = 270
      Top = 22
      Width = 80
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
    object EditVred_OK: TEdit
      Left = 370
      Top = 22
      Width = 100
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
    object EditKol_O: TEdit
      Left = 496
      Top = 22
      Width = 80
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
    object EditVred_O: TEdit
      Left = 598
      Top = 22
      Width = 100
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
  end
  object grdImpulzi: TDBGrid
    Left = 0
    Top = 133
    Width = 954
    Height = 378
    Align = alClient
    DataSource = dmImpulzi
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEnter = grdImpulziEnter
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
        FieldName = 'Cena'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOL_PLACANO'
        Title.Caption = 'Impulzi - pla'#269'ano'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VRED_PLACANO'
        Title.Caption = 'Vrednost - pla'#269'ano'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOL_ODPRTO'
        Title.Caption = 'Impulzi - odprto'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VRED_ODPRTO'
        Title.Caption = 'Vrednost - odprto'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOL_SKUP'
        Title.Caption = 'Impulzi - skupaj'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VRED_SKUP'
        Title.Caption = 'Vrednost - skupaj'
        Width = 120
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 569
    Width = 954
    Height = 41
    Align = alBottom
    TabOrder = 4
    ExplicitWidth = 831
    object btnTiskaj: TBitBtn
      Left = 584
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
    object BitBtn2: TBitBtn
      Left = 704
      Top = 8
      Width = 75
      Height = 25
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object sqlImpulzi: TFDQuery
    OnCalcFields = sqlImpulziCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select TELEFON_ID,SOBA_ID,'
      '       sum(decode(STATUS,1,IMPULZI,0)) as KOL_PLACANO,'
      '       sum(decode(STATUS,1,IMPULZI*CENA,0)) as VRED_PLACANO,'
      '       sum(decode(STATUS,1,0,IMPULZI)) as KOL_ODPRTO,'
      '       sum(decode(STATUS,1,0,IMPULZI*CENA)) as VRED_ODPRTO'
      'from IMPULZI'
      'where TELEFON_ID>=:TelOd and'
      '      TELEFON_ID<=:TelDo and'
      '      DATUM_KLICA>=:OdDat and'
      '      DATUM_KLICA<=:DoDat'
      'group by TELEFON_ID,SOBA_ID'
      'order by TELEFON_ID,SOBA_ID'
      '')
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
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 36161d
      end>
    object sqlImpulziTELEFON_ID: TFloatField
      FieldName = 'TELEFON_ID'
    end
    object sqlImpulziSOBA_ID: TFloatField
      FieldName = 'SOBA_ID'
    end
    object sqlImpulziKOL_PLACANO: TFloatField
      FieldName = 'KOL_PLACANO'
    end
    object sqlImpulziVRED_PLACANO: TFloatField
      FieldName = 'VRED_PLACANO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlImpulziKOL_ODPRTO: TFloatField
      FieldName = 'KOL_ODPRTO'
    end
    object sqlImpulziVRED_ODPRTO: TFloatField
      FieldName = 'VRED_ODPRTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlImpulziCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlImpulziKOL_SKUP: TFloatField
      FieldKind = fkCalculated
      FieldName = 'KOL_SKUP'
      Calculated = True
    end
    object sqlImpulziVRED_SKUP: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VRED_SKUP'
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
