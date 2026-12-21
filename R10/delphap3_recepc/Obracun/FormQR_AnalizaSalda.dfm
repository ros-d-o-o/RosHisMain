object QR_AnalizaSalda: TQR_AnalizaSalda
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlPeriodReal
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
  PrintIfEmpty = True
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
  object DetailBand1: TQRBand
    Left = 38
    Top = 197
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
    object QRDBText2: TQRDBText
      Left = 16
      Top = 2
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333330000
        5.291666666666667000
        74.083333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
      Left = 314
      Top = 2
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        830.791666666666800000
        5.291666666666667000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
      Left = 380
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1005.416666666667000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
      DataField = 'CENA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 466
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1232.958333333333000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
      Left = 550
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1455.208333333333000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
      Left = 634
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1677.458333333333000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
      Left = 286
      Top = 2
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        756.708333333333200000
        5.291666666666667000
        68.791666666666680000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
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
  object PageFooterBand1: TQRBand
    Left = 38
    Top = 297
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
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Text = 'Tiskano '
      Transparent = False
      ExportAs = exptText
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object PageHeaderBand1: TQRBand
    Left = 38
    Top = 38
    Width = 718
    Height = 135
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      357.187500000000000000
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
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Text = 'Stran: '
      Transparent = False
      ExportAs = exptText
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object Naslov: TQRLabel
      Left = 228
      Top = 26
      Width = 150
      Height = 17
      Size.Values = (
        44.979166666666670000
        603.250000000000000000
        68.791666666666670000
        396.875000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'ANALIZA ODPRTEGA SALDA'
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
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        190.500000000000000000
        84.666666666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Obrat : '
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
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
    object Naziv_obrate: TQRLabel
      Left = 60
      Top = 73
      Width = 60
      Height = 16
      Size.Values = (
        42.333333333333330000
        158.750000000000000000
        193.145833333333300000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv_obrata'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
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
    object QRShape1: TQRShape
      Left = 0
      Top = 128
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        338.666666666666700000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel3: TQRLabel
      Left = 396
      Top = 26
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1047.750000000000000000
        68.791666666666670000
        100.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'za dne : '
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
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
    object QRDatum_od: TQRLabel
      Left = 448
      Top = 26
      Width = 56
      Height = 17
      Size.Values = (
        44.979166666666670000
        1185.333333333333000000
        68.791666666666670000
        148.166666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'QRDatum_od'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      OnPrint = QRDatum_odPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel1: TQRLabel
      Left = 16
      Top = 107
      Width = 59
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333330000
        283.104166666666700000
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
      Left = 338
      Top = 107
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666700000
        283.104166666666700000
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
      Left = 438
      Top = 107
      Width = 23
      Height = 17
      Size.Values = (
        44.979166666666670000
        1158.875000000000000000
        283.104166666666700000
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
    object QRLabel2: TQRLabel
      Left = 510
      Top = 107
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        1349.375000000000000000
        283.104166666666700000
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
    object QRLabel23: TQRLabel
      Left = 594
      Top = 107
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1571.625000000000000000
        283.104166666666700000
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
      Left = 682
      Top = 107
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        1804.458333333333000000
        283.104166666666700000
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
    object QRLabel8: TQRLabel
      Left = 228
      Top = 50
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        603.250000000000000000
        132.291666666666700000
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
    object QRDatumOd: TQRLabel
      Left = 252
      Top = 50
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        666.750000000000000000
        132.291666666666700000
        140.229166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'QRDatumOd'
      Color = clWhite
      OnPrint = QRDatumOdPrint
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 324
      Top = 50
      Width = 20
      Height = 17
      Size.Values = (
        44.979166666666670000
        857.250000000000000000
        132.291666666666700000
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
    object QRDatumDo: TQRLabel
      Left = 348
      Top = 50
      Width = 52
      Height = 17
      Size.Values = (
        44.979166666666670000
        920.750000000000000000
        132.291666666666700000
        137.583333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'QRDatumDo'
      Color = clWhite
      OnPrint = QRDatumDoPrint
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel22: TQRLabel
      Left = 286
      Top = 107
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        756.708333333333300000
        283.104166666666700000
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
  end
  object QRBand1: TQRBand
    Left = 38
    Top = 257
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
    BandType = rbSummary
    object QRShape3: TQRShape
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
    object QRLabel7: TQRLabel
      Left = 16
      Top = 11
      Width = 39
      Height = 16
      Size.Values = (
        42.333333333333330000
        42.333333333333330000
        29.104166666666670000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'SKUPAJ'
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
      Left = 466
      Top = 11
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1232.958333333333000000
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
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr5: TQRExpr
      Left = 550
      Top = 11
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1455.208333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Osnova)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
      Left = 634
      Top = 11
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1677.458333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Davek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object grpKategorija: TQRGroup
    Left = 38
    Top = 173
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
    Expression = 'sqlPeriodReal.KATEGORIJA_ID'
    FooterBand = skupKategorija
    Master = Owner
    ReprintOnNewPage = False
    object QRLabel13: TQRLabel
      Left = 0
      Top = 2
      Width = 74
      Height = 16
      Size.Values = (
        42.333333333333330000
        0.000000000000000000
        5.291666666666667000
        195.791666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv kategorije'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRLabel13Print
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object skupKategorija: TQRBand
    Left = 38
    Top = 217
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
    object QRExpr1: TQRExpr
      Left = 466
      Top = 6
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1232.958333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 550
      Top = 6
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1455.208333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Osnova)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
      Left = 634
      Top = 6
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1677.458333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Davek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 16
      Top = 6
      Width = 21
      Height = 16
      Size.Values = (
        42.333333333333330000
        42.333333333333330000
        15.875000000000000000
        55.562500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = '*****'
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
  object sqlPeriodReal: TFDQuery
    OnCalcFields = sqlPeriodRealCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'             ' +
        '       '#39' as KONTO_ID,'
      '       KRITERIJ_ID,NAZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SIN' +
        'T_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.OBRAT_ID = :Obrat and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLA' +
        'CANE_STOR.DAVEK as DAVEK_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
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
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLAC' +
        'ANE_STOR.DAVEK'
      ')'
      'group by KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by KRITERIJ_ID'
      '')
    Left = 28
    Top = 12
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37628d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37628d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end>
    object sqlPeriodRealKRITERIJ_ID: TFloatField
      DisplayLabel = 'Kriterij'
      FieldName = 'KRITERIJ_ID'
      Visible = False
    end
    object sqlPeriodRealNAZIV: TStringField
      DisplayLabel = 'Naziv storitve'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPeriodRealDAVEK_PROC: TFloatField
      DisplayLabel = 'Procent'
      FieldName = 'DAVEK_PROC'
    end
    object sqlPeriodRealKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      FieldName = 'KOLICINA'
    end
    object sqlPeriodRealCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPeriodRealOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlPeriodRealSTR_MESTO_ID: TFloatField
      DisplayLabel = 'Str. mesto'
      FieldName = 'STR_MESTO_ID'
    end
    object sqlPeriodRealKONTO_ID: TStringField
      DisplayLabel = 'Konto'
      FieldName = 'KONTO_ID'
    end
  end
  object sqlAS_obrat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,N' +
        'AZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SIN' +
        'T_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.OBRAT_ID = :Obrat and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLA' +
        'CANE_STOR.DAVEK as DAVEK_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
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
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLAC' +
        'ANE_STOR.DAVEK'
      ')'
      'group by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID'
      '')
    Left = 106
    Top = 64
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37263d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37263d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end>
  end
  object sqlAS_vsi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,N' +
        'AZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SIN' +
        'T_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLA' +
        'CANE_STOR.DAVEK as DAVEK_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.DATUM >= :OdDat and'
      '      PLACANE_STOR.DATUM <= :DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLAC' +
        'ANE_STOR.DAVEK'
      ')'
      'group by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID'
      '')
    Left = 162
    Top = 64
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end>
  end
  object sqlAS_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'                    ' +
        #39' as KONTO_ID,'
      '       KRITERIJ_ID,NAZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT SINT_STORITVE.KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID' +
        ',STORITEV_KRITERIJ.NAZIV,SINT_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      SINT_STORITVE.KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID,' +
        'STORITEV_KRITERIJ.NAZIV,SINT_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT PLACANE_STOR.KATEGORIJA as KATEGORIJA_ID,STORITEV_KRITERI' +
        'J.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLACANE_STOR.DAVEK as DAVE' +
        'K_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.DATUM >= :OdDat and'
      '      PLACANE_STOR.DATUM <= :DoDat'
      'GROUP BY'
      
        '      PLACANE_STOR.KATEGORIJA,STORITEV_KRITERIJ.KRITERIJ_ID,STOR' +
        'ITEV_KRITERIJ.NAZIV,PLACANE_STOR.DAVEK'
      ')'
      'group by KATEGORIJA_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by KATEGORIJA_ID,KRITERIJ_ID'
      '')
    Left = 214
    Top = 64
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end>
  end
  object sqlAS_dnev_obrat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'             ' +
        '       '#39' as KONTO_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       Sum(Kolicina) as Kolicina, Sum(Znesek) as Znesek,'
      '       DAVEK_PROC'
      'from ('
      'select KATEGORIJA_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITEV_' +
        'ID, PP.NAZIV_STOR,PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITEV_' +
        'KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      
        'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA,STORITEV_K' +
        'RITERIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITE' +
        'V_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITE' +
        'V_ID, PP.NAZIV_STOR,PP.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      'union  '
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC, '
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      ') '
      'group by KATEGORIJA_ID, KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')'
      'group by KRITERIJ_ID, NAZIV,DAVEK_PROC'
      'order by KRITERIJ_ID'
      ''
      ''
      '')
    Left = 114
    Top = 10
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        Value = 1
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
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_dnev_vsi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'             ' +
        '       '#39' as KONTO_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       Sum(Kolicina) as Kolicina, Sum(Znesek) as Znesek,'
      '       DAVEK_PROC'
      'from ('
      'select KATEGORIJA_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITEV_' +
        'ID, PP.NAZIV_STOR,PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITEV_' +
        'KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      
        'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA,STORITEV_K' +
        'RITERIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITE' +
        'V_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITE' +
        'V_ID, PP.NAZIV_STOR,PP.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      ')'
      'group by KATEGORIJA_ID, KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')'
      'group by KRITERIJ_ID, NAZIV,DAVEK_PROC'
      'order by KRITERIJ_ID'
      '')
    Left = 198
    Top = 10
    ParamData = <
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_dnev_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'                    ' +
        #39' as KONTO_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       Sum(Kolicina) as Kolicina, Sum(Znesek) as Znesek,'
      '       DAVEK_PROC'
      'from ('
      'select KATEGORIJA_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITEV_' +
        'ID, PP.NAZIV_STOR,PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(decode(PP.CENA_SIT, 0, PP.CENA_VLT*nvl(T.TECAJ,1), PP' +
        '.CENA_SIT)*PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITEV_' +
        'KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   decode(sign(PREMESTITEV.VRSTA_STORITVE-4),'
      #9'          1,'
      #9'            decode(PREMESTITEV.OBLIKA_STORITVE,'
      #9#9#9#9'       1,'
      
        #9#9#9#9#9'     least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATUM_U' +
        'RA_DO))-trunc(PREMESTITEV.DAT_ZAC),'
      
        #9#9#9#9#9'     decode(sign(PREMESTITEV.DAT_ZAC-OBRACUN.DATUM_URA_DO),' +
        '1,0,PREMESTITEV.KOLICINA)),'
      
        #9'            least(trunc(PREMESTITEV.DAT_KON),trunc(OBRACUN.DATU' +
        'M_URA_DO))-trunc(PREMESTITEV.DAT_ZAC))) KOL'
      
        'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,STORITEV,TARIFA,STORITEV_K' +
        'RITERIJ'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITE' +
        'V_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      #9'               2,TECAJ.NAK_TEC_CEK,'
      #9#9'       3,TECAJ.SRE_TEC,'
      #9#9'       4,TECAJ.PRO_TEC_EFE,'
      #9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITE' +
        'V_ID, PP.NAZIV_STOR,PP.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      'union  '
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC, '
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,STORITEV,STORITE' +
        'V_KRITERIJ,PROSTOR,TIP_PROSTOR'
      'where NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      ') '
      'group by KATEGORIJA_ID, KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ')'
      'group by KATEGORIJA_ID,KRITERIJ_ID, NAZIV,DAVEK_PROC'
      'order by KATEGORIJA_ID,'
      '         KRITERIJ_ID'
      '')
    Left = 278
    Top = 10
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        Value = 1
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
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'             ' +
        '       '#39' as KONTO_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       Sum(Kolicina) as Kolicina, Sum(Znesek) as Znesek,'
      '       DAVEK_PROC'
      'from ('
      'select KATEGORIJA_ID,'
      '       KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC,'
      '       sum(KOL) as Kolicina,'
      '       sum(ZNES) as Znesek'
      'from ('
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      
        '       PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITEV_' +
        'ID, PP.NAZIV_STOR,PP.DAVEK_PROC,'
      '       sum(PP.KOL) as KOL,'
      
        '       sum(case PP.CENA_SIT when 0 then PP.CENA_VLT*isnull(T.TEC' +
        'AJ,1) else PP.CENA_SIT end * PP.KOL) as ZNES'
      'from ('
      
        'select SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITEV_' +
        'KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV NAZIV_STOR,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID,'
      '       SUM('
      #9'   case sign(PREMESTITEV.VRSTA_STORITVE-4)'
      #9'   when  1'
      #9'   then (case PREMESTITEV.OBLIKA_STORITVE'
      #9#9'when 1'
      
        #9#9'then ((case sign(cast(PREMESTITEV.DAT_KON as int) - ROUND(cast' +
        '(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'     when 1'
      #9#9'     then ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1)'
      #9#9'     else cast(PREMESTITEV.DAT_KON as int)'
      #9#9'     end )'
      #9#9'       - ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) )'
      
        #9#9'else (case sign(ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) ' +
        '- ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'     when 1'
      #9#9'     then 0'
      #9#9'     else PREMESTITEV.KOLICINA'
      #9#9'     end )'
      #9#9'end )'
      
        #9'   else ((case sign(cast(PREMESTITEV.DAT_KON as int) - ROUND(ca' +
        'st(OBRACUN.DATUM_URA_DO as FLOAT),0,1))'
      #9#9'when 1'
      #9#9'then ROUND(cast(OBRACUN.DATUM_URA_DO as FLOAT),0,1)'
      #9#9'else cast(PREMESTITEV.DAT_KON as int)'
      #9#9'end )'
      #9#9'  - ROUND(cast(PREMESTITEV.DAT_ZAC as FLOAT),0,1) )'
      #9'   end ) KOL'
      'from SINT_PRIJAVE,OBRACUN,PREMESTITEV,TARIFA,'
      
        '     STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRIT' +
        'ERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'where isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PREMESTITEV.OBRAT_ID)'
      '  and STORITEV.TARIFA_ID = TARIFA.TARIFA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and PREMESTITEV.STATUS <> '#39'B'#39
      '  and PREMESTITEV.DAT_ZAC < OBRACUN.DATUM_URA_DO'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      
        'group by SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.OBRAT_ID, STORITE' +
        'V_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STOR' +
        'ITEV.NAZIV,TARIFA.DAVEK_PROC,'
      
        '       PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT, PREMESTITEV.V' +
        'ALUTA_ID'
      ') PP,'
      '('
      'SELECT TECAJ.VALUTA_ID,'
      '       '#9'case :Tec_prm'
      '       '#9'when 1'
      #9'then TECAJ.NAK_TEC_EFE'
      #9'when 2'
      #9'then TECAJ.NAK_TEC_CEK'
      #9'when 3'
      #9'then TECAJ.SRE_TEC'
      #9'when 4'
      #9'then TECAJ.PRO_TEC_EFE'
      #9'else TECAJ.PRO_TEC_CEK'
      #9'end'
      #9'  / TECAJ.EM as Tecaj'
      'FROM TECAJ, TECAJNICA'
      'WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '      TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM TECA' +
        'JNICA'
      '                              WHERE DAT_VELJ_OD <= :DoDat)'
      ') T, PROSTOR, TIP_PROSTOR'
      'where PP.VALUTA_ID=T.VALUTA_ID'
      '  and PP.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and PP.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         PP.KRITERIJ_ID, PP.NAZIV, PP.VRSTA_STORITVE, PP.STORITE' +
        'V_ID, PP.NAZIV_STOR,PP.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       -sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       -sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'ZNES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,PROSTOR,TIP_PROS' +
        'TOR,'
      
        #9'STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRITERIJ' +
        '_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'where isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (1,2)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN <> '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      'union'
      'select TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV NAZIV_STOR,RACUN_STORITVE.DAVEK_PROC,'
      '       sum(RACUN_STORITVE.KOLICINA) as KOL,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'NES'
      
        'from SINT_PRIJAVE,OBRACUN,RACUNI,RACUN_STORITVE,PROSTOR,TIP_PROS' +
        'TOR,'
      
        #9'STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRITERIJ' +
        '_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'where isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1'
      
        '  and (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=RACUN_STORITVE.OBRAT_ID)'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      '  and RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID'
      '  and RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP'
      '  and RACUNI.DATUM_RACUNA < OBRACUN.DATUM_URA_DO'
      '  and RACUNI.STATUS in (4)'
      '  and SINT_PRIJAVE.PROSTOR_ID=PROSTOR.PROSTOR_ID'
      '  and SINT_PRIJAVE.OBRAT_ID=PROSTOR.OBRAT_ID'
      '  and PROSTOR.VRSTA_PROSTORA=TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID=TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = RACUNI.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = OBRACUN.OBRAT_ID'
      '  and SINT_PRIJAVE.DATUM = OBRACUN.DATUM'
      '  and SINT_PRIJAVE.PRIJAVLJEN = '#39'M'#39
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :DoDat'
      'group by TIP_PROSTOR.KATEGORIJA_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,RACUN_STORITVE.DAVEK_PROC'
      ') P'
      'group by KATEGORIJA_ID, KRITERIJ_ID, NAZIV,'
      '       VRSTA_STORITVE,STORITEV_ID,NAZIV_STOR,DAVEK_PROC'
      'having sum(KOL) <> 0 OR'
      '       sum(ZNES) <> 0'
      ') Z'
      'group by KRITERIJ_ID, NAZIV,DAVEK_PROC'
      'order by KRITERIJ_ID'
      '')
    Left = 352
    Top = 10
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        Value = 1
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
        Name = 'DoDat'
        DataType = ftDateTime
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_O: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT 0.0 as KATEGORIJA_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0, ANALIZA_S' +
        'ALDA.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID) STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      
        'GROUP BY decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0, ANALIZA' +
        '_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID),'
      '         STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '         ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV'
      '')
    Left = 46
    Top = 296
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_A: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT 0.0 as KATEGORIJA_ID,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0, ANALIZA_S' +
        'ALDA.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID) STR_MESTO_ID,'
      '       STORITEV_KRITERIJ.KONTO_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      
        'GROUP BY decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0, ANALIZA' +
        '_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.STR_MESTO_ID),'
      '         STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '         ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV'
      '')
    Left = 114
    Top = 296
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_K: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'                    ' +
        #39' as KONTO_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      
        'GROUP BY KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KR' +
        'ITERIJ.NAZIV,'
      '         ANALIZA_SALDA.DAVEK_PROC'
      
        'ORDER BY KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KR' +
        'ITERIJ.NAZIV'
      '')
    Left = 180
    Top = 296
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS__MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT 0.0 as KATEGORIJA_ID, ANALIZA_SALDA.STR_MESTO_ID, STORITE' +
        'V_KRITERIJ.KONTO_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA,'
      
        '     STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRIT' +
        'ERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'WHERE isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      isnull(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      'GROUP BY ANALIZA_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '         ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY ANALIZA_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV'
      '')
    Left = 340
    Top = 296
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_Stor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT ANALIZA_SALDA.VRSTA_STORITVE as KATEGORIJA_ID, 0.0 as STR' +
        '_MESTO_ID, '#39'                    '#39' as KONTO_ID,'
      #9'   STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      #9'   ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      'GROUP BY STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      
        #9'  ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID, STOR' +
        'ITEV.NAZIV,ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID'
      '')
    Left = 258
    Top = 298
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlAS_Stor__MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT ANALIZA_SALDA.VRSTA_STORITVE as KATEGORIJA_ID, 0.0 as STR' +
        '_MESTO_ID, '#39'                    '#39' as KONTO_ID,'
      #9'   STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      #9'   ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA, '#9
      
        '     STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRIT' +
        'ERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'WHERE isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      isnull(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      'GROUP BY STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      
        #9'  ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID, STOR' +
        'ITEV.NAZIV,ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID'
      '')
    Left = 424
    Top = 296
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
  end
  object sqlASeur_obrat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,N' +
        'AZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SIN' +
        'T_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      
        '       sum(decode(sign(to_char(SINT_STORITVE.DATUM,'#39'yyyy'#39')-2007)' +
        ','
      #9'          -1, SINT_STORITVE.ZNESEK / 239.64,'
      #9#9#9'      SINT_STORITVE.ZNESEK)) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.OBRAT_ID = :Obrat and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLA' +
        'CANE_STOR.DAVEK as DAVEK_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(decode(sign(to_char(PLACANE_STOR.DATUM,'#39'yyyy'#39')-2007),'
      #9'          -1, PLACANE_STOR.ZNESEK / 239.64,'
      #9#9#9'      PLACANE_STOR.ZNESEK)) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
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
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLAC' +
        'ANE_STOR.DAVEK'
      ')'
      'group by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID'
      '')
    Left = 106
    Top = 126
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37263d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        Value = 37263d
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        Value = 37857d
      end>
  end
  object sqlASeur_vsi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select 0.0 as KATEGORIJA_ID, STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,N' +
        'AZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SIN' +
        'T_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      
        '       sum(decode(sign(to_char(SINT_STORITVE.DATUM,'#39'yyyy'#39')-2007)' +
        ','
      #9'          -1, SINT_STORITVE.ZNESEK / 239.64,'
      #9#9#9'      SINT_STORITVE.ZNESEK)) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      
        '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLA' +
        'CANE_STOR.DAVEK as DAVEK_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(decode(sign(to_char(PLACANE_STOR.DATUM,'#39'yyyy'#39')-2007),'
      #9'          -1, PLACANE_STOR.ZNESEK / 239.64,'
      #9#9#9'      PLACANE_STOR.ZNESEK)) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.DATUM >= :OdDat and'
      '      PLACANE_STOR.DATUM <= :DoDat'
      'GROUP BY'
      
        '      STORITEV_KRITERIJ.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID' +
        ','
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLAC' +
        'ANE_STOR.DAVEK'
      ')'
      'group by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by STR_MESTO_ID,KONTO_ID,KRITERIJ_ID'
      '')
    Left = 162
    Top = 126
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end>
  end
  object sqlASeur_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA_ID, 0.0 as STR_MESTO_ID, '#39'                    ' +
        #39' as KONTO_ID,'
      '       KRITERIJ_ID,NAZIV,DAVEK_PROC,'
      '       sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) as Kolicina,'
      '       sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) as Znesek'
      'from'
      '('
      
        'SELECT SINT_STORITVE.KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID' +
        ',STORITEV_KRITERIJ.NAZIV,SINT_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kol_K,'
      
        '       sum(decode(sign(to_char(SINT_STORITVE.DATUM,'#39'yyyy'#39')-2007)' +
        ','
      #9'          -1, SINT_STORITVE.ZNESEK / 239.64,'
      #9#9#9'      SINT_STORITVE.ZNESEK)) as Znesek_K,'
      '       0.0 as Kol_P, 0.0 as Znesek_P'
      'FROM SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.DATUM >=:OdDat and'
      '      SINT_STORITVE.DATUM <=:DoDat'
      'GROUP BY'
      
        '      SINT_STORITVE.KATEGORIJA_ID,STORITEV_KRITERIJ.KRITERIJ_ID,' +
        'STORITEV_KRITERIJ.NAZIV,SINT_STORITVE.DAVEK_PROC'
      'UNION ALL'
      
        'SELECT PLACANE_STOR.KATEGORIJA as KATEGORIJA_ID,STORITEV_KRITERI' +
        'J.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,PLACANE_STOR.DAVEK as DAVE' +
        'K_PROC,'
      '       0.0 as Kol_K, 0.0 as Znesek_K,'
      '       sum(PLACANE_STOR.KOLICINA) as Kol_P,'
      '       sum(decode(sign(to_char(PLACANE_STOR.DATUM,'#39'yyyy'#39')-2007),'
      #9'          -1, PLACANE_STOR.ZNESEK / 239.64,'
      #9#9#9'      PLACANE_STOR.ZNESEK)) as Znesek_P'
      'FROM PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'WHERE NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.DATUM >= :OdDat and'
      '      PLACANE_STOR.DATUM <= :DoDat'
      'GROUP BY'
      
        '      PLACANE_STOR.KATEGORIJA,STORITEV_KRITERIJ.KRITERIJ_ID,STOR' +
        'ITEV_KRITERIJ.NAZIV,PLACANE_STOR.DAVEK'
      ')'
      'group by KATEGORIJA_ID,KRITERIJ_ID,NAZIV,DAVEK_PROC'
      'having (sum(nvl(Kol_K,0))-sum(nvl(Kol_P,0)) <> 0) OR'
      '       (sum(nvl(Znesek_K,0))-sum(nvl(Znesek_P,0)) <> 0)'
      'order by KATEGORIJA_ID,KRITERIJ_ID'
      '')
    Left = 214
    Top = 126
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OdDat'
      end
      item
        Name = 'DoDat'
      end>
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 384
    Top = 544
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 392
    Top = 552
  end
  object sqlAS__MS_SINT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT 0.0 as KATEGORIJA_ID, ANALIZA_SALDA.STR_MESTO_ID, STORITE' +
        'V_KRITERIJ.KONTO_ID,'
      '       STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '       ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA_SINT ANALIZA_SALDA,'
      
        '     STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRIT' +
        'ERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'WHERE isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      isnull(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      'GROUP BY ANALIZA_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,'
      '         ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY ANALIZA_SALDA.STR_MESTO_ID, STORITEV_KRITERIJ.KONTO_ID,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV')
    Left = 340
    Top = 360
    ParamData = <
      item
        Name = 'DaNe'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlAS_Stor__MS_SINT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT ANALIZA_SALDA.VRSTA_STORITVE as KATEGORIJA_ID, 0.0 as STR' +
        '_MESTO_ID, '#39'                    '#39' as KONTO_ID,'
      #9'   STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      #9'   ANALIZA_SALDA.DAVEK_PROC,'
      '       sum(ANALIZA_SALDA.KOLICINA) as KOLICINA,'
      '       sum(ANALIZA_SALDA.ZNESEK) as ZNESEK'
      'FROM ANALIZA_SALDA_SINT ANALIZA_SALDA,'
      
        '     STORITEV left outer join STORITEV_KRITERIJ on STORITEV.KRIT' +
        'ERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID'
      'WHERE isnull(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      isnull(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (isnull(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=ANALIZA_SALDA.OBRAT_ID) and'
      '      ANALIZA_SALDA.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      ANALIZA_SALDA.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      ANALIZA_SALDA.OBRAT_ID = :Obrat and'
      '      ANALIZA_SALDA.DATUM =:DoDat'
      'GROUP BY STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV.NAZIV,'
      
        #9'  ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID, STOR' +
        'ITEV.NAZIV,ANALIZA_SALDA.DAVEK_PROC'
      'ORDER BY ANALIZA_SALDA.VRSTA_STORITVE, ANALIZA_SALDA.STORITEV_ID')
    Left = 432
    Top = 360
    ParamData = <
      item
        Name = 'DaNe'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
end
