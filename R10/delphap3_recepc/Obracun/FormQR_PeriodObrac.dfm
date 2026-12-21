object QRPeriodObrac: TQRPeriodObrac
  Left = 12
  Top = 95
  Width = 766
  Height = 665
  HorzScrollBar.Position = 24
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 29
  VertScrollBar.Range = 2000
  Caption = 'QuickReport List'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 16
  object OpisVrste: TQRLabel
    Left = 116
    Top = 272
    Width = 44
    Height = 15
    Size.Values = (
      39.687500000000000000
      306.916666666666700000
      719.666666666666700000
      116.416666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'OpisVrste'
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
  object QuickReport: TQuickRep
    Left = -24
    Top = -29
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
      Height = 121
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.145833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 658
        Top = 4
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1740.958333333333000000
          10.583333333333330000
          158.750000000000000000)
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
        Left = 304
        Top = 30
        Width = 113
        Height = 17
        Size.Values = (
          44.979166666666670000
          804.333333333333300000
          79.375000000000000000
          298.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PERIODNI OBRA'#268'UN'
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
      object QRShape1: TQRShape
        Left = 8
        Top = 112
        Width = 700
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          296.333333333333300000
          1852.083333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 64
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          169.333333333333300000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 48
        Top = 65
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          171.979166666666700000
          158.750000000000000000)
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
      object QRLabel1: TQRLabel
        Left = 36
        Top = 91
        Width = 59
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          240.770833333333300000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv storitve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 330
        Top = 91
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          873.125000000000000000
          240.770833333333300000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Koli'#269'ina'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 430
        Top = 91
        Width = 23
        Height = 17
        Size.Values = (
          44.979166666666670000
          1137.708333333333000000
          240.770833333333300000
          60.854166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cena'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 502
        Top = 91
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1328.208333333333000000
          240.770833333333300000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Znesek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 264
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          698.500000000000000000
          121.708333333333300000
          58.208333333333330000)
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
        Left = 288
        Top = 46
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          762.000000000000000000
          121.708333333333300000
          103.187500000000000000)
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
        Left = 360
        Top = 46
        Width = 20
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          121.708333333333300000
          52.916666666666670000)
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
        Left = 384
        Top = 46
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          1016.000000000000000000
          121.708333333333300000
          100.541666666666700000)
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
      object QRLabel22: TQRLabel
        Left = 262
        Top = 91
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          693.208333333333300000
          240.770833333333300000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Procent'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 586
        Top = 91
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1550.458333333333000000
          240.770833333333300000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Osnova'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel24: TQRLabel
        Left = 674
        Top = 91
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1783.291666666667000000
          240.770833333333300000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Davek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 632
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
      BandType = rbGroupFooter
      object QRDateTime: TQRSysData
        Left = 633
        Top = 4
        Width = 85
        Height = 17
        Size.Values = (
          44.979166666666670000
          1674.812500000000000000
          10.583333333333330000
          224.895833333333300000)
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
    object NogaVrste: TQRBand
      Left = 38
      Top = 263
      Width = 718
      Height = 41
      AlignToBottom = False
      BeforePrint = NogaVrsteBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.479166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel8: TQRLabel
        Left = 20
        Top = 3
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          52.916666666666670000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel8Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 306
        Top = 3
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          809.625000000000000000
          7.937500000000000000
          158.750000000000000000)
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
        Expression = 'SUM(tblSQL_PeriodObr.KOLICINA)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 458
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1211.791666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 542
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1434.041666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 626
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1656.291666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel28: TQRLabel
        Left = 306
        Top = 19
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          809.625000000000000000
          50.270833333333330000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'QRLabel28'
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
      object QRLabel29: TQRLabel
        Left = 248
        Top = 3
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj no'#269'itve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel27: TQRLabel
        Left = 248
        Top = 19
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
          50.270833333333330000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'No'#269'itve otroci'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Skupaj_Storitve: TQRBand
      Left = 38
      Top = 304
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
      object QRLabel7: TQRLabel
        Left = 12
        Top = 3
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          7.937500000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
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
      object Sk_stor: TQRExpr
        Left = 458
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1211.791666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(tblSQL_PeriodObr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 542
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1434.041666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 626
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1656.291666666667000000
          7.937500000000000000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GrupVrsta: TQRGroup
      Left = 38
      Top = 183
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'VRSTA_STORITVE'
      FooterBand = NogaVrste
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object QRLabel2: TQRLabel
        Left = 12
        Top = 2
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          5.291666666666667000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisVrste'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel2Print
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
      Top = 223
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = tblSQL_PeriodObr
      FooterBand = Skupaj_Storitve
      HeaderBand = Glava_storitev
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText2: TQRDBText
        Left = 32
        Top = 2
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          5.291666666666667000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 306
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          809.625000000000000000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'KOLICINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 372
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          984.250000000000000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'CENA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 458
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1211.791666666667000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 542
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1434.041666666667000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'Osnova'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 626
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1656.291666666667000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'Davek'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 262
        Top = 2
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          693.208333333333300000
          5.291666666666667000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblSQL_PeriodObr
        DataField = 'DAVEK_PROC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_placila: TQRSubDetail
      Left = 38
      Top = 368
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlPeriod_iztr
      FooterBand = Skupaj_placila
      HeaderBand = Glava_placil
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText1: TQRDBText
        Left = 32
        Top = 2
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          5.291666666666667000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPeriod_iztr
        DataField = 'TIP_PLACILO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 418
        Top = 2
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          1105.958333333333000000
          5.291666666666667000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPeriod_iztr
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Skupaj_placila: TQRBand
      Left = 38
      Top = 388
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
      object QRLabel3: TQRLabel
        Left = 12
        Top = 3
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          7.937500000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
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
      object Sk_plac: TQRExpr
        Left = 418
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          1105.958333333333000000
          7.937500000000000000
          317.500000000000000000)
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
        Master = SubDetail_placila
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPeriod_iztr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object Glava_placil: TQRBand
      Left = 38
      Top = 328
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
      BandType = rbGroupHeader
      object QRLabel11: TQRLabel
        Left = 12
        Top = 21
        Width = 105
        Height = 17
        Size.Values = (
          44.979166666666670000
          31.750000000000000000
          55.562500000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'FINAN'#268'NI IZTR'#381'EK'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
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
      object QRShape2: TQRShape
        Left = 8
        Top = 9
        Width = 700
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          23.812500000000000000
          1852.083333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object Glava_storitev: TQRBand
      Left = 38
      Top = 159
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
      BandType = rbGroupHeader
      object QRLabel12: TQRLabel
        Left = 12
        Top = 5
        Width = 133
        Height = 17
        Size.Values = (
          44.979166666666670000
          31.750000000000000000
          13.229166666666670000
          351.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PERIODNA REALIZACIJA'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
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
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 496
      Width = 718
      Height = 136
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        359.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRShape3: TQRShape
        Left = 8
        Top = 9
        Width = 700
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          23.812500000000000000
          1852.083333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel14: TQRLabel
        Left = 12
        Top = 40
        Width = 88
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          105.833333333333300000
          232.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Perodna realizacija'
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
      object QRLabel15: TQRLabel
        Left = 12
        Top = 21
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          55.562500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Za'#269'etni saldo'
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
      object QRLabel16: TQRLabel
        Left = 12
        Top = 59
        Width = 74
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          156.104166666666700000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Finan'#269'ni iztr'#382'ek'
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
      object QRLabel17: TQRLabel
        Left = 12
        Top = 78
        Width = 94
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          206.375000000000000000
          248.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Individualni popusti'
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
      object QRLabel18: TQRLabel
        Left = 12
        Top = 97
        Width = 58
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          256.645833333333300000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odprti saldo'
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
      object SkupStoritve: TQRLabel
        Left = 112
        Top = 40
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          105.833333333333300000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SkupStoritve'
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
      object SkupPlacila: TQRLabel
        Left = 112
        Top = 59
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          156.104166666666700000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SkupPlacila'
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
      object ZacetSaldo: TQRLabel
        Left = 112
        Top = 21
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          55.562500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'ZacetSaldo'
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
      object KoncSaldo: TQRLabel
        Left = 112
        Top = 97
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          256.645833333333300000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'KoncSaldo'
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
      object SkupPopust: TQRLabel
        Left = 112
        Top = 78
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          206.375000000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SkupPopust'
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
      object Razlika: TQRLabel
        Left = 112
        Top = 117
        Width = 120
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          309.562500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Razlika'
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
        Left = 12
        Top = 117
        Width = 68
        Height = 16
        Enabled = False
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          309.562500000000000000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Te'#269'ajna razlika'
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
    object SubDetail_popust: TQRSubDetail
      Left = 38
      Top = 452
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlPeriod_popust
      FooterBand = Skupaj_popust
      HeaderBand = Glava_popust
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText7: TQRDBText
        Left = 32
        Top = 2
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          5.291666666666667000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPeriod_popust
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 418
        Top = 2
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          1105.958333333333000000
          5.291666666666667000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPeriod_popust
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Skupaj_popust: TQRBand
      Left = 38
      Top = 472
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
      object QRLabel20: TQRLabel
        Left = 12
        Top = 3
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          7.937500000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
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
      object Sk_pop: TQRExpr
        Left = 418
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          1105.958333333333000000
          7.937500000000000000
          317.500000000000000000)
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
        Master = SubDetail_popust
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPeriod_popust.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object Glava_popust: TQRBand
      Left = 38
      Top = 412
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
      BandType = rbGroupHeader
      object QRShape4: TQRShape
        Left = 8
        Top = 9
        Width = 700
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          23.812500000000000000
          1852.083333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel21: TQRLabel
        Left = 12
        Top = 21
        Width = 129
        Height = 17
        Size.Values = (
          44.979166666666670000
          31.750000000000000000
          55.562500000000000000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'INDIVIDUALNI POPUSTI'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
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
    end
    object GroupD_T: TQRGroup
      Left = 38
      Top = 203
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'tblSQL_PeriodObr.DOMACI_TUJ'
      FooterBand = NogaD_T
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object QRLabel25: TQRLabel
        Left = 20
        Top = 2
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          52.916666666666670000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Doma'#269'i - tuji'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel25Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NogaD_T: TQRBand
      Left = 38
      Top = 243
      Width = 718
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel26: TQRLabel
        Left = 32
        Top = 2
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          84.666666666666670000
          5.291666666666667000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
      object QRExpr7: TQRExpr
        Left = 306
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          809.625000000000000000
          5.291666666666667000
          158.750000000000000000)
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
        Expression = 'SUM(tblSQL_PeriodObr.KOLICINA)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 458
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1211.791666666667000000
          5.291666666666667000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 542
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1434.041666666667000000
          5.291666666666667000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 626
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1656.291666666667000000
          5.291666666666667000
          211.666666666666700000)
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
        Expression = 'SUM(tblSQL_PeriodObr.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
  end
  object tblSQL_PeriodObr: TFDQuery
    OnCalcFields = tblSQL_PeriodObrCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_STORITVE.VRSTA_STORITVE ,'
      '       SINT_STORITVE.DOMACI_TUJ,'
      '       SINT_STORITVE.STORITEV_ID ,'
      '       STORITEV.NAZIV ,'
      '       SINT_STORITVE.DAVEK_PROC ,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       SINT_STORITVE.OBRAT_ID'
      'FROM SINT_STORITVE , STORITEV'
      
        'WHERE ( SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') ) AND'
      
        '      ( SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) ) AN' +
        'D'
      '      ( SINT_STORITVE.OBRAT_ID =:OBRAT ) AND'
      '      ( SINT_STORITVE.DATUM >=:DATUMOD ) AND'
      '      ( SINT_STORITVE.DATUM <= :DATUMDO )'
      'GROUP BY'
      '      SINT_STORITVE.VRSTA_STORITVE ,'
      '      SINT_STORITVE.DOMACI_TUJ,'
      '      SINT_STORITVE.STORITEV_ID ,'
      '      STORITEV.NAZIV ,'
      '      SINT_STORITVE.DAVEK_PROC ,'
      '      SINT_STORITVE.OBRAT_ID'
      'ORDER BY'
      '      SINT_STORITVE.VRSTA_STORITVE , SINT_STORITVE.DOMACI_TUJ,'
      '      SINT_STORITVE.STORITEV_ID , SINT_STORITVE.DAVEK_PROC')
    Left = 104
    Top = 8
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 35797d
      end>
    object tblSQL_PeriodObrVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblSQL_PeriodObrDOMACI_TUJ: TFloatField
      FieldName = 'DOMACI_TUJ'
    end
    object tblSQL_PeriodObrSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblSQL_PeriodObrNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblSQL_PeriodObrKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object tblSQL_PeriodObrZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object tblSQL_PeriodObrOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblSQL_PeriodObrCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblSQL_PeriodObrDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object tblSQL_PeriodObrOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblSQL_PeriodObrDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sqlPeriod_iztr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO,'
      '       SUM(SINT_PLACILA.ZNESEK) as ZNESEK'
      'from SINT_PLACILA,PLACILO'
      'where SINT_PLACILA.TIP_PLACILO_ID=PLACILO.TIP_PLACILO_ID(+) and'
      '      SINT_PLACILA.DATUM>=:DatumOd and'
      '      SINT_PLACILA.DATUM<=:DatumDo and'
      '      SINT_PLACILA.OBRAT_ID=:Obrat'
      'group by SINT_PLACILA.TIP_PLACILO_ID,PLACILO.TIP_PLACILO')
    Left = 212
    Top = 10
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 35977d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 35977d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end>
    object sqlPeriod_iztrTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlPeriod_iztrTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlPeriod_iztrZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlPeriod_popust: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select SINT_POPUSTI.POPUST_ID,POPUST.NAZIV,'
      '       SUM(SINT_POPUSTI.ZNESEK) as ZNESEK'
      'from SINT_POPUSTI,POPUST'
      'where SINT_POPUSTI.POPUST_ID=POPUST.POPUST_ID(+) and'
      '      SINT_POPUSTI.DATUM>=:DatumOd and'
      '      SINT_POPUSTI.DATUM<=:DatumDo and'
      '      SINT_POPUSTI.OBRAT_ID=:Obrat'
      'group by SINT_POPUSTI.POPUST_ID,POPUST.NAZIV'
      '')
    Left = 318
    Top = 11
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 35982d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 35982d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end>
    object sqlPeriod_popustPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object sqlPeriod_popustNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPeriod_popustZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 608
    Top = 32
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 528
    Top = 32
  end
end
