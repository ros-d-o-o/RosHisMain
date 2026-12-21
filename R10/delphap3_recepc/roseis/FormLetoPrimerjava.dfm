object frmLetoPrimerjava: TfrmLetoPrimerjava
  Left = 30
  Top = 69
  Caption = 'LETNA PRIMERJAVA PO TIPIH GOSTOV'
  ClientHeight = 446
  ClientWidth = 664
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 394
    Width = 664
    Height = 33
    Align = alBottom
    TabOrder = 0
    object btnTiskaj: TBitBtn
      Left = 528
      Top = 4
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      TabOrder = 0
      OnClick = btnTiskajClick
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
    end
    object btnClose: TBitBtn
      Left = 621
      Top = 4
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkClose
    end
    object cb3D: TCheckBox
      Left = 40
      Top = 8
      Width = 41
      Height = 17
      Caption = '3D'
      TabOrder = 2
      OnClick = cb3DClick
    end
    object cbStolpic: TCheckBox
      Left = 104
      Top = 8
      Width = 57
      Height = 17
      Caption = 'Stolpi'#269
      TabOrder = 3
      OnClick = cbStolpicClick
    end
  end
  object dpStoritve: TDecisionPivot
    Left = 0
    Top = 65
    Width = 664
    Height = 33
    ButtonAutoSize = True
    DecisionSource = dsNocitve
    GroupLayout = xtHorizontal
    Groups = [xtRows, xtColumns, xtSummaries]
    ButtonSpacing = 3
    ButtonWidth = 64
    ButtonHeight = 24
    GroupSpacing = 10
    BorderWidth = 3
    BorderStyle = bsNone
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object grdStoritve: TDecisionGrid
    Left = 0
    Top = 98
    Width = 664
    Height = 143
    DefaultColWidth = 100
    DefaultRowHeight = 20
    CaptionColor = clActiveCaption
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clCaptionText
    CaptionFont.Height = -11
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = []
    DataColor = clInfoBk
    DataSumColor = clNone
    DataFont.Charset = DEFAULT_CHARSET
    DataFont.Color = clWindowText
    DataFont.Height = -11
    DataFont.Name = 'MS Sans Serif'
    DataFont.Style = []
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = dsNocitve
    Dimensions = <
      item
        FieldName = 'Tip gosta'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Tip programa'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Obrat'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Leto'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Dan'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Mesec'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'NO'#268'ITVE'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'PROMET'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end>
    Totals = True
    ShowCubeEditor = False
    Align = alTop
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 2
  end
  object DecisionGraph1: TDecisionGraph
    Left = 0
    Top = 241
    Width = 664
    Height = 153
    DecisionSource = dsNocitve
    BackImage.Data = {
      055449636F6E0000010002002020100000000000E80200002600000010101000
      00000000280100000E0300002800000020000000400000000100040000000000
      8002000000000000000000000000000000000000000000000000800000800000
      0080800080000000800080008080000080808000C0C0C0000000FF0000FF0000
      00FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000CCCCCCCCCCCCCCCCCCCCCCCC
      CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFCCFFFFFCCCFFCCCCCFFFFFCCCCCFFFFFCCFFFFCCCFFCCCCCCCFFFCC
      CCCCCFFFFCCFFFFCCFFFCCFFFCCFFCCCFFFCCCFFFCCFFFCCCFFCCFFFFFCCFCCF
      FFFFCCFFFCCFFCCCFFFCCFFFFFCCFFFFFFFCCCFFFCCCCCCFFFFCCFFFFFCCFFFF
      CCCCCFFFFCCCCCCCCFFCCFFFFFCCFFCCCCCCFFFFFCCFFFFCCCFCCFFFFFCCFCCC
      CFFFFFFFFCCFFFFFCCFCCFFFFFCCFCCFFFFFCCFFFCCFFFFCCCFFCCFFFCCFFCCF
      FFFCCCFFFCCCCCCCCFFFCCCCCCCFFFCCCCCCCFFFFCCCCCCCFFFFFCCCCCFFFFFC
      CCCCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCCCCCCCCCCCCCCCCCCCCCCCC
      CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF280000001000000020000000
      0100040000000000C00000000000000000000000000000000000000000000000
      00008000008000000080800080000000800080008080000080808000C0C0C000
      0000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00CCCCCCCC
      CCCCCCC0CFFFFFFFFFFFFFC0CFCCFFFFFFCCCFC0CFCCFFFFFCCCFFC0CFCCFFFF
      CCCFFFC0CFCCFFFCCCFFFFC0CFCCFFCCCFFFFFC0CFCCCCCCCCFFFFC0CFCCCCCC
      CCCFFFC0CFCCFFFFFCCCFFC0CFCCFFFFFFCCFFC0CFCCFFFFFCCCFFC0CFCCCCCC
      CCCFFFC0CFCCCCCCCCFFFFC0CFFFFFFFFFFFFFC0CCCCCCCCCCCCCCC000010000
      0001000000010000000100000001000000010000000100000001000000010000
      00010000000100000001000000010000000100000001000000010000}
    BottomWall.Brush.Style = bsBDiagonal
    BottomWall.Color = 4194304
    BottomWall.Pen.Color = clBlue
    Gradient.Visible = True
    LeftWall.Brush.Style = bsBDiagonal
    LeftWall.Pen.Color = 16384
    Title.Font.Charset = EASTEUROPE_CHARSET
    Title.Font.Height = -13
    Title.Font.Name = 'Arial Narrow CE'
    Title.Text.Strings = (
      'PREGLED NO'#268'ITEV PO TIPIH GOSTOV')
    BackColor = clBtnFace
    BottomAxis.Axis.Width = 3
    BottomAxis.Grid.Width = 2
    BottomAxis.Increment = 1.000000000000000000
    BottomAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    BottomAxis.LabelsFont.Name = 'Arial Narrow CE'
    BottomAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    BottomAxis.Title.Font.Name = 'Arial Narrow CE'
    BottomAxis.TitleSize = 30
    Chart3DPercent = 30
    LeftAxis.Axis.Visible = False
    LeftAxis.ExactDateTime = False
    LeftAxis.Increment = 1.000000000000000000
    LeftAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    LeftAxis.LabelsFont.Name = 'Arial Narrow CE'
    LeftAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    LeftAxis.Title.Font.Name = 'Arial Narrow CE'
    Legend.Font.Charset = EASTEUROPE_CHARSET
    Legend.Font.Name = 'Arial Narrow CE'
    Legend.TextStyle = ltsPlain
    RightAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    RightAxis.LabelsFont.Name = 'Arial Narrow CE'
    RightAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    RightAxis.Title.Font.Name = 'Arial Narrow CE'
    TopAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    TopAxis.LabelsFont.Name = 'Arial Narrow CE'
    TopAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    TopAxis.Title.Font.Name = 'Arial Narrow CE'
    View3D = False
    Align = alClient
    BorderStyle = bsNone
    TabOrder = 3
    object Series8: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      Title = 'Template: Leto'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Leto'
      Style = 61
    end
    object Series9: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = 'Template: Dan'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Dan'
      Style = 61
    end
    object Series10: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = 'Template: Mesec'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Mesec'
      Style = 61
    end
    object Series4: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = 'Template: Tip gosta'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Tip gosta'
      Style = 61
    end
    object Series5: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = 'Template: Tip programa'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Tip programa'
      Style = 61
    end
    object Series1: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = 'Template: Obrat'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = 'Template: Obrat'
      Style = 61
    end
    object Series2: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      SeriesColor = clRed
      Title = '1999'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = '1999'
      Style = 40
    end
    object Series3: TBarSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      Title = '2000'
      Gradient.Direction = gdTopBottom
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      Identifier = '2000'
      Style = 40
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 427
    Width = 664
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 664
    Height = 65
    Align = alTop
    TabOrder = 5
    object Label2: TLabel
      Left = 24
      Top = 16
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 24
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 168
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object EditObrat: TEdit
      Left = 80
      Top = 12
      Width = 225
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 80
      Top = 36
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 225
      Top = 36
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      OnExit = edDatumDoExit
    end
    object btnPrikaz: TBitBtn
      Left = 352
      Top = 34
      Width = 75
      Height = 25
      Caption = 'Prika'#382'i'
      TabOrder = 3
      OnClick = btnPrikazClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300030003
        0003333377737773777333333333333333333FFFFFFFFFFFFFFF770000000000
        0000777777777777777733039993BBB3CCC3337F737F737F737F37039993BBB3
        CCC3377F737F737F737F33039993BBB3CCC33F7F737F737F737F77079997BBB7
        CCC77777737773777377330399930003CCC3337F737F7773737F370399933333
        CCC3377F737F3333737F330399933333CCC33F7F737FFFFF737F770700077777
        CCC77777777777777377330333333333CCC3337F33333333737F370333333333
        0003377F33333333777333033333333333333F7FFFFFFFFFFFFF770777777777
        7777777777777777777733333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object dcNocitve: TDecisionCube
    DataSet = sqlNocitve
    DimensionMap = <
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_GOSTA'
        BaseName = 'TIP_GOST.NAZIV'
        Name = 'Tip gosta'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'TIP_PROGRAMA'
        BaseName = 'TIP_PROGRAM.NAZIV'
        Name = 'Tip programa'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'DRZAVA'
        BaseName = 'DRZAVA.OZNAKA'
        Name = 'Dr'#382'ava'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 50
        Active = False
      end
      item
        ActiveFlag = diInactive
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        BaseName = 'SINT_GOSTI.DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binMonth
        ValueCount = 5
        Active = False
        StartValue = 35431.000000000000000000
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'OBRAT'
        BaseName = 'STR_MESTO.NAZIV'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'NOCITVE'
        BaseName = 'SINT_GOSTI.STEV_NOCITEV'
        Name = 'NO'#268'ITVE'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'LETO'
        Name = 'Leto'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'DAN'
        Name = 'Dan'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 61
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'MESEC'
        Name = 'Mesec'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftFloat
        Fieldname = 'PROMET'
        Name = 'PROMET'
        DerivedFrom = -1
        DimensionType = dimSum
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = True
    MaxDimensions = 6
    MaxSummaries = 10
    MaxCells = 0
    Left = 456
    Top = 8
  end
  object dsNocitve: TDecisionSource
    DecisionCube = dcNocitve
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    Left = 460
    Top = 56
    DimensionCount = 6
    SummaryCount = 2
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      2
      0
      1
      0
      0
      2
      -1
      2
      1
      0
      2
      -1
      2
      2
      0
      1
      0
      1
      0
      0
      2
      -1
      2
      3
      0
      2
      -1
      2
      4
      0)
  end
  object sqlNocitve: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT TIP_GOST.NAZIV as TIP_GOSTA, TIP_PROGRAM.NAZIV as TIP_PRO' +
        'GRAMA,'
      '       DRZAVA.OZNAKA as DRZAVA,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       DATUM,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'YYYY'#39')),4) as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM-mon.DD'#39')),9) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),12) as MESE' +
        'C,'
      '       SUM( STEV_NOCITEV ) NOCITVE,'
      '       SUM( PROMET_H+PROMET_D+PROMET_Z+PROMET_T ) PROMET'
      'FROM SINT_GOSTI,TIP_GOST,TIP_PROGRAM,DRZAVA,STR_MESTO'
      'WHERE SINT_GOSTI.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND'
      '      SINT_GOSTI.PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      SINT_GOSTI.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      ((DATUM BETWEEN :DatOd AND :DatDo) OR'
      '       (DATUM BETWEEN :DatOdL AND :DatDoL))'
      
        'GROUP BY TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,DRZAVA.OZNAKA,DATUM,ST' +
        'R_MESTO.NAZIV'
      '')
    Left = 464
    Top = 112
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36586d
      end
      item
        DataType = ftDateTime
        Name = 'DatOdL'
        ParamType = ptUnknown
        Value = 36161d
      end
      item
        DataType = ftDateTime
        Name = 'DatDoL'
        ParamType = ptUnknown
        Value = 36220d
      end>
    object sqlNocitveTIP_GOSTA: TStringField
      FieldName = 'TIP_GOSTA'

      Size = 30
    end
    object sqlNocitveTIP_PROGRAMA: TStringField
      FieldName = 'TIP_PROGRAMA'

      Size = 30
    end
    object sqlNocitveDRZAVA: TStringField
      FieldName = 'DRZAVA'

      Size = 5
    end
    object sqlNocitveDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlNocitveOBRAT: TStringField
      FieldName = 'OBRAT'

      Size = 30
    end
    object sqlNocitveNOCITVE: TFloatField
      FieldName = 'NOCITVE'

    end
    object sqlNocitveLETO: TStringField
      DisplayWidth = 4
      FieldName = 'LETO'
      Size = 4
    end
    object sqlNocitveDAN: TStringField
      DisplayWidth = 9
      FieldName = 'DAN'
      Size = 9
    end
    object sqlNocitveMESEC: TStringField
      DisplayWidth = 12
      FieldName = 'MESEC'
      Size = 12
    end
    object sqlNocitvePROMET: TFloatField
      FieldName = 'PROMET'
      DisplayFormat = '##,###,##0.00'
    end
  end
end
