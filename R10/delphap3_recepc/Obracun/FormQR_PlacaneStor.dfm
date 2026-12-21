object QRPlacaneStor: TQRPlacaneStor
  Left = 97
  Top = 116
  Width = 829
  Height = 544
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 44
  VertScrollBar.Range = 2000
  Caption = 'QuickReport List'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  TextHeight = 16
  object QuickReport: TQuickRep
    Left = 2
    Top = -46
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickReportBeforePrint
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial Narrow CE'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    OnNeedData = QuickReportNeedData
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = First
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrintIfEmpty = False
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 111
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        293.687500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 647
        Top = 4
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          1711.854166666667000000
          10.583333333333330000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran: '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 129
        Top = 30
        Width = 461
        Height = 17
        Size.Values = (
          44.979166666666670000
          341.312500000000000000
          79.375000000000000000
          1219.729166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'PREGLED PLA'#268'ANIH STORITEV IN DAVKA'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 72
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          190.500000000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 64
        Top = 72
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          190.500000000000000000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv_obrate'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = Naziv_obratePrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 224
        Top = 46
        Width = 24
        Height = 17
        Size.Values = (
          44.979166666666670000
          592.666666666666700000
          121.708333333333300000
          63.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Od : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object DatumOd: TQRLabel
        Left = 248
        Top = 46
        Width = 45
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
          121.708333333333300000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumOd'
        Color = clWhite
        OnPrint = DatumOdPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 336
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
          121.708333333333300000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object DatumDo: TQRLabel
        Left = 360
        Top = 46
        Width = 44
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          121.708333333333300000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumDo'
        Color = clWhite
        OnPrint = DatumDoPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 96
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          254.000000000000000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 783
      Width = 718
      Height = 24
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 622
        Top = 4
        Width = 96
        Height = 17
        Size.Values = (
          44.979166666666670000
          1645.708333333333000000
          10.583333333333330000
          254.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupajStoritve: TQRBand
      Left = 38
      Top = 406
      Width = 718
      Height = 59
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        156.104166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel6: TQRLabel
        Left = 0
        Top = 5
        Width = 83
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          13.229166666666670000
          219.604166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SKUPAJ OBRAT'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 338
        Top = 5
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          13.229166666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr33: TQRExpr
        Left = 414
        Top = 5
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          13.229166666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr34: TQRExpr
        Left = 490
        Top = 5
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          13.229166666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr35: TQRExpr
        Left = 566
        Top = 5
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          13.229166666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr36: TQRExpr
        Left = 642
        Top = 5
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          13.229166666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaG_N: TQRBand
      Left = 38
      Top = 325
      Width = 718
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel7: TQRLabel
        Left = 0
        Top = 8
        Width = 33
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          21.166666666666670000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '********'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 29
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          76.729166666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr3: TQRExpr
        Left = 338
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr25: TQRExpr
        Left = 414
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr26: TQRExpr
        Left = 490
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr27: TQRExpr
        Left = 566
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr28: TQRExpr
        Left = 642
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaVrste: TQRBand
      Left = 38
      Top = 301
      Width = 718
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel8: TQRLabel
        Left = 0
        Top = 5
        Width = 17
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          13.229166666666670000
          44.979166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '****'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 224
        Top = 3
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666700000
          592.666666666667000000
          7.937500000000000000
          132.291666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.KOLICINA)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 338
        Top = 3
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          7.937500000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr21: TQRExpr
        Left = 414
        Top = 3
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          7.937500000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr22: TQRExpr
        Left = 490
        Top = 3
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          7.937500000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr23: TQRExpr
        Left = 566
        Top = 3
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          7.937500000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr24: TQRExpr
        Left = 642
        Top = 3
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          7.937500000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaKateg: TQRBand
      Left = 38
      Top = 365
      Width = 718
      Height = 41
      AlignToBottom = False
      BeforePrint = NogaKategBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.479166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel10: TQRLabel
        Left = 0
        Top = 8
        Width = 95
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          21.166666666666670000
          251.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skapaj kategorija'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 29
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          76.729166666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr4: TQRExpr
        Left = 338
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr29: TQRExpr
        Left = 414
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr30: TQRExpr
        Left = 490
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr31: TQRExpr
        Left = 566
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr32: TQRExpr
        Left = 642
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_PlacStor.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object Group_Kateg: TQRGroup
      Left = 38
      Top = 211
      Width = 718
      Height = 24
      AlignToBottom = False
      BeforePrint = Group_KategBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sql_PlacStor.KATEGORIJA'
      FooterBand = NogaKateg
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object OpisKategirije: TQRLabel
        Left = 60
        Top = 4
        Width = 78
        Height = 16
        Size.Values = (
          42.333333333333330000
          158.750000000000000000
          10.583333333333330000
          206.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisKategirije'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = OpisKategirijePrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 0
        Top = 4
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Kategorija :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Group_G_N: TQRGroup
      Left = 38
      Top = 235
      Width = 718
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sql_PlacStor.TIP_PLACILO_ID'
      FooterBand = NogaG_N
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object OpisG_N: TQRLabel
        Left = 0
        Top = 4
        Width = 47
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisG_N'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = OpisG_NPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Group_Vrsta: TQRGroup
      Left = 38
      Top = 259
      Width = 718
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'VRSTA_STORITVE'
      FooterBand = NogaVrste
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object VrstaStor: TQRLabel
        Left = 0
        Top = 4
        Width = 74
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'VrstaStoritve'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = VrstaStorPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_Storitve: TQRSubDetail
      Left = 38
      Top = 283
      Width = 718
      Height = 18
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sql_PlacStor
      FooterBand = SkupajStoritve
      HeaderBand = GlavaStoritve
      PrintBefore = False
      PrintIfEmpty = False
      object Naziv_Storitve: TQRLabel
        Left = 0
        Top = 1
        Width = 192
        Height = 17
        Size.Values = (
          44.979166666666700000
          0.000000000000000000
          2.645833333333330000
          508.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Naziv_Storitve'
        Color = clWhite
        OnPrint = Naziv_StoritvePrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Kolicina: TQRDBText
        Left = 224
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666700000
          592.666666666667000000
          2.645833333333330000
          132.291666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'KOLICINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Cena: TQRDBText
        Left = 276
        Top = 1
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666700000
          730.250000000000000000
          2.645833333333330000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'Cena'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Znesek: TQRDBText
        Left = 338
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          2.645833333333330000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 196
        Top = 0
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666700000
          518.583333333333000000
          0.000000000000000000
          66.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'DAVEK_PROC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 414
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          2.645833333333330000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'POPUST'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 490
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          2.645833333333330000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'BRUTO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 566
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          2.645833333333330000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'Osnova'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 642
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          2.645833333333330000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_PlacStor
        DataField = 'Davek'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaStoritve: TQRBand
      Left = 38
      Top = 149
      Width = 718
      Height = 62
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        164.041666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRShape7: TQRShape
        Left = 0
        Top = 32
        Width = 718
        Height = 25
        Size.Values = (
          66.145833333333300000
          0.000000000000000000
          84.666666666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Brush.Color = clSilver
        Pen.Style = psClear
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel11: TQRLabel
        Left = 240
        Top = 10
        Width = 204
        Height = 17
        Size.Values = (
          44.979166666666670000
          635.000000000000000000
          26.458333333333330000
          539.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OBRA'#268'UN PLA'#268'ANIH STORITEV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel26: TQRLabel
        Left = 0
        Top = 35
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          92.604166666666670000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv storitve'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel27: TQRLabel
        Left = 240
        Top = 35
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          635.000000000000000000
          92.604166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Koli'#269'ina'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel28: TQRLabel
        Left = 312
        Top = 35
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          92.604166666666670000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cena'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 196
        Top = 35
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          518.583333333333300000
          92.604166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Procent'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 380
        Top = 35
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          1005.416666666667000000
          92.604166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Storitve'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel21: TQRLabel
        Left = 456
        Top = 35
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          92.604166666666670000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Popust'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel22: TQRLabel
        Left = 532
        Top = 35
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1407.583333333333000000
          92.604166666666670000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Promet'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 604
        Top = 35
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1598.083333333333000000
          92.604166666666670000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Osnova'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel24: TQRLabel
        Left = 688
        Top = 35
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1820.333333333333000000
          92.604166666666670000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Davek'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_Davek: TQRSubDetail
      Left = 38
      Top = 575
      Width = 718
      Height = 18
      AlignToBottom = False
      BeforePrint = SubDetail_DavekBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sql_Davek
      FooterBand = SkupajDavek
      HeaderBand = GlavaDavka
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText1: TQRDBText
        Left = 0
        Top = 0
        Width = 192
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          0.000000000000000000
          508.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 196
        Top = 0
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          518.583333333333300000
          0.000000000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'DAVEK_PROC'
        OnPrint = QRDBText2Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 338
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          894.291666666666700000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'ZNESEK'
        OnPrint = QRDBText3Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 414
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'POPUST'
        OnPrint = QRDBText4Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 490
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'BRUTO'
        OnPrint = QRDBText5Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 566
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1497.541666666667000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'Osnova'
        OnPrint = QRDBText6Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 642
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1698.625000000000000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sql_Davek
        DataField = 'Davek'
        OnPrint = QRDBText7Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaDavka: TQRBand
      Left = 38
      Top = 465
      Width = 718
      Height = 62
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        164.041666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRShape8: TQRShape
        Left = 0
        Top = 32
        Width = 718
        Height = 25
        Size.Values = (
          66.145833333333300000
          0.000000000000000000
          84.666666666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Brush.Color = clSilver
        Pen.Style = psClear
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel12: TQRLabel
        Left = 264
        Top = 10
        Width = 114
        Height = 17
        Size.Values = (
          44.979166666666670000
          698.500000000000000000
          26.458333333333330000
          301.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OBRA'#268'UN DAVKA'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel30: TQRLabel
        Left = 0
        Top = 35
        Width = 105
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          92.604166666666670000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv dav'#269'ne stopnje'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel31: TQRLabel
        Left = 196
        Top = 35
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          518.583333333333300000
          92.604166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Procent'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel32: TQRLabel
        Left = 380
        Top = 35
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          1005.416666666667000000
          92.604166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Storitve'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 456
        Top = 35
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          92.604166666666670000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Popust'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel34: TQRLabel
        Left = 532
        Top = 35
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1407.583333333333000000
          92.604166666666670000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Promet'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel35: TQRLabel
        Left = 604
        Top = 35
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1598.083333333333000000
          92.604166666666670000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Osnova'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel36: TQRLabel
        Left = 688
        Top = 35
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1820.333333333333000000
          92.604166666666670000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Davek'
        Color = clSilver
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupajDavek: TQRBand
      Left = 38
      Top = 691
      Width = 718
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel14: TQRLabel
        Left = 0
        Top = 5
        Width = 83
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          13.229166666666670000
          219.604166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SKUPAJ OBRAT'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr16: TQRExpr
        Left = 338
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr17: TQRExpr
        Left = 414
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr18: TQRExpr
        Left = 490
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr19: TQRExpr
        Left = 566
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr20: TQRExpr
        Left = 642
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object Group_Kateg_davek: TQRGroup
      Left = 38
      Top = 527
      Width = 718
      Height = 24
      AlignToBottom = False
      BeforePrint = Group_Kateg_davekBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sql_Davek.KATEGORIJA'
      FooterBand = Noga_kateg_davek
      Master = SubDetail_Davek
      ReprintOnNewPage = False
      object QRLabel17: TQRLabel
        Left = 60
        Top = 4
        Width = 78
        Height = 16
        Size.Values = (
          42.333333333333330000
          158.750000000000000000
          10.583333333333330000
          206.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisKategirije'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel17Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 0
        Top = 4
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Kategorija :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Noga_G_N_davek: TQRBand
      Left = 38
      Top = 611
      Width = 718
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel16: TQRLabel
        Left = 0
        Top = 8
        Width = 33
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          21.166666666666670000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '********'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 29
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          76.729166666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr6: TQRExpr
        Left = 338
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr7: TQRExpr
        Left = 414
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 490
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 566
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 642
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object Group_G_N_Davek: TQRGroup
      Left = 38
      Top = 551
      Width = 718
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sql_Davek.TIP_PLACILO_ID'
      FooterBand = Noga_G_N_davek
      Master = SubDetail_Davek
      ReprintOnNewPage = False
      object QRLabel15: TQRLabel
        Left = 0
        Top = 4
        Width = 47
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisG_N'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel15Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Noga_kateg_davek: TQRBand
      Left = 38
      Top = 651
      Width = 718
      Height = 40
      AlignToBottom = False
      BeforePrint = Noga_kateg_davekBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel18: TQRLabel
        Left = 0
        Top = 8
        Width = 95
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          21.166666666666670000
          251.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skapaj kategorija'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape5: TQRShape
        Left = 0
        Top = 29
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          76.729166666666700000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr11: TQRExpr
        Left = 338
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          894.291666666667000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr12: TQRExpr
        Left = 414
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1095.375000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr13: TQRExpr
        Left = 490
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1296.458333333330000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr14: TQRExpr
        Left = 566
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1497.541666666670000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr15: TQRExpr
        Left = 642
        Top = 8
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          1698.625000000000000000
          21.166666666666700000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_Davek
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sql_Davek.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 731
      Width = 718
      Height = 52
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        137.583333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel4: TQRLabel
        Left = 0
        Top = 9
        Width = 191
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          23.812500000000000000
          505.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pregled zajema ra'#269'une od '#353'tevilke'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object MinR: TQRLabel
        Left = 166
        Top = 9
        Width = 28
        Height = 16
        Size.Values = (
          42.333333333333330000
          439.208333333333300000
          23.812500000000000000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MinR'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel19: TQRLabel
        Left = 218
        Top = 9
        Width = 65
        Height = 16
        Size.Values = (
          42.333333333333330000
          576.791666666666700000
          23.812500000000000000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do '#353'tevilke '
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object MaxR: TQRLabel
        Left = 276
        Top = 9
        Width = 30
        Height = 16
        Size.Values = (
          42.333333333333330000
          730.250000000000000000
          23.812500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MaxR'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel42: TQRLabel
        Left = 0
        Top = 26
        Width = 181
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          68.791666666666670000
          478.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pregled zajema avans. ra'#269'. od '#353't.'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object MinAvR: TQRLabel
        Left = 166
        Top = 26
        Width = 28
        Height = 16
        Size.Values = (
          42.333333333333330000
          439.208333333333300000
          68.791666666666670000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MinR'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel44: TQRLabel
        Left = 218
        Top = 26
        Width = 65
        Height = 16
        Size.Values = (
          42.333333333333330000
          576.791666666666700000
          68.791666666666670000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do '#353'tevilke '
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object MaxAvR: TQRLabel
        Left = 276
        Top = 26
        Width = 30
        Height = 16
        Size.Values = (
          42.333333333333330000
          730.250000000000000000
          68.791666666666670000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MaxR'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 593
      Width = 718
      Height = 18
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = SubDetail_Davek
      PrintOrder = cboAfterParent
      object QRLabel25: TQRLabel
        Left = 0
        Top = 0
        Width = 192
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          0.000000000000000000
          508.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel25'
        Color = clWhite
        OnPrint = QRLabel25Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel29: TQRLabel
        Left = 196
        Top = 0
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          518.583333333333300000
          0.000000000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel29'
        Color = clWhite
        OnPrint = QRLabel29Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel37: TQRLabel
        Left = 338
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          894.291666666666700000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel37'
        Color = clWhite
        OnPrint = QRLabel37Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 414
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel38'
        Color = clWhite
        OnPrint = QRLabel38Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel39: TQRLabel
        Left = 490
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel39'
        Color = clWhite
        OnPrint = QRLabel39Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel40: TQRLabel
        Left = 566
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1497.541666666667000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel40'
        Color = clWhite
        OnPrint = QRLabel40Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel41: TQRLabel
        Left = 642
        Top = 0
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1698.625000000000000000
          0.000000000000000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel41'
        Color = clWhite
        OnPrint = QRLabel41Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
  end
  object sql_PlacStor: TFDQuery
    OnCalcFields = sql_PlacStorCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select decode(TIP_PROSTOR.KATEGORIJA_ID,null,0,TIP_PROSTOR.KATEG' +
        'ORIJA_ID) as KATEGORIJA,'
      '       RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'RACUN_STORITVE.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      
        '       sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RAC' +
        'UN_STORITVE.VREDNOST_POPUSTA) as Bruto,'
      '       sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust'
      'from RACUNI,RACUN_STORITVE,PREMESTITEV,TIP_PROSTOR'
      'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+) and'
      '      PREMESTITEV.VRSTA_STORITVE(+)=3 and'
      '      PREMESTITEV.STATUS(+)='#39'A'#39' and'
      
        '      PREMESTITEV.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) a' +
        'nd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) a' +
        'nd'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDat and'
      '      RACUNI.DATUM_RACUNA <= :DoDat and'
      '      RACUNI.STATUS between 1 and 2'
      
        'group by decode(TIP_PROSTOR.KATEGORIJA_ID,null,0,TIP_PROSTOR.KAT' +
        'EGORIJA_ID),'
      '         RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '         RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D,RACUN_STORITVE.DAVEK_PROC'
      'order by KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '         RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_I' +
        'D,RACUN_STORITVE.DAVEK_PROC')
    Left = 104
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 36251d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 36506d
      end>
    object sql_PlacStorKATEGORIJA: TFloatField
      FieldName = 'KATEGORIJA'
    end
    object sql_PlacStorTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sql_PlacStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sql_PlacStorSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sql_PlacStorDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sql_PlacStorKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_PlacStorZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_PlacStorPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_PlacStorBRUTO: TFloatField
      FieldName = 'BRUTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_PlacStorCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sql_PlacStorOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sql_PlacStorDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sql_Davek: TFDQuery
    OnCalcFields = sql_DavekCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select decode(TIP_PROSTOR.KATEGORIJA_ID,null,0,TIP_PROSTOR.KATEG' +
        'ORIJA_ID) as KATEGORIJA,'
      '       RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '       RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARIFA' +
        '.NAZIV,TARIFA.LASTNOSTI,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      
        '       sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RAC' +
        'UN_STORITVE.VREDNOST_POPUSTA) as Bruto,'
      '       sum(RACUN_STORITVE.VREDNOST_POPUSTA) as Popust'
      'from RACUNI,RACUN_STORITVE,PREMESTITEV,TIP_PROSTOR,TARIFA'
      'where RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP and'
      '      RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and'
      '      RACUNI.PRIJAVA_ID=PREMESTITEV.PRIJAVA_ID(+) and'
      '      PREMESTITEV.VRSTA_STORITVE(+)=3 and'
      '      PREMESTITEV.STATUS(+)='#39'A'#39' and'
      
        '      PREMESTITEV.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA(+) a' +
        'nd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID(+) a' +
        'nd'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDat and'
      '      RACUNI.DATUM_RACUNA <= :DoDat and'
      '      RACUNI.STATUS between 1 and 2'
      
        'group by decode(TIP_PROSTOR.KATEGORIJA_ID,null,0,TIP_PROSTOR.KAT' +
        'EGORIJA_ID),'
      '         RACUN_STORITVE.TIP_PLACILO_ID,'
      
        '         RACUN_STORITVE.TARIFA_ID,RACUN_STORITVE.DAVEK_PROC,TARI' +
        'FA.NAZIV,TARIFA.LASTNOSTI'
      
        'order by KATEGORIJA,RACUN_STORITVE.TIP_PLACILO_ID,RACUN_STORITVE' +
        '.TARIFA_ID')
    Left = 204
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 36251d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 36506d
      end>
    object sql_DavekKATEGORIJA: TFloatField
      FieldName = 'KATEGORIJA'
    end
    object sql_DavekTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sql_DavekTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sql_DavekDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sql_DavekNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sql_DavekZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_DavekBRUTO: TFloatField
      FieldName = 'BRUTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_DavekPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sql_DavekOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sql_DavekDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sql_DavekLASTNOSTI: TStringField
      FieldName = 'LASTNOSTI'
      Size = 30
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 400
    Top = 256
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 408
    Top = 264
  end
end
