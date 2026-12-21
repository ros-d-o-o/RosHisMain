object QR_ObracunGast: TQR_ObracunGast
  Left = 129
  Top = 232
  Width = 819
  Height = 388
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 24
  VertScrollBar.Range = 2000
  Caption = 'QR_ObracunGast'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 14
  object QuickReport: TQuickRep
    Left = 0
    Top = -24
    Width = 794
    Height = 1123
    ShowingPreview = False
    DataSet = sqlObracGast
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
      Height = 127
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        336.020833333333300000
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
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 249
        Top = 28
        Width = 219
        Height = 17
        Size.Values = (
          44.979166666666670000
          658.812500000000000000
          74.083333333333330000
          579.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OBRA'#268'UN GOSTINSKIH STORITEV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = NaslovPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 120
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          317.500000000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 0
        Top = 104
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          275.166666666666700000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Storitev'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 176
        Top = 104
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          465.666666666666700000
          275.166666666666700000
          100.541666666666700000)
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
      object QRLabel4: TQRLabel
        Left = 612
        Top = 104
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          1619.250000000000000000
          275.166666666666700000
          68.791666666666670000)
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
      object QRLabel9: TQRLabel
        Left = 8
        Top = 64
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          169.333333333333300000
          97.895833333333330000)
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
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          171.979166666666700000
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
        Left = 316
        Top = 104
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          836.083333333333300000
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
        Left = 684
        Top = 104
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          1809.750000000000000000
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
      object QRLabel6: TQRLabel
        Left = 246
        Top = 104
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          650.875000000000000000
          275.166666666666700000
          68.791666666666670000)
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
      object QRLabel13: TQRLabel
        Left = 544
        Top = 104
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          1439.333333333333000000
          275.166666666666700000
          100.541666666666700000)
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
      object QRLabel7: TQRLabel
        Left = 260
        Top = 46
        Width = 24
        Height = 17
        Size.Values = (
          44.979166666666670000
          687.916666666666700000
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
        Left = 284
        Top = 46
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          751.416666666666700000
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
      object QRLabel10: TQRLabel
        Left = 372
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          984.250000000000000000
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
        Left = 396
        Top = 46
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          1047.750000000000000000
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
      object QRLabel14: TQRLabel
        Left = 360
        Top = 104
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          275.166666666666700000
          100.541666666666700000)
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
      object QRLabel15: TQRLabel
        Left = 430
        Top = 104
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          1137.708333333333000000
          275.166666666666700000
          68.791666666666670000)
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
      object QRLabel16: TQRLabel
        Left = 500
        Top = 104
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          1322.916666666667000000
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
      object QRLabel17: TQRLabel
        Left = 204
        Top = 84
        Width = 136
        Height = 17
        Size.Values = (
          44.979166666666670000
          539.750000000000000000
          222.250000000000000000
          359.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pla'#269'ano za prej'#353'nje obdobje'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel18: TQRLabel
        Left = 384
        Top = 84
        Width = 163
        Height = 17
        Size.Values = (
          44.979166666666670000
          1016.000000000000000000
          222.250000000000000000
          431.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obra'#269'unano in pla'#269'ano v obdobju'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel19: TQRLabel
        Left = 558
        Top = 84
        Width = 175
        Height = 17
        Size.Values = (
          44.979166666666670000
          1476.375000000000000000
          222.250000000000000000
          463.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obra'#269'unano in nepla'#269'ano v obdobje'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 38
      Top = 189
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
      BandType = rbDetail
      object Racun: TQRDBText
        Left = 0
        Top = 3
        Width = 175
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          7.937500000000000000
          463.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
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
        Left = 638
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1688.041666666667000000
          7.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'VR_KOR'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 547
        Top = 3
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1447.270833333333000000
          7.937500000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'KOL_KOR'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 578
        Top = 3
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1529.291666666667000000
          7.937500000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'Cena_kor'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 179
        Top = 3
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          473.604166666666700000
          7.937500000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'KOL_PLAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 210
        Top = 3
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          555.625000000000000000
          7.937500000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'Cena_plac'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 270
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          714.375000000000000000
          7.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'VR_PLAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 363
        Top = 3
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          960.437500000000000000
          7.937500000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'KOL_KORPLAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 394
        Top = 3
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          7.937500000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'Cena_korplac'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 454
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1201.208333333333000000
          7.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'VR_KORPLAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 355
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
        FontSize = 8
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 253
      Width = 718
      Height = 102
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        269.875000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel8: TQRLabel
        Left = 0
        Top = 6
        Width = 43
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          15.875000000000000000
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
      object QRShape2: TQRShape
        Left = 0
        Top = 2
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          5.291666666666667000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr7: TQRExpr
        Left = 179
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          473.604166666666700000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_PLAC)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 270
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          714.375000000000000000
          15.875000000000000000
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
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlObracGast.VR_PLAC)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 363
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          960.437500000000000000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_KORPLAC)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 454
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1201.208333333333000000
          15.875000000000000000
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
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlObracGast.VR_KORPLAC)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr11: TQRExpr
        Left = 547
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1447.270833333333000000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_KOR)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr12: TQRExpr
        Left = 638
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1688.041666666667000000
          15.875000000000000000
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
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlObracGast.VR_KOR)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 2
        Top = 58
        Width = 147
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          153.458333333333300000
          388.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Vrednost pla'#269'anih storitev'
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
      object QRLabel21: TQRLabel
        Left = 2
        Top = 78
        Width = 161
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          206.375000000000000000
          425.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Vrednost nepla'#269'anih storitev'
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
      object QRLabel33: TQRLabel
        Left = 144
        Top = 58
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          381.000000000000000000
          153.458333333333300000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel33Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel22: TQRLabel
        Left = 144
        Top = 78
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          381.000000000000000000
          206.375000000000000000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel22Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 2
        Top = 40
        Width = 170
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          105.833333333333300000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Vrednost obra'#269'unanih storitev'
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
      object QRLabel24: TQRLabel
        Left = 144
        Top = 40
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          381.000000000000000000
          105.833333333333300000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel24Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 165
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
      Expression = 'sqlObracGast.OSEBA_ID'
      FooterBand = SkupStrM
      Master = QuickReport
      ReprintOnNewPage = False
      object QRDBText10: TQRDBText
        Left = 0
        Top = 3
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          7.937500000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracGast
        DataField = 'OSEBA_ID'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 60
        Top = 3
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          158.750000000000000000
          7.937500000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'QRLabel11'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel11Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupStrM: TQRBand
      Left = 38
      Top = 213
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
      object QRExpr2: TQRExpr
        Left = 179
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          473.604166666666700000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_PLAC)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 270
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          714.375000000000000000
          15.875000000000000000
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
        Expression = 'SUM(sqlObracGast.VR_PLAC)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 363
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          960.437500000000000000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_KORPLAC)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 454
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1201.208333333333000000
          15.875000000000000000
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
        Expression = 'SUM(sqlObracGast.VR_KORPLAC)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 547
        Top = 6
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          1447.270833333333000000
          15.875000000000000000
          82.020833333333330000)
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
        Expression = 'SUM(sqlObracGast.KOL_KOR)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 638
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1688.041666666667000000
          15.875000000000000000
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
        Expression = 'SUM(sqlObracGast.VR_KOR)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 0
        Top = 6
        Width = 21
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          15.875000000000000000
          55.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '*****'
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
  end
  object sqlObracGast: TFDQuery
    OnCalcFields = sqlObracGastCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, VRED.' +
        'NAZIV,'
      
        '       sum(decode(VRED.STATUS, 0, VRED.KOLICINA, 0)) as KOL_PLAC' +
        ','
      '       sum(decode(VRED.STATUS, 0, VRED.VREDNOST, 0)) as VR_PLAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.KOLICINA, 0)) as KOL_KORP' +
        'LAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.VREDNOST, 0)) as VR_KORPL' +
        'AC,'
      '       sum(decode(VRED.STATUS, 2, VRED.KOLICINA, 0)) as KOL_KOR,'
      '       sum(decode(VRED.STATUS, 2, VRED.VREDNOST, 0)) as VR_KOR,'
      '       VRED.VALUTA_ID'
      'from ('
      
        'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,STORIT' +
        'EV.NAZIV,'
      
        '       decode(sign(PREMESTITEV.DAT_ZAC - to_date(:DatumOd)),-1, ' +
        '0,'
      '              decode(nvl(PREMESTITEV.PRIJAVA_ID,0),0, 1,'
      
        '                     decode(nvl(PREMESTITEV.RACUN_ID_PLACILO,0),' +
        '0, 2,'
      
        '                            decode(sign(PREMESTITEV.DAT_PLACILO-' +
        'to_date(:DanOd)),-1, 2,'
      
        '                                   decode(sign(to_date(:DanDo)-P' +
        'REMESTITEV.DAT_PLACILO),-1, 2, 1) ) ) ) ) as STATUS,'
      '       PREMESTITEV.KOLICINA,'
      
        '       (PREMESTITEV.KOLICINA*decode(PREMESTITEV.CENA_SIT,0,PREME' +
        'STITEV.CENA_VLT,PREMESTITEV.CENA_SIT)) as VREDNOST,'
      
        '       decode(PREMESTITEV.CENA_SIT,0,PREMESTITEV.VALUTA_ID,:VVal' +
        'uta) as VALUTA_ID,'
      
        '       decode(PREMESTITEV.VRSTA_STORITVE, 8, PREMESTITEV.OSEBA_I' +
        'D, PREMESTITEV.OBRAT_ID) as OSEBA_ID,'
      
        '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON, PREMESTITEV.OBLI' +
        'KA_STORITVE'
      'from PREMESTITEV,STORITEV,STORITEV_KRITERIJ'
      'where PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and STORITEV_KRITERIJ.SKUPINA_ID=1'
      '  and STORITEV_KRITERIJ.KRITERIJ_ID=STORITEV.KRITERIJ_ID_1'
      '  and STORITEV_KRITERIJ.PROMET_DA_NE='#39'N'#39
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      
        '  and ( (PREMESTITEV.DAT_ZAC >= :DatumOd AND PREMESTITEV.DAT_ZAC' +
        ' <= :DatumDo)'
      '        OR'
      
        '        (PREMESTITEV.DAT_PLACILO >= :DanOd AND PREMESTITEV.DAT_P' +
        'LACILO <= :DanDo)'
      '       )'
      ') VRED'
      
        'group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,VRED' +
        '.NAZIV,VRED.VALUTA_ID'
      'order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID'
      '')
    Left = 410
    Top = 12
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DanOd'
        DataType = ftSmallint
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DatumDo'
        DataType = ftString
        Value = '0'
      end
      item
        Name = 'DanOd'
        DataType = ftSmallint
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end>
    object sqlObracGastOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlObracGastVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlObracGastSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlObracGastKOL_PLAC: TFloatField
      FieldName = 'KOL_PLAC'
    end
    object sqlObracGastVR_PLAC: TFloatField
      FieldName = 'VR_PLAC'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlObracGastKOL_KORPLAC: TFloatField
      FieldName = 'KOL_KORPLAC'
    end
    object sqlObracGastVR_KORPLAC: TFloatField
      FieldName = 'VR_KORPLAC'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlObracGastKOL_KOR: TFloatField
      FieldName = 'KOL_KOR'
    end
    object sqlObracGastVR_KOR: TFloatField
      FieldName = 'VR_KOR'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlObracGastVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlObracGastNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlObracGastCena_plac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_plac'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlObracGastCena_korplac: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_korplac'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlObracGastCena_kor: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_kor'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sql_bruto: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, VRED.' +
        'NAZIV,'
      
        '       sum(decode(VRED.STATUS, 0, VRED.KOLICINA, 0)) as KOL_PLAC' +
        ','
      '       sum(decode(VRED.STATUS, 0, VRED.VREDNOST, 0)) as VR_PLAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.KOLICINA, 0)) as KOL_KORP' +
        'LAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.VREDNOST, 0)) as VR_KORPL' +
        'AC,'
      '       sum(decode(VRED.STATUS, 2, VRED.KOLICINA, 0)) as KOL_KOR,'
      '       sum(decode(VRED.STATUS, 2, VRED.VREDNOST, 0)) as VR_KOR,'
      '       VRED.VALUTA_ID'
      'from ('
      
        'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,STORIT' +
        'EV.NAZIV,'
      
        '       decode(sign(PREMESTITEV.DAT_ZAC - to_date(:DatumOd,'#39'dd.mm' +
        '.yyyy hh24:mi:ss'#39')),-1, 0,'
      '              decode(nvl(PREMESTITEV.PRIJAVA_ID,0),0, 1,'
      
        '                     decode(nvl(PREMESTITEV.RACUN_ID_PLACILO,0),' +
        '0, 2,'
      
        '                            decode(sign(PREMESTITEV.DAT_PLACILO-' +
        'to_date(:DanOd,'#39'dd.mm.yyyy'#39')),-1, 2,'
      
        '                                   decode(sign(to_date(:DanDo,'#39'd' +
        'd.mm.yyyy'#39')-PREMESTITEV.DAT_PLACILO),-1, 2, 1) ) ) ) ) as STATUS' +
        ','
      '       PREMESTITEV.KOLICINA,'
      
        '       (PREMESTITEV.KOLICINA*decode(PREMESTITEV.CENA_SIT,0,PREME' +
        'STITEV.CENA_VLT,PREMESTITEV.CENA_SIT)) as VREDNOST,'
      
        '       decode(PREMESTITEV.CENA_SIT,0,PREMESTITEV.VALUTA_ID,:VVal' +
        'uta) as VALUTA_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, PREMESTITEV.OBRAT_' +
        'ID, PREMESTITEV.OSEBA_ID) as OSEBA_ID,'
      
        '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON, PREMESTITEV.OBLI' +
        'KA_STORITVE'
      'from PREMESTITEV,STORITEV,STORITEV_KRITERIJ'
      'where NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39')='#39'N'#39
      '  and NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      
        '  and ( (PREMESTITEV.DAT_ZAC >= to_date(:DatumOd,'#39'dd.mm.yyyy hh2' +
        '4:mi:ss'#39') AND PREMESTITEV.DAT_ZAC <= to_date(:DatumDo,'#39'dd.mm.yyy' +
        'y hh24:mi:ss'#39'))'
      '        OR'
      
        '        (PREMESTITEV.DAT_PLACILO >= to_date(:DanOd,'#39'dd.mm.yyyy'#39')' +
        ' AND PREMESTITEV.DAT_PLACILO <= to_date(:DanDo,'#39'dd.mm.yyyy'#39'))'
      '       )'
      ') VRED'
      
        'group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,VRED' +
        '.NAZIV,VRED.VALUTA_ID'
      'order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID'
      '')
    Left = 492
    Top = 12
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DatumDo'
        DataType = ftString
        Value = '0'
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end>
  end
  object sql_neto: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, VRED.' +
        'NAZIV,'
      
        '       sum(decode(VRED.STATUS, 0, VRED.KOLICINA, 0)) as KOL_PLAC' +
        ','
      '       sum(decode(VRED.STATUS, 0, VRED.VREDNOST, 0)) as VR_PLAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.KOLICINA, 0)) as KOL_KORP' +
        'LAC,'
      
        '       sum(decode(VRED.STATUS, 1, VRED.VREDNOST, 0)) as VR_KORPL' +
        'AC,'
      '       sum(decode(VRED.STATUS, 2, VRED.KOLICINA, 0)) as KOL_KOR,'
      '       sum(decode(VRED.STATUS, 2, VRED.VREDNOST, 0)) as VR_KOR,'
      '       VRED.VALUTA_ID'
      'from ('
      
        'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,STORIT' +
        'EV.NAZIV,'
      
        '       decode(sign(PREMESTITEV.DAT_ZAC - to_date(:DatumOd,'#39'dd.mm' +
        '.yyyy hh24:mi:ss'#39')),-1, 0,'
      '              decode(nvl(PREMESTITEV.PRIJAVA_ID,0),0, 1,'
      
        '                     decode(nvl(PREMESTITEV.RACUN_ID_PLACILO,0),' +
        '0, 2,'
      
        '                            decode(sign(PREMESTITEV.DAT_PLACILO-' +
        'to_date(:DanOd,'#39'dd.mm.yyyy'#39')),-1, 2,'
      
        '                                   decode(sign(to_date(:DanDo,'#39'd' +
        'd.mm.yyyy'#39')-PREMESTITEV.DAT_PLACILO),-1, 2, 1) ) ) ) ) as STATUS' +
        ','
      '       PREMESTITEV.KOLICINA,'
      
        '       (PREMESTITEV.KOLICINA*decode(PREMESTITEV.CENA_SIT,0,PREME' +
        'STITEV.CENA_VLT,PREMESTITEV.CENA_SIT)) * 100 / (100+TARIFA.DAVEK' +
        '_PROC) as VREDNOST,'
      
        '       decode(PREMESTITEV.CENA_SIT,0,PREMESTITEV.VALUTA_ID,:VVal' +
        'uta) as VALUTA_ID,'
      
        '       decode(nvl(PREMESTITEV.OSEBA_ID,0), 0, PREMESTITEV.OBRAT_' +
        'ID, PREMESTITEV.OSEBA_ID) as OSEBA_ID,'
      
        '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON, PREMESTITEV.OBLI' +
        'KA_STORITVE'
      'from PREMESTITEV,STORITEV,STORITEV_KRITERIJ,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39')='#39'N'#39
      '  and NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) '
      '  and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      
        '  and ( (PREMESTITEV.DAT_ZAC >= to_date(:DatumOd,'#39'dd.mm.yyyy hh2' +
        '4:mi:ss'#39') AND PREMESTITEV.DAT_ZAC <= to_date(:DatumDo,'#39'dd.mm.yyy' +
        'y hh24:mi:ss'#39'))'
      '        OR'
      
        '        (PREMESTITEV.DAT_PLACILO >= to_date(:DanOd,'#39'dd.mm.yyyy'#39')' +
        ' AND PREMESTITEV.DAT_PLACILO <= to_date(:DanDo,'#39'dd.mm.yyyy'#39'))'
      '       )'
      ') VRED'
      
        'group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,VRED' +
        '.NAZIV,VRED.VALUTA_ID'
      'order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID'
      '')
    Left = 562
    Top = 14
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DatumDo'
        DataType = ftString
        Value = '0'
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end>
  end
  object sql_B_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, VRED.' +
        'NAZIV,'
      
        '       sum(CASE VRED.STATUS WHEN  0  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_PLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  0  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_PLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  1  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_KORPLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  1  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_KORPLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  2  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_KOR,'
      
        '       sum(CASE VRED.STATUS WHEN  2  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_KOR,'
      '       VRED.VALUTA_ID'
      'from ('
      
        'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,STORIT' +
        'EV.NAZIV,'
      
        '       CASE sign(CONVERT(FLOAT, PREMESTITEV.DAT_ZAC -  CONVERT(D' +
        'ATETIME, :DatumOd ,104) ) ) WHEN -1  THEN  0  ELSE'
      
        '              CASE ISNULL(PREMESTITEV.PRIJAVA_ID,0) WHEN 0  THEN' +
        '  1  ELSE'
      
        '                     CASE ISNULL(PREMESTITEV.RACUN_ID_PLACILO,0)' +
        ' WHEN 0  THEN  2  ELSE'
      
        '                            CASE sign(CONVERT(FLOAT, PREMESTITEV' +
        '.DAT_PLACILO-CONVERT(DATETIME, :DanOd ,104) )) WHEN -1  THEN  2 ' +
        ' ELSE'
      
        '                                   CASE sign( CONVERT(FLOAT, CON' +
        'VERT(DATETIME, :DanDo ,104)   -PREMESTITEV.DAT_PLACILO)) WHEN -1' +
        '  THEN  2  ELSE  1 END   END   END   END   END  as STATUS,'
      '       PREMESTITEV.KOLICINA,'
      
        '       (PREMESTITEV.KOLICINA*CASE PREMESTITEV.CENA_SIT WHEN 0  T' +
        'HEN PREMESTITEV.CENA_VLT  ELSE PREMESTITEV.CENA_SIT END ) as VRE' +
        'DNOST,'
      
        '       CASE PREMESTITEV.CENA_SIT WHEN 0  THEN PREMESTITEV.VALUTA' +
        '_ID  ELSE :VValuta END  as VALUTA_ID,'
      
        '       CASE ISNULL(PREMESTITEV.OSEBA_ID,0) WHEN  0  THEN  PREMES' +
        'TITEV.OBRAT_ID  ELSE  PREMESTITEV.OSEBA_ID END  as OSEBA_ID,'
      
        '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON, PREMESTITEV.OBLI' +
        'KA_STORITVE'
      
        'from   STORITEV  LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.K' +
        'RITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,PREMESTITEV'
      'where ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39')='#39'N'#39
      '  and ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '   and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      
        '  and ( (PREMESTITEV.DAT_ZAC >=  CONVERT(DATETIME, :DatumOd , 10' +
        '4)  AND PREMESTITEV.DAT_ZAC <=  CONVERT(DATETIME, :DatumDo , 104' +
        ') )'
      '        OR'
      
        '        (PREMESTITEV.DAT_PLACILO >=  CONVERT(DATETIME, :DanOd , ' +
        '104)  AND PREMESTITEV.DAT_PLACILO <=  CONVERT(DATETIME, :DanDo ,' +
        ' 104) ) )'
      ') VRED'
      
        'group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,VRED' +
        '.NAZIV,VRED.VALUTA_ID'
      'order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID'
      '')
    Left = 628
    Top = 14
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DatumDo'
        DataType = ftString
        Value = '0'
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end>
  end
  object sql_N_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID, VRED.' +
        'NAZIV,'
      
        '       sum(CASE VRED.STATUS WHEN  0  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_PLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  0  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_PLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  1  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_KORPLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  1  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_KORPLAC,'
      
        '       sum(CASE VRED.STATUS WHEN  2  THEN  VRED.KOLICINA  ELSE  ' +
        '0 END ) as KOL_KOR,'
      
        '       sum(CASE VRED.STATUS WHEN  2  THEN  VRED.VREDNOST  ELSE  ' +
        '0 END ) as VR_KOR,'
      '       VRED.VALUTA_ID'
      'from ('
      
        'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,STORIT' +
        'EV.NAZIV,'
      
        '       CASE sign(CONVERT(FLOAT, PREMESTITEV.DAT_ZAC -  CONVERT(D' +
        'ATETIME, :DatumOd ,104) ) ) WHEN -1  THEN  0  ELSE'
      
        '              CASE ISNULL(PREMESTITEV.PRIJAVA_ID,0) WHEN 0  THEN' +
        '  1  ELSE'
      
        '                     CASE ISNULL(PREMESTITEV.RACUN_ID_PLACILO,0)' +
        ' WHEN 0  THEN  2  ELSE'
      
        '                            CASE sign(CONVERT(FLOAT, PREMESTITEV' +
        '.DAT_PLACILO-CONVERT(DATETIME, :DanOd ,104) )) WHEN -1  THEN  2 ' +
        ' ELSE'
      
        '                                   CASE sign( CONVERT(FLOAT, CON' +
        'VERT(DATETIME, :DanDo ,104)   -PREMESTITEV.DAT_PLACILO)) WHEN -1' +
        '  THEN  2  ELSE  1 END   END   END   END   END  as STATUS,'
      '       PREMESTITEV.KOLICINA,'
      
        '       (PREMESTITEV.KOLICINA*CASE PREMESTITEV.CENA_SIT WHEN 0 TH' +
        'EN PREMESTITEV.CENA_VLT ELSE PREMESTITEV.CENA_SIT END ) * 100 / ' +
        '(100+TARIFA.DAVEK_PROC) as VREDNOST,'
      
        '       CASE PREMESTITEV.CENA_SIT WHEN 0  THEN PREMESTITEV.VALUTA' +
        '_ID  ELSE :VValuta END  as VALUTA_ID,'
      
        '       CASE ISNULL(PREMESTITEV.OSEBA_ID,0) WHEN  0  THEN  PREMES' +
        'TITEV.OBRAT_ID  ELSE  PREMESTITEV.OSEBA_ID END  as OSEBA_ID,'
      
        '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON, PREMESTITEV.OBLI' +
        'KA_STORITVE'
      
        'from   STORITEV  LEFT OUTER JOIN STORITEV_KRITERIJ ON STORITEV.K' +
        'RITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,PREMESTITEV,TARIFA'
      'where STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39')='#39'N'#39
      '  and ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '   and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID'
      '  and PREMESTITEV.OBRAT_ID = :Obrat'
      '  and PREMESTITEV.PRIJAVLJEN<>'#39'S'#39
      
        '  and ( (PREMESTITEV.DAT_ZAC >=  CONVERT(DATETIME, :DatumOd , 10' +
        '4)  AND PREMESTITEV.DAT_ZAC <=  CONVERT(DATETIME, :DatumDo , 104' +
        ') )'
      '        OR'
      
        '        (PREMESTITEV.DAT_PLACILO >=  CONVERT(DATETIME, :DanOd , ' +
        '104)  AND PREMESTITEV.DAT_PLACILO <=  CONVERT(DATETIME, :DanDo ,' +
        ' 104) ) )'
      ') VRED'
      
        'group by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID,VRED' +
        '.NAZIV,VRED.VALUTA_ID'
      'order by VRED.OSEBA_ID,VRED.VRSTA_STORITVE,VRED.STORITEV_ID'
      '')
    Left = 708
    Top = 12
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatumOd'
        DataType = ftString
      end
      item
        Name = 'DatumDo'
        DataType = ftString
        Value = '0'
      end
      item
        Name = 'DanOd'
        DataType = ftString
      end
      item
        Name = 'DanDo'
        DataType = ftString
      end>
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 392
    Top = 184
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 400
    Top = 192
  end
end
