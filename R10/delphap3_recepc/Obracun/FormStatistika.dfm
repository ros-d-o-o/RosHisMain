object frmStatistika: TfrmStatistika
  Left = 26
  Top = 111
  Caption = 'Statistika obrata'
  ClientHeight = 496
  ClientWidth = 963
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 477
    Width = 963
    Height = 19
    Panels = <>
    ExplicitTop = 476
    ExplicitWidth = 959
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 963
    Height = 105
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 959
    object Label2: TLabel
      Left = 34
      Top = 43
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 3
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label4: TLabel
      Left = 197
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object EditObrat: TEdit
      Left = 77
      Top = 39
      Width = 268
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
    object EditDatumDo: TMaskEdit
      Left = 270
      Top = 69
      Width = 75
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
      OnExit = EditDatumExit
    end
    object EditDatumOd: TMaskEdit
      Left = 77
      Top = 69
      Width = 75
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
      OnExit = EditDatumExit
    end
    object cbVsiObrati: TCheckBox
      Left = 351
      Top = 43
      Width = 81
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 3
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 961
      Height = 32
      Align = alTop
      Caption = 'Statistika obrata - stanje po dr'#382'avah'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 957
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 439
    Width = 963
    Height = 38
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 438
    ExplicitWidth = 959
    DesignSize = (
      963
      38)
    object btnCancel: TBitBtn
      Left = 880
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 876
    end
    object btnTiskaj: TBitBtn
      Left = 84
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
    object BitBtn1: TBitBtn
      Left = 3
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object ScrollBox: TScrollBox
    Left = 0
    Top = 105
    Width = 963
    Height = 334
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 959
    ExplicitHeight = 333
    object pnlSkupaj: TPanel
      Left = 0
      Top = 289
      Width = 959
      Height = 41
      Align = alBottom
      Enabled = False
      TabOrder = 1
      ExplicitTop = 288
      ExplicitWidth = 955
      object Label7: TLabel
        Left = 324
        Top = 12
        Width = 48
        Height = 16
        Alignment = taRightJustify
        Caption = 'SKUPAJ:'
      end
      object SkupajPrij: TMaskEdit
        Left = 402
        Top = 8
        Width = 70
        Height = 24
        Alignment = taRightJustify
        Enabled = False
        TabOrder = 0
        Text = ''
      end
      object SkupajNoci: TMaskEdit
        Left = 548
        Top = 8
        Width = 70
        Height = 24
        Alignment = taRightJustify
        Enabled = False
        TabOrder = 1
        Text = ''
      end
      object ProcP: TMaskEdit
        Left = 475
        Top = 8
        Width = 70
        Height = 24
        Alignment = taRightJustify
        Enabled = False
        TabOrder = 2
        Text = ''
      end
      object ProcN: TMaskEdit
        Left = 621
        Top = 8
        Width = 70
        Height = 24
        Alignment = taRightJustify
        Enabled = False
        TabOrder = 3
        Text = ''
      end
      object PovpDni: TMaskEdit
        Left = 694
        Top = 8
        Width = 70
        Height = 24
        Alignment = taRightJustify
        Enabled = False
        TabOrder = 4
        Text = ''
      end
    end
    object sgrdStatist: TStringGrid
      Left = 0
      Top = 0
      Width = 959
      Height = 289
      Align = alClient
      ColCount = 6
      DefaultRowHeight = 18
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 0
      OnEnter = sgrdStatistEnter
      ExplicitWidth = 955
      ExplicitHeight = 288
      ColWidths = (
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        18
        18)
    end
  end
  object SQL_Statistika: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT DRZAVA.DRZAVA_ID, DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '       SINT_GOSTI.KATEGORIJA_ID,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev,'
      
        '       round(decode(SUM(SINT_GOSTI.STEV_PRIJAV),0,0,SUM(SINT_GOS' +
        'TI.STEV_NOCITEV)/SUM(SINT_GOSTI.STEV_PRIJAV)),2) as Povp_D'
      'FROM SINT_GOSTI, DRZAVA'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+)'
      'GROUP BY DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '         SINT_GOSTI.KATEGORIJA_ID'
      'ORDER BY SINT_GOSTI.KATEGORIJA_ID,DRZAVA.DRZAVA_ID')
    Left = 628
    Top = 48
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 35797d
      end>
  end
end
