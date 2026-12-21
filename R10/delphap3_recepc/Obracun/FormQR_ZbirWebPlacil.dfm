object QRZbirWebPlacil: TQRZbirWebPlacil
  Left = 251
  Top = 132
  Caption = 'QRZbirWebPlacil'
  ClientHeight = 481
  ClientWidth = 812
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickReport: TQuickRep
    Left = 2
    Top = 0
    Width = 794
    Height = 1123
    ShowingPreview = False
    DataSet = sqlRacuni_placila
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
      Height = 131
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        346.604166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 650
        Top = 4
        Width = 68
        Height = 17
        Size.Values = (
          44.979166666666670000
          1719.791666666667000000
          10.583333333333330000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran '
        Transparent = False
        ExportAs = exptText
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 284
        Top = 20
        Width = 137
        Height = 17
        Size.Values = (
          44.979166666666670000
          751.416666666666700000
          52.916666666666670000
          362.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'ZBIRNIK WEB PLA'#268'IL'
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
        Left = 6
        Top = 74
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          195.791666666666700000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat :'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 46
        Top = 74
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          121.708333333333300000
          195.791666666666700000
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
        Left = 248
        Top = 46
        Width = 24
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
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
      object DatumUraOd: TQRLabel
        Left = 272
        Top = 46
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          719.666666666666700000
          121.708333333333300000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumUraOd'
        Color = clWhite
        OnPrint = DatumUraOdPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 373
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          986.895833333333300000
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
      object DatumUraDo: TQRLabel
        Left = 397
        Top = 46
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          1050.395833333333000000
          121.708333333333300000
          161.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumUraDo'
        Color = clWhite
        OnPrint = DatumUraDoPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 20
        Top = 104
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          52.916666666666670000
          275.166666666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Rezervacija'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 464
        Top = 104
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          1227.666666666667000000
          275.166666666666700000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odhod'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 528
        Top = 104
        Width = 64
        Height = 17
        Size.Values = (
          44.979166666666670000
          1397.000000000000000000
          275.166666666666700000
          169.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 674
        Top = 104
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1783.291666666667000000
          275.166666666666700000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Valuta'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 121
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          320.145833333333400000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Left = 634
        Top = 104
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          1677.458333333333000000
          275.166666666666700000
          97.895833333333330000)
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
      object QRLabel5: TQRLabel
        Left = 404
        Top = 104
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1068.916666666667000000
          275.166666666666700000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Prihod'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 78
        Top = 104
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          206.375000000000000000
          275.166666666666700000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ime gosta'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 251
        Top = 104
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          664.104166666666700000
          275.166666666666700000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat'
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
      Top = 319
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
        FontSize = 8
      end
    end
    object SkupajSpiska: TQRBand
      Left = 38
      Top = 251
      Width = 718
      Height = 44
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        116.416666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape5: TQRShape
        Left = 580
        Top = 4
        Width = 120
        Height = 5
        Size.Values = (
          13.229166666666670000
          1534.583333333333000000
          10.583333333333330000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 1
        Top = 11
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          2.645833333333333000
          29.104166666666670000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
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
        Top = 33
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          87.312500000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object SkupB_znes: TQRExpr
        Left = 590
        Top = 11
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1561.041666666667000000
          29.104166666666670000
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
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_placila.DEVIZNI_ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 295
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
      BandType = rbSummary
      object QRLabel16: TQRLabel
        Left = 1
        Top = 4
        Width = 43
        Height = 16
        Size.Values = (
          42.333333333333330000
          2.645833333333333000
          10.583333333333330000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SKUPAJ'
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
        Left = 590
        Top = 4
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1561.041666666667000000
          10.583333333333330000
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
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_placila.DEVIZNI_ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 169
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
      Expression = 'sqlRacuni_placila.TIP_KARTICE'
      FooterBand = SkupajSpiska
      Master = QuickReport
      ReprintOnNewPage = False
      object Kartica: TQRDBText
        Left = 1
        Top = 3
        Width = 85
        Height = 17
        Size.Values = (
          44.979166666666670000
          2.645833333333333000
          7.937500000000000000
          224.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'TIP_KARTICE'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object DetailPlacil: TQRBand
      Left = 38
      Top = 193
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
      BandType = rbDetail
      object StevilkaPlac: TQRDBText
        Left = 20
        Top = 2
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          52.916666666666670000
          5.291666666666667000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'REZERVACIJA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 78
        Top = 2
        Width = 170
        Height = 17
        Size.Values = (
          44.979166666666670000
          206.375000000000000000
          5.291666666666667000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'NAZIV_OSEBA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 251
        Top = 2
        Width = 150
        Height = 17
        Size.Values = (
          44.979166666666670000
          664.104166666666700000
          5.291666666666667000
          396.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 404
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1068.916666666667000000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DATUM_ZAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 464
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1227.666666666667000000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DATUM_KON'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object N_Znesek: TQRDBText
        Left = 590
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1561.041666666667000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DEVIZNI_ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 528
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1397.000000000000000000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DATUM'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 674
        Top = 2
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1783.291666666667000000
          5.291666666666667000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 213
      Width = 718
      Height = 38
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        100.541666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = DetailPlacil
      PrintOrder = cboAfterParent
      object QRDBText5: TQRDBText
        Left = 33
        Top = -1
        Width = 51
        Height = 17
        Size.Values = (
          44.979166666666670000
          87.312500000000000000
          -2.645833333333333000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'TRACK_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 33
        Top = 15
        Width = 44
        Height = 17
        Size.Values = (
          44.979166666666670000
          87.312500000000000000
          39.687500000000000000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'TRAN_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
  end
  object sqlRacuni_placila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, REZERV_DOLOCIL' +
        'A.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      '       MEGAPOS.DATUM,'
      
        '       coalesce(WEB_PLACILO.EON_NAZIV,MEGAPOS.CARD_TYPE,'#39'neznano' +
        #39') as TIP_KARTICE,'
      '       RACUNI_PLACILA.DEVIZNI_ZNESEK, VALUTA.OZNAKA,'
      '       SUBSTR(MEGAPOS.ORDER_ID,1,50) AS TRACK_ID,'
      '       SUBSTR(MEGAPOS.RESPONSE_MESSAGE,1,50) AS TRAN_ID'
      
        'from REZERVACIJA,REZERV_DOLOCILA,RACUNI_PLACILA,MEGAPOS,WEB_PLAC' +
        'ILO,VALUTA,STR_MESTO'
      
        'where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D'
      '  and REZERVACIJA.OSEBA_ID = 9998'
      '  and REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and REZERVACIJA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID'
      
        '  and REZERV_DOLOCILA.DOLOCILO_ID = (SELECT MIN(REZERV_DOLOCILA.' +
        'DOLOCILO_ID) FROM REZERV_DOLOCILA'
      
        '                                     WHERE nvl(REZERV_DOLOCILA.S' +
        'TATUS,'#39' '#39')<>:StatR AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID)'
      '  and REZERV_DOLOCILA.OBRAT_ID >= :OdObrat'
      '  and REZERV_DOLOCILA.OBRAT_ID <= :DoObrat'
      '  and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and REZERVACIJA.REZERVACIJA_ID = MEGAPOS.REZERVACIJA_ID'
      '  and RACUNI_PLACILA.RCP_PLACILO_ID is not null'
      '  and MEGAPOS.WEB_PLACILO_ID = WEB_PLACILO.WEB_PLACILO_ID(+)'
      
        '  and ((MEGAPOS.RESPONSE_CODE = '#39'0200'#39') OR (MEGAPOS.RESPONSE_COD' +
        'E = '#39'200'#39'))'
      '  and MEGAPOS.DATUM >= :OdDat'
      '  and MEGAPOS.DATUM <= :DoDat'
      
        'order by MEGAPOS.WEB_PLACILO_ID, MEGAPOS.DATUM, REZERVACIJA.REZE' +
        'RVACIJA_ID'
      ''
      ''
      ''
      '')
    Left = 550
    Top = 20
    ParamData = <
      item
        Name = 'StatR'
        DataType = ftString
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
    object sqlRacuni_placilaREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRacuni_placilaNAZIV_OSEBA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRacuni_placilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlRacuni_placilaNAZIV: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlRacuni_placilaDATUM_ZAC: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'DATUM_ZAC'
    end
    object sqlRacuni_placilaDATUM_KON: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'DATUM_KON'
    end
    object sqlRacuni_placilaDATUM: TDateTimeField
      DisplayLabel = 'Datum pla'#269'ila'
      FieldName = 'DATUM'
    end
    object sqlRacuni_placilaTIP_KARTICE: TStringField
      DisplayLabel = 'Tip kartice'
      FieldName = 'TIP_KARTICE'
      Size = 50
    end
    object sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'DEVIZNI_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_placilaOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlRacuni_placilaTRACK_ID: TStringField
      FieldName = 'TRACK_ID'
      Size = 50
    end
    object sqlRacuni_placilaTRAN_ID: TStringField
      FieldName = 'TRAN_ID'
      Size = 50
    end
  end
  object sqlUnior: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, REZERV_DOLOCIL' +
        'A.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      
        '       MEGAPOS.DATUM, WEB_PLACILO.EON_NAZIV as TIP_KARTICE, RACU' +
        'NI_PLACILA.DEVIZNI_ZNESEK, VALUTA.OZNAKA,'
      
        '       SUBSTR(COALESCE(REGEXP_SUBSTR(REGEXP_SUBSTR(MEGAPOS.ORDER' +
        '_ID,'#39'TrackId=\d+_\d+'#39',1,1,'#39'i'#39'),'#39'\d+_\d+'#39'),'#39'Manjka!'#39'),1,50) AS TR' +
        'ACK_ID,'
      
        '       SUBSTR(COALESCE(REGEXP_SUBSTR(REGEXP_SUBSTR(MEGAPOS.RESPO' +
        'NSE_MESSAGE,'#39'tranid=\d+'#39',1,1,'#39'i'#39'),'#39'\d+'#39'),'#39'Manjka!'#39'),1,50) AS TRA' +
        'N_ID'
      
        'from REZERVACIJA,REZERV_DOLOCILA,RACUNI_PLACILA,MEGAPOS,WEB_PLAC' +
        'ILO,VALUTA,STR_MESTO'
      
        'where REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D'
      '  and REZERVACIJA.OSEBA_ID = 9998'
      '  and REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and REZERVACIJA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID'
      
        '  and REZERV_DOLOCILA.DOLOCILO_ID = (SELECT MIN(REZERV_DOLOCILA.' +
        'DOLOCILO_ID) FROM REZERV_DOLOCILA'
      
        '                                     WHERE nvl(REZERV_DOLOCILA.S' +
        'TATUS,'#39' '#39')<>:StatR AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID)'
      '  and REZERV_DOLOCILA.OBRAT_ID >= :OdObrat'
      '  and REZERV_DOLOCILA.OBRAT_ID <= :DoObrat'
      '  and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and REZERVACIJA.REZERVACIJA_ID = MEGAPOS.REZERVACIJA_ID'
      '  and RACUNI_PLACILA.RCP_PLACILO_ID is not null'
      '  and MEGAPOS.WEB_PLACILO_ID = WEB_PLACILO.WEB_PLACILO_ID'
      
        '  and ((MEGAPOS.RESPONSE_CODE = '#39'0200'#39') OR (MEGAPOS.RESPONSE_COD' +
        'E = '#39'200'#39'))'
      '  and MEGAPOS.DATUM >= :OdDat'
      '  and MEGAPOS.DATUM <= :DoDat'
      'union all'
      
        'select RACUNI.RACUN_ID REZERVACIJA_ID, RACUNI.NAZIV_GOST NAZIV_O' +
        'SEBA,'
      
        '       RACUNI.OBRAT_ID, STR_MESTO.NAZIV, RACUNI.DATUM_OD DATUM_Z' +
        'AC, RACUNI.DATUM_DO DATUM_KON,'
      
        '       MEGAPOS.DATUM, WEB_PLACILO.EON_NAZIV as TIP_KARTICE, RACU' +
        'NI_PLACILA.DEVIZNI_ZNESEK, VALUTA.OZNAKA,'
      
        '       SUBSTR(COALESCE(REGEXP_SUBSTR(REGEXP_SUBSTR(MEGAPOS.ORDER' +
        '_ID,'#39'TrackId=\d+_\d+'#39',1,1,'#39'i'#39'),'#39'\d+_\d+'#39'),'#39'Manjka!'#39'),1,50) AS TR' +
        'ACK_ID,'
      
        '       SUBSTR(COALESCE(REGEXP_SUBSTR(REGEXP_SUBSTR(MEGAPOS.RESPO' +
        'NSE_MESSAGE,'#39'tranid=\d+'#39',1,1,'#39'i'#39'),'#39'\d+'#39'),'#39'Manjka!'#39'),1,50) AS TRA' +
        'N_ID'
      'from RACUNI,RACUNI_PLACILA,MEGAPOS,WEB_PLACILO,VALUTA,STR_MESTO'
      'where RACUNI.OSEBA_ID = 9998'
      '  and RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID'
      '  and RACUNI.OBRAT_ID >= :OdObrat'
      '  and RACUNI.OBRAT_ID <= :DoObrat'
      '  and RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and RACUNI.RACUN_ID = MEGAPOS.RACUN_ID'
      '  and RACUNI_PLACILA.RCP_PLACILO_ID is not null'
      '  and MEGAPOS.WEB_PLACILO_ID = WEB_PLACILO.WEB_PLACILO_ID'
      
        '  and ((MEGAPOS.RESPONSE_CODE = '#39'0200'#39') OR (MEGAPOS.RESPONSE_COD' +
        'E = '#39'200'#39'))'
      '  and MEGAPOS.DATUM >= :OdDat'
      '  and MEGAPOS.DATUM <= :DoDat'
      'order by OBRAT_ID, TIP_KARTICE, DATUM, REZERVACIJA_ID')
    Left = 646
    Top = 16
    ParamData = <
      item
        Name = 'StatR'
        DataType = ftString
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 400
    Top = 248
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 408
    Top = 256
  end
end
