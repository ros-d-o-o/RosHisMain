object frmStanjeGostov: TfrmStanjeGostov
  Left = 44
  Top = 108
  Caption = 'Stanje gostov'
  ClientHeight = 428
  ClientWidth = 648
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 409
    Width = 648
    Height = 19
    Panels = <>
    ExplicitTop = 408
    ExplicitWidth = 644
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 648
    Height = 101
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 644
    object Label2: TLabel
      Left = 35
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 4
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 188
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 78
      Top = 39
      Width = 264
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object EditDatumOd: TMaskEdit
      Left = 78
      Top = 69
      Width = 81
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 261
      Top = 69
      Width = 81
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 646
      Height = 32
      Align = alTop
      Caption = 'Stanje gostov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 3
      ExplicitWidth = 642
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 336
    Width = 648
    Height = 36
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 335
    ExplicitWidth = 644
    object Label7: TLabel
      Left = 220
      Top = 9
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupajNoci_1: TMaskEdit
      Left = 273
      Top = 6
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 0
      Text = '0'
    end
    object SkupajNoci_2: TMaskEdit
      Left = 384
      Top = 6
      Width = 105
      Height = 24
      Alignment = taRightJustify
      Enabled = False
      TabOrder = 1
      Text = '0'
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 372
    Width = 648
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 371
    ExplicitWidth = 644
    DesignSize = (
      648
      37)
    object btnCancel: TBitBtn
      Left = 568
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 564
    end
    object btnTiskaj: TBitBtn
      Left = 4
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
  end
  object sgrdStanje: TStringGrid
    Left = 0
    Top = 101
    Width = 648
    Height = 235
    Align = alClient
    ColCount = 4
    DefaultRowHeight = 18
    RowCount = 2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 644
    ExplicitHeight = 234
    ColWidths = (
      64
      64
      64
      64)
    RowHeights = (
      18
      18)
  end
  object SQL_SintGosti: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select sint_gosti.obrat_id,'
      '       sint_gosti.kategorija_id,'
      '       kategorija.naziv,'
      '       sint_gosti.datum,'
      '       sum(sint_gosti.stev_nocitev) as Nocitev'
      'from sint_gosti, kategorija'
      'where (sint_gosti.obrat_id =:Obrat) AND'
      '      (sint_gosti.kategorija_id = kategorija.kategorija_id) AND'
      '      (sint_gosti.datum >= :DatOd) AND'
      '      (sint_gosti.datum <= :DatDo)'
      'group by sint_gosti.obrat_id,'
      '         sint_gosti.kategorija_id,'
      '         kategorija.naziv,'
      '         sint_gosti.datum'
      'order by sint_gosti.kategorija_id')
    Left = 528
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
      end>
    object SQL_SintGostiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object SQL_SintGostiKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object SQL_SintGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object SQL_SintGostiNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object SQL_SintGostiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
  end
end
