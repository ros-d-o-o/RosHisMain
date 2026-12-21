object QR_BlagDnev: TQR_BlagDnev
  Left = 278
  Top = 1
  Width = 841
  Height = 738
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 402
  VertScrollBar.Range = 2000
  Caption = 'Iztr'#382'ek recepcije'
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
    Left = 0
    Top = -402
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
      Height = 107
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        283.104166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 661
        Top = 4
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          1748.895833333333000000
          10.583333333333330000
          150.812500000000000000)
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 294
        Top = 20
        Width = 129
        Height = 17
        Size.Values = (
          44.979166666666670000
          777.875000000000000000
          52.916666666666670000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'BLAGAJNI'#352'KI DNEVNIK'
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
        Width = 29
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          190.500000000000000000
          76.729166666666670000)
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
        Left = 48
        Top = 73
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          193.145833333333300000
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
      object QRLabel3: TQRLabel
        Left = 260
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          687.916666666666700000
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
      object DatumUraOd: TQRLabel
        Left = 284
        Top = 46
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          751.416666666666700000
          121.708333333333300000
          142.875000000000000000)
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
        Left = 372
        Top = 46
        Width = 20
        Height = 17
        Size.Values = (
          44.979166666666670000
          984.250000000000000000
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
      object DatumUraDo: TQRLabel
        Left = 396
        Top = 46
        Width = 53
        Height = 17
        Size.Values = (
          44.979166666666670000
          1047.750000000000000000
          121.708333333333300000
          140.229166666666700000)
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
      object QRShape6: TQRShape
        Left = 0
        Top = 93
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          246.062500000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 1186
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupajPlacila: TQRBand
      Left = 38
      Top = 275
      Width = 718
      Height = 51
      AlignToBottom = False
      Enabled = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        134.937500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape2: TQRShape
        Left = 248
        Top = 4
        Width = 153
        Height = 4
        Size.Values = (
          10.583333333333300000
          656.166666666667000000
          10.583333333333300000
          404.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel6: TQRLabel
        Left = 15
        Top = 8
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          39.687500000000000000
          21.166666666666670000
          84.666666666666670000)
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
      object QRExpr1: TQRExpr
        Left = 275
        Top = 8
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          727.604166666667000000
          21.166666666666700000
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
        Master = SubDetail_Placila
        OnPrint = QRExpr1Print
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(IF(SqlIztrzek.TIP = 1, 0, SqlIztrzek.ZNESEK))'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GlavaPacila: TQRBand
      Left = 38
      Top = 145
      Width = 718
      Height = 26
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel2: TQRLabel
        Left = 24
        Top = 3
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          7.937500000000000000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tip pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 360
        Top = 3
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          7.937500000000000000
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
      object QRShape1: TQRShape
        Left = 0
        Top = 21
        Width = 441
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          55.562500000000000000
          1166.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object SubDetail_Placila: TQRSubDetail
      Left = 38
      Top = 193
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
      Master = QuickReport
      DataSet = dmObracun.SqlIztrzek
      FooterBand = SkupajPlacila
      HeaderBand = GlavaPacila
      PrintBefore = False
      PrintIfEmpty = False
      object NazivPlacila: TQRDBText
        Left = 24
        Top = 3
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          7.937500000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'TIP_PLACILO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Znesek_placila: TQRDBText
        Left = 275
        Top = 4
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          727.604166666666700000
          10.583333333333330000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 402
        Top = 4
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1063.625000000000000000
          10.583333333333330000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'OZNAKA'
        OnPrint = QRDBText20Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_dev_plac: TQRSubDetail
      Left = 38
      Top = 419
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
      Master = QuickReport
      DataSet = sqlDevizna_placila
      HeaderBand = Glava_dev_plac
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText3: TQRDBText
        Left = 339
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          896.937500000000000000
          7.937500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'ZNESEK_SIT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 179
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          473.604166666667000000
          7.937500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'ZNESEK_DEV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 88
        Top = 3
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          7.937500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'VALUTA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 136
        Top = 3
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          7.937500000000000000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 472
        Top = 3
        Width = 15
        Height = 17
        Size.Values = (
          44.979166666666670000
          1248.833333333333000000
          7.937500000000000000
          39.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SIT'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel17: TQRLabel
        Left = 326
        Top = 3
        Width = 13
        Height = 17
        Size.Values = (
          44.979166666666670000
          862.541666666666700000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '----'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Glava_dev_plac: TQRBand
      Left = 38
      Top = 326
      Width = 718
      Height = 69
      AlignToBottom = False
      BeforePrint = Glava_dev_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        182.562500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel15: TQRLabel
        Left = 295
        Top = 19
        Width = 127
        Height = 16
        Size.Values = (
          42.333333333333330000
          780.520833333333300000
          50.270833333333330000
          336.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IZTR'#381'EK DEVIZNIH PLA'#268'IL'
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
      object QRLabel20: TQRLabel
        Left = 24
        Top = 43
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          113.770833333333300000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tip pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel21: TQRLabel
        Left = 88
        Top = 43
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          113.770833333333300000
          68.791666666666670000)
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
      object QRLabel22: TQRLabel
        Left = 232
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          613.833333333333300000
          113.770833333333300000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Devizni znesek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 396
        Top = 43
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          1047.750000000000000000
          113.770833333333300000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tolarski znesek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 61
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          161.395833333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel24: TQRLabel
        Left = 136
        Top = 43
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          113.770833333333300000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Oznaka'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Group_dev_plac: TQRGroup
      Left = 38
      Top = 395
      Width = 718
      Height = 24
      AlignToBottom = False
      BeforePrint = Group_dev_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sqlDevizna_placila.TIP_PLACILO_ID'
      FooterBand = Skup_dev_plac_tip
      Master = SubDetail_dev_plac
      ReprintOnNewPage = False
      object QRDBText7: TQRDBText
        Left = 24
        Top = 3
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'TIP_PLACILO'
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
    end
    object Skup_dev_plac_tip: TQRBand
      Left = 38
      Top = 443
      Width = 718
      Height = 37
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        97.895833333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object SkupDevPlac_tip: TQRExpr
        Left = 339
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          896.937500000000000000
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
        Master = SubDetail_dev_plac
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlDevizna_placila.ZNESEK_SIT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel18: TQRLabel
        Left = 472
        Top = 3
        Width = 15
        Height = 16
        Size.Values = (
          42.333333333333330000
          1248.833333333333000000
          7.937500000000000000
          39.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SIT'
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
      object QRLabel25: TQRLabel
        Left = 24
        Top = 3
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          7.937500000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj -'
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
      object QRDBText2: TQRDBText
        Left = 64
        Top = 3
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'TIP_PLACILO'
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
      object QRShape7: TQRShape
        Left = 16
        Top = 22
        Width = 473
        Height = 2
        Size.Values = (
          5.291666666666670000
          42.333333333333300000
          58.208333333333300000
          1251.479166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object SubDetail_NeplacRac: TQRSubDetail
      Left = 38
      Top = 552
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
      DataSet = sqlNeplacRac
      FooterBand = SkupajNeplaRac
      HeaderBand = NaslovNeplacRac
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText12: TQRDBText
        Left = 24
        Top = 1
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          2.645833333333333000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'RACUN_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 113
        Top = 1
        Width = 130
        Height = 17
        Size.Values = (
          44.979166666666700000
          298.979166666667000000
          2.645833333333330000
          343.958333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'ImeGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 249
        Top = 1
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          658.812500000000000000
          2.645833333333333000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'SobaGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 636
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1682.750000000000000000
          5.291666666666670000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'DOLG'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 380
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1005.416666666670000000
          5.291666666666670000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'STARI'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 514
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1359.958333333333000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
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
    object NaslovNeplacRac: TQRBand
      Left = 38
      Top = 480
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel12: TQRLabel
        Left = 283
        Top = 19
        Width = 152
        Height = 16
        Size.Values = (
          42.333333333333330000
          748.770833333333300000
          50.270833333333330000
          402.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SPISEK NEPLA'#268'ANIH RA'#268'UNOV'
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
      object QRLabel28: TQRLabel
        Left = 24
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          113.770833333333300000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilka ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel29: TQRLabel
        Left = 113
        Top = 45
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          298.979166666666700000
          119.062500000000000000
          108.479166666666700000)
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
      object QRLabel30: TQRLabel
        Left = 249
        Top = 45
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          658.812500000000000000
          119.062500000000000000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Soba'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel31: TQRLabel
        Left = 666
        Top = 43
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1762.125000000000000000
          113.770833333333300000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Dolg ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape9: TQRShape
        Left = 0
        Top = 61
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          161.395833333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel34: TQRLabel
        Left = 420
        Top = 45
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1111.250000000000000000
          119.062500000000000000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stari dolg'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel35: TQRLabel
        Left = 560
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1481.666666666667000000
          113.770833333333300000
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
    end
    object SkupajNeplaRac: TQRBand
      Left = 38
      Top = 572
      Width = 718
      Height = 70
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        185.208333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel32: TQRLabel
        Left = 24
        Top = 12
        Width = 160
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          31.750000000000000000
          423.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupni znesek nepla'#269'anih ra'#269'unov'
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
      object QRShape10: TQRShape
        Left = 508
        Top = 4
        Width = 209
        Height = 5
        Size.Values = (
          13.229166666666700000
          1344.083333333330000000
          10.583333333333300000
          552.979166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr3: TQRExpr
        Left = 394
        Top = 11
        Width = 100
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          29.104166666666670000
          264.583333333333300000)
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
        Font.Style = []
        Color = clWhite
        Master = SubDetail_NeplacRac
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlNeplacRac.STARI)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape11: TQRShape
        Left = 0
        Top = 38
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          100.541666666667000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr4: TQRExpr
        Left = 496
        Top = 11
        Width = 100
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          29.104166666666670000
          264.583333333333300000)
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
        Font.Style = []
        Color = clWhite
        Master = SubDetail_NeplacRac
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlNeplacRac.DOLG)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 198
        Top = 12
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          523.875000000000000000
          31.750000000000000000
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
    end
    object Group_G_N: TQRGroup
      Left = 38
      Top = 714
      Width = 718
      Height = 22
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        58.208333333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'str(sqlPlacaneStor.GOT_NEGOT) +'#39'-'#39' +sqlPlacaneStor.KONTO_ID'
      FooterBand = NogaG_N
      Master = SubDetailPlacStor
      ReprintOnNewPage = False
      object OpisG_N: TQRLabel
        Left = 0
        Top = 4
        Width = 41
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          108.479166666666700000)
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
    object NogaG_N: TQRBand
      Left = 38
      Top = 754
      Width = 718
      Height = 32
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        84.666666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel7: TQRLabel
        Left = 0
        Top = 4
        Width = 33
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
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
      object QRShape3: TQRShape
        Left = 0
        Top = 22
        Width = 718
        Height = 4
        Enabled = False
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          58.208333333333330000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr2: TQRExpr
        Left = 338
        Top = 4
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          894.291666666666700000
          10.583333333333330000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 414
        Top = 4
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          10.583333333333330000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 490
        Top = 4
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          10.583333333333330000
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
        Master = SubDetailPlacStor
        OnPrint = QRExpr9Print
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.Promet)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 566
        Top = 4
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1497.541666666667000000
          10.583333333333330000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr11: TQRExpr
        Left = 642
        Top = 4
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1698.625000000000000000
          10.583333333333330000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.V_Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr14: TQRExpr
        Left = 439
        Top = 4
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1161.520833333333000000
          10.583333333333330000
          132.291666666666700000)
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.POPUST_INT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SkupajPlacStor: TQRBand
      Left = 38
      Top = 786
      Width = 718
      Height = 205
      AlignToBottom = False
      BeforePrint = SkupajPlacStorBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        542.395833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel5: TQRLabel
        Left = 0
        Top = 13
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          34.395833333333330000
          84.666666666666670000)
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
      object QRExpr7: TQRExpr
        Left = 338
        Top = 13
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          894.291666666666700000
          34.395833333333340000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 414
        Top = 13
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          34.395833333333340000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr15: TQRExpr
        Left = 490
        Top = 13
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          34.395833333333340000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.Promet)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr16: TQRExpr
        Left = 566
        Top = 13
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1497.541666666667000000
          34.395833333333340000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.Osnova)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr17: TQRExpr
        Left = 642
        Top = 13
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1698.625000000000000000
          34.395833333333340000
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.V_Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape5: TQRShape
        Left = 0
        Top = 59
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          156.104166666666700000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel36: TQRLabel
        Left = 2
        Top = 73
        Width = 105
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          193.145833333333300000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj finan'#269'ni iztr'#382'ek'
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
      object SkupPlacila: TQRLabel
        Left = 112
        Top = 73
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          193.145833333333300000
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
      object QRLabel40: TQRLabel
        Left = 2
        Top = 94
        Width = 110
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          248.708333333333300000
          291.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj prodane storitve'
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
      object SkupStoritve: TQRLabel
        Left = 112
        Top = 94
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          248.708333333333300000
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
      object QRLabel41: TQRLabel
        Left = 2
        Top = 113
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          298.979166666666700000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Razlika'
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
      object Razlika: TQRLabel
        Left = 112
        Top = 113
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          298.979166666666700000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Razlika'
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
      object QRLabel44: TQRLabel
        Left = 2
        Top = 138
        Width = 90
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          365.125000000000000000
          238.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Kumulativa meseca'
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
      object Kumulativa: TQRLabel
        Left = 112
        Top = 138
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          365.125000000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Kumulativa'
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
        Left = 2
        Top = 163
        Width = 160
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          431.270833333333300000
          423.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pregled zajema ra'#269'une od '#353'tevilke '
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
        Left = 164
        Top = 163
        Width = 25
        Height = 16
        Size.Values = (
          42.333333333333330000
          433.916666666666700000
          431.270833333333300000
          66.145833333333330000)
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
      object QRLabel43: TQRLabel
        Left = 204
        Top = 163
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          539.750000000000000000
          431.270833333333300000
          140.229166666666700000)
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
        Left = 260
        Top = 163
        Width = 26
        Height = 16
        Size.Values = (
          42.333333333333330000
          687.916666666666700000
          431.270833333333300000
          68.791666666666670000)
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
      object QRLabel46: TQRLabel
        Left = 2
        Top = 181
        Width = 152
        Height = 16
        Size.Values = (
          42.333333333333330000
          5.291666666666667000
          478.895833333333300000
          402.166666666666700000)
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
        Left = 164
        Top = 181
        Width = 25
        Height = 16
        Size.Values = (
          42.333333333333330000
          433.916666666666700000
          478.895833333333300000
          66.145833333333330000)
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
      object QRLabel47: TQRLabel
        Left = 204
        Top = 181
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          539.750000000000000000
          478.895833333333300000
          140.229166666666700000)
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
        Left = 260
        Top = 181
        Width = 26
        Height = 16
        Size.Values = (
          42.333333333333330000
          687.916666666666700000
          478.895833333333300000
          68.791666666666670000)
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
      object QRLabel59: TQRLabel
        Left = 264
        Top = 94
        Width = 40
        Height = 16
        Size.Values = (
          42.333333333333330000
          698.500000000000000000
          248.708333333333300000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Reklama'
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
      object Voucher: TQRLabel
        Left = 374
        Top = 94
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          989.541666666666700000
          248.708333333333300000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SkupReklama'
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
      object QRLabel61: TQRLabel
        Left = 264
        Top = 113
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          698.500000000000000000
          298.979166666666700000
          84.666666666666670000)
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
      object Skupaj: TQRLabel
        Left = 374
        Top = 113
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          989.541666666666700000
          298.979166666666700000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SkupRealizacija'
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
      object QRExpr13: TQRExpr
        Left = 439
        Top = 13
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1161.520833333333000000
          34.395833333333330000
          132.291666666666700000)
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
        Master = SubDetailPlacStor
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlPlacaneStor.POPUST_INT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetailPlacStor: TQRSubDetail
      Left = 38
      Top = 736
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
      DataSet = sqlPlacaneStor
      FooterBand = SkupajPlacStor
      HeaderBand = GroupHeaderBand1
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText19: TQRDBText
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
        DataSet = sqlPlacaneStor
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
        DataSet = sqlPlacaneStor
        DataField = 'DAVEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Kolicina: TQRDBText
        Left = 224
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          592.666666666666700000
          2.645833333333333000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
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
          44.979166666666670000
          730.250000000000000000
          2.645833333333333000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
        DataField = 'CENA'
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
          44.979166666666670000
          894.291666666666700000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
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
        Left = 414
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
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
          44.979166666666670000
          1296.458333333333000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
        DataField = 'Promet'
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
          44.979166666666670000
          1497.541666666667000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
        DataField = 'Osnova'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 642
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1698.625000000000000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
        DataField = 'V_Davek'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText27: TQRDBText
        Left = 439
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1161.520833333333000000
          2.645833333333333000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacaneStor
        DataField = 'POPUST_INT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GroupHeaderBand1: TQRBand
      Left = 38
      Top = 642
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel62: TQRLabel
        Left = 456
        Top = 43
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          113.770833333333300000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Int. pop.'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 0
        Top = 43
        Width = 59
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          113.770833333333300000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv storitve'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 196
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          518.583333333333300000
          113.770833333333300000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Procent'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel27: TQRLabel
        Left = 240
        Top = 43
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          635.000000000000000000
          113.770833333333300000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Koli'#269'ina'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 312
        Top = 43
        Width = 23
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          113.770833333333300000
          60.854166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cena'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 380
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1005.416666666667000000
          113.770833333333300000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Storitve'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel19: TQRLabel
        Left = 456
        Top = 43
        Width = 29
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          113.770833333333300000
          76.729166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Popust'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel26: TQRLabel
        Left = 532
        Top = 43
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          1407.583333333333000000
          113.770833333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Promet'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel37: TQRLabel
        Left = 604
        Top = 43
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          1598.083333333333000000
          113.770833333333300000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Osnova'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 688
        Top = 43
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1820.333333333333000000
          113.770833333333300000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Davek'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 64
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          169.333333333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel39: TQRLabel
        Left = 258
        Top = 19
        Width = 202
        Height = 16
        Size.Values = (
          42.333333333333330000
          682.625000000000000000
          50.270833333333330000
          534.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SINTETI'#268'NI PREGLED PLA'#268'ANIH STORITEV'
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
    object QRGroup1: TQRGroup
      Left = 38
      Top = 171
      Width = 718
      Height = 2
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        5.291666666666667000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'SqlIztrzek.TIP'
      FooterBand = SkupajTIP
      Master = SubDetail_Placila
      ReprintOnNewPage = False
    end
    object SkupajZavezanec: TQRBand
      Left = 38
      Top = 217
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
      object QRLabel45: TQRLabel
        Left = 24
        Top = 4
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          10.583333333333330000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
        Left = 275
        Top = 4
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          727.604166666666700000
          10.583333333333330000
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
        Master = SubDetail_Placila
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SqlIztrzek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetailPrejemki: TQRSubDetail
      Left = 38
      Top = 1087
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
      DataSet = sqlRacuni_placila
      FooterBand = GroupFooterBand1
      HeaderBand = GroupHeaderBand2
      PrintBefore = False
      PrintIfEmpty = False
      object StevilkaPlac: TQRDBText
        Left = 20
        Top = 0
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          52.916666666666670000
          0.000000000000000000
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
      object QRDBText21: TQRDBText
        Left = 78
        Top = 0
        Width = 170
        Height = 17
        Size.Values = (
          44.979166666666670000
          206.375000000000000000
          0.000000000000000000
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
      object QRDBText22: TQRDBText
        Left = 255
        Top = 0
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          674.687500000000000000
          0.000000000000000000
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
      object QRDBText23: TQRDBText
        Left = 315
        Top = 0
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          833.437500000000000000
          0.000000000000000000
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
      object QRDBText24: TQRDBText
        Left = 379
        Top = 0
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1002.770833333333000000
          0.000000000000000000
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
      object N_Znesek: TQRDBText
        Left = 441
        Top = 0
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1166.812500000000000000
          0.000000000000000000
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
      object QRDBText25: TQRDBText
        Left = 525
        Top = 0
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1389.062500000000000000
          0.000000000000000000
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
      object QRDBText26: TQRDBText
        Left = 570
        Top = 0
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1508.125000000000000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DatumPlacila'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GroupFooterBand1: TQRBand
      Left = 38
      Top = 1142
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
      object QRLabel56: TQRLabel
        Left = 1
        Top = 4
        Width = 39
        Height = 16
        Size.Values = (
          42.333333333333330000
          2.645833333333333000
          10.583333333333330000
          103.187500000000000000)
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
      object QRExpr12: TQRExpr
        Left = 441
        Top = 4
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1166.812500000000000000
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
        Master = SubDetailPrejemki
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_placila.ZNESEK_V_SIT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GroupHeaderBand2: TQRBand
      Left = 38
      Top = 991
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel48: TQRLabel
        Left = 258
        Top = 19
        Width = 148
        Height = 16
        Size.Values = (
          42.333333333333330000
          682.625000000000000000
          50.270833333333330000
          391.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PREJEMKI PREKO REZERVACIJ'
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
      object QRLabel49: TQRLabel
        Left = 20
        Top = 43
        Width = 51
        Height = 17
        Size.Values = (
          44.979166666666670000
          52.916666666666670000
          113.770833333333300000
          134.937500000000000000)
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
      object QRLabel50: TQRLabel
        Left = 78
        Top = 43
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          206.375000000000000000
          113.770833333333300000
          108.479166666666700000)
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
      object QRLabel51: TQRLabel
        Left = 255
        Top = 43
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          674.687500000000000000
          113.770833333333300000
          71.437500000000000000)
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
      object QRLabel52: TQRLabel
        Left = 315
        Top = 43
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          833.437500000000000000
          113.770833333333300000
          74.083333333333330000)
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
      object QRLabel53: TQRLabel
        Left = 379
        Top = 43
        Width = 56
        Height = 17
        Size.Values = (
          44.979166666666670000
          1002.770833333333000000
          113.770833333333300000
          148.166666666666700000)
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
      object QRLabel54: TQRLabel
        Left = 485
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1283.229166666667000000
          113.770833333333300000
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
      object QRLabel55: TQRLabel
        Left = 525
        Top = 43
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          1389.062500000000000000
          113.770833333333300000
          68.791666666666670000)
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
      object QRShape12: TQRShape
        Left = 0
        Top = 64
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          169.333333333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel58: TQRLabel
        Left = 570
        Top = 43
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          1508.125000000000000000
          113.770833333333300000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRGroup2: TQRGroup
      Left = 38
      Top = 1063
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
      Expression = 'sqlRacuni_placila.TIP_KARTICE + sqlRacuni_placila.TIP'
      FooterBand = QRBand2
      Master = SubDetailPrejemki
      ReprintOnNewPage = False
      object Kartica: TQRDBText
        Left = 1
        Top = 3
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          2.645833333333333000
          7.937500000000000000
          164.041666666666700000)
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
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = KarticaPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 1105
      Width = 718
      Height = 37
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        97.895833333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel57: TQRLabel
        Left = 1
        Top = 11
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          2.645833333333333000
          29.104166666666670000
          84.666666666666670000)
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
      object QRShape13: TQRShape
        Left = 436
        Top = 4
        Width = 120
        Height = 5
        Size.Values = (
          13.229166666666670000
          1153.583333333333000000
          10.583333333333330000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object SkupB_znes: TQRExpr
        Left = 441
        Top = 11
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1166.812500000000000000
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
        Master = SubDetailPrejemki
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_placila.ZNESEK_V_SIT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape14: TQRShape
        Left = 0
        Top = 29
        Width = 631
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          76.729166666666670000
          1669.520833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object QRGroup3: TQRGroup
      Left = 38
      Top = 173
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
      Expression = 'SqlIztrzek.ZAVEZANEC'
      FooterBand = SkupajZavezanec
      Master = SubDetail_Placila
      ReprintOnNewPage = False
      object QRDBText28: TQRDBText
        Left = 15
        Top = 2
        Width = 59
        Height = 16
        Size.Values = (
          42.333333333333330000
          39.687500000000000000
          5.291666666666667000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'ZAVEZANEC'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRDBText18Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupajTIP: TQRBand
      Left = 38
      Top = 241
      Width = 718
      Height = 34
      AlignToBottom = False
      BeforePrint = SkupajTIPBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        89.958333333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRExpr18: TQRExpr
        Left = 275
        Top = 8
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          727.604166666666700000
          21.166666666666670000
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
        Master = SubDetail_Placila
        OnPrint = QRExpr18Print
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SqlIztrzek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel60: TQRLabel
        Left = 15
        Top = 8
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          39.687500000000000000
          21.166666666666670000
          84.666666666666670000)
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
      object QRShape15: TQRShape
        Left = 248
        Top = 4
        Width = 153
        Height = 4
        Size.Values = (
          10.583333333333300000
          656.166666666667000000
          10.583333333333300000
          404.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object sqlDevizna_placila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,'
      
        '       DECODE(RACUNI_PLACILA.VALUTA_ID,:VValuta,999,RACUNI_PLACI' +
        'LA.VALUTA_ID) as OZN_VAL,'
      '       sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as Znesek_dev,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek_sit'
      'FROM RACUNI_PLACILA, PLACILO, VALUTA'
      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      'GROUP BY RACUNI_PLACILA.TIP_PLACILO_ID,'
      '         PLACILO.TIP_PLACILO,'
      '         RACUNI_PLACILA.VALUTA_ID,'
      '         VALUTA.OZNAKA'
      'ORDER BY RACUNI_PLACILA.TIP_PLACILO_ID,OZN_VAL')
    Left = 402
    Top = 18
    ParamData = <
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end>
    object sqlDevizna_placilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlDevizna_placilaTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlDevizna_placilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlDevizna_placilaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDevizna_placilaZNESEK_DEV: TFloatField
      FieldName = 'ZNESEK_DEV'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlDevizna_placilaZNESEK_SIT: TFloatField
      FieldName = 'ZNESEK_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlDevizna_placilaOZN_VAL: TFloatField
      FieldName = 'OZN_VAL'
    end
  end
  object sqlNeplacRac: TFDQuery
    OnCalcFields = sqlNeplacRacCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from'
      '(select RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      #9'   sum(RACUNI.STARI_DOLG) as Stari,'
      #9'   sum(RACUNI.ZNESEK_RACUNA) as Znesek,'
      '       sum(RACUNI.DOLG_RACUNA) as Dolg'
      'from RACUNI'
      'where RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :OdDat'
      '  and RACUNI.DATUM_RACUNA <= :DoDat'
      '  and RACUNI.STATUS in (1,2)'
      'group by RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID) R'
      'where Znesek-Stari <> Znesek-Dolg')
    Left = 508
    Top = 18
    ParamData = <
      item
        Name = 'Obrat'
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
    object sqlNeplacRacRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlNeplacRacPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlNeplacRacGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlNeplacRacSTARI: TFloatField
      FieldName = 'STARI'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacDOLG: TFloatField
      FieldName = 'DOLG'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacSobaGosta: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object sqlNeplacRacImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
  end
  object sqlPlacaneStor: TFDQuery
    OnCalcFields = sqlPlacaneStorCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT 1.0 as KATEGORIJA,'
      
        '       PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.NAZIV, STORITEV' +
        '_KRITERIJ.KONTO_ID,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       PLACANE_STOR.DAVEK,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek,'
      '       sum(PLACANE_STOR.POPUST) as Popust,'
      '       0.0 as Popust_int'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ, STR_MESTO'
      'WHERE PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.OBRAT_ID = :Obrat and'
      '      PLACANE_STOR.DATUM >= :OdDat and'
      '      PLACANE_STOR.DATUM <= :DoDat'
      'GROUP BY'
      '      STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA,'
      '      PLACANE_STOR.GOT_NEGOT, STORITEV_KRITERIJ.KRITERIJ_ID,'
      '      STORITEV_KRITERIJ.NAZIV,STORITEV_KRITERIJ.KONTO_ID,'
      '      PLACANE_STOR.DAVEK'
      'ORDER BY'
      '      PLACANE_STOR.GOT_NEGOT,STORITEV_KRITERIJ.STR_MESTO_ID,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '      PLACANE_STOR.DAVEK'
      '')
    Left = 280
    Top = 10
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37336d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37336d
      end>
    object sqlPlacaneStorKATEGORIJA: TFloatField
      FieldName = 'KATEGORIJA'
    end
    object sqlPlacaneStorGOT_NEGOT: TFloatField
      FieldName = 'GOT_NEGOT'
    end
    object sqlPlacaneStorNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPlacaneStorSTR_MESTO_ID: TStringField
      FieldName = 'STR_MESTO_ID'
      Size = 40
    end
    object sqlPlacaneStorKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacaneStorZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacaneStorDAVEK: TFloatField
      FieldName = 'DAVEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacaneStorPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacaneStorCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPlacaneStorOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPlacaneStorPromet: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Promet'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPlacaneStorV_Davek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'V_Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPlacaneStorKONTO_ID: TStringField
      FieldName = 'KONTO_ID'
    end
    object sqlPlacaneStorPOPUST_INT: TFloatField
      FieldName = 'POPUST_INT'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlRacuni_placila: TFDQuery
    OnCalcFields = sqlRacuni_placilaCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'Spletne rezervacije - '#39' as TIP, PLACILO.TIP_PLACILO_ID,'
      '       REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, REZERV_DOLOCIL' +
        'A.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      
        '       RACUNI_PLACILA.DATUM_UPDATE as DATUM, PLACILO.TIP_PLACILO' +
        ' as TIP_KARTICE, RACUNI_PLACILA.DEVIZNI_ZNESEK, RACUNI_PLACILA.Z' +
        'NESEK,'
      
        '       RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, RACUNI_PLACILA.D' +
        'ATUM_PLAC, RACUNI_PLACILA.RACUN_ID'
      
        'from REZERVACIJA,REZERV_DOLOCILA,RACUNI_PLACILA,MEGAPOS,PLACILO,' +
        'VALUTA,STR_MESTO'
      'where RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and RACUNI_PLACILA.RCP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and REZERVACIJA.REZERVACIJA_ID = RACUNI_PLACILA.REZERVACIJA_ID'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      
        '  and REZERV_DOLOCILA.DOLOCILO_ID = (SELECT MIN(REZERV_DOLOCILA.' +
        'DOLOCILO_ID) FROM REZERV_DOLOCILA'
      
        '                                     WHERE nvl(REZERV_DOLOCILA.S' +
        'TATUS,'#39' '#39')<>:StatR AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID)'
      
        '  and REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D'
      '  and RACUNI_PLACILA.STATUS <> 3'
      '  and REZERVACIJA.OSEBA_ID = 9998'
      '  and MEGAPOS.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      
        '  and ((MEGAPOS.RESPONSE_CODE = '#39'0200'#39') OR (MEGAPOS.RESPONSE_COD' +
        'E = '#39'200'#39'))'
      '  and RACUNI_PLACILA.DATUM_UPDATE >= :OdDat'
      '  and RACUNI_PLACILA.DATUM_UPDATE <= :DoDat'
      'union all'
      
        'select '#39'Predpla'#269'ila na recepciji - '#39' as TIP, PLACILO.TIP_PLACILO' +
        '_ID,'
      '       REZERVACIJA.REZERVACIJA_ID, REZERVACIJA.NAZIV_OSEBA,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, REZERV_DOLOCIL' +
        'A.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KON,'
      
        '       RACUNI_PLACILA.DATUM_UPDATE as DATUM, PLACILO.TIP_PLACILO' +
        ' as TIP_KARTICE, RACUNI_PLACILA.DEVIZNI_ZNESEK, RACUNI_PLACILA.Z' +
        'NESEK,'
      
        '       RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA, RACUNI_PLACILA.D' +
        'ATUM_PLAC, RACUNI_PLACILA.RACUN_ID'
      
        'from REZERVACIJA,REZERV_DOLOCILA,RACUNI_PLACILA,PLACILO,VALUTA,S' +
        'TR_MESTO'
      'where RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID'
      
        '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID Ome' +
        'jitevReplace'
      '  and REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID'
      '  and REZERV_DOLOCILA.OBRAT_ID = :Obrat'
      
        '  and REZERV_DOLOCILA.DOLOCILO_ID = (SELECT MIN(REZERV_DOLOCILA.' +
        'DOLOCILO_ID) FROM REZERV_DOLOCILA'
      
        '                                     WHERE nvl(REZERV_DOLOCILA.S' +
        'TATUS,'#39' '#39')<>:StatR AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERVAC' +
        'IJA.REZERVACIJA_ID)'
      
        '  and REZERVACIJA.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJA_I' +
        'D'
      '  and RACUNI_PLACILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID'
      '  and RACUNI_PLACILA.STATUS <> 3'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID <> :A_DNZ'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID <> :A_DZ'
      '  and RACUNI_PLACILA.RCP_PLACILO_ID is null'
      '  and RACUNI_PLACILA.DATUM_UPDATE >= :OdDat'
      '  and RACUNI_PLACILA.DATUM_UPDATE <= :DoDat'
      'order by TIP, TIP_KARTICE, DATUM, REZERVACIJA_ID'
      '')
    Left = 642
    Top = 18
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'StatR'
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
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'StatR'
      end
      item
        Name = 'A_DNZ'
        DataType = ftInteger
      end
      item
        Name = 'A_DZ'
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
    object sqlRacuni_placilaTIP: TStringField
      FieldName = 'TIP'
      Size = 27
    end
    object sqlRacuni_placilaREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'
    end
    object sqlRacuni_placilaNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'
      Size = 50
    end
    object sqlRacuni_placilaOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlRacuni_placilaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlRacuni_placilaDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlRacuni_placilaDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
    object sqlRacuni_placilaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlRacuni_placilaTIP_KARTICE: TStringField
      FieldName = 'TIP_KARTICE'
    end
    object sqlRacuni_placilaDEVIZNI_ZNESEK: TFloatField
      FieldName = 'DEVIZNI_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_placilaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlRacuni_placilaZNESEK_V_SIT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ZNESEK_V_SIT'
      Calculated = True
    end
    object sqlRacuni_placilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlRacuni_placilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sqlRacuni_placilaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object sqlRacuni_placilaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuni_placilaDatumPlacila: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'DatumPlacila'
      Calculated = True
    end
    object sqlRacuni_placilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 408
    Top = 352
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 416
    Top = 360
  end
end
