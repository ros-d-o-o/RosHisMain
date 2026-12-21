object QR_Prijava_popusti: TQR_Prijava_popusti
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlPrijava_popusti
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
  object DetailBand1: TQRBand
    Left = 38
    Top = 195
    Width = 718
    Height = 24
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    Enabled = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      63.500000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRDBText8: TQRDBText
      Left = 316
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        836.083333333333400000
        2.645833333333333000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'Koliko'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 348
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        920.750000000000000000
        2.645833333333333000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'CenaB'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText10: TQRDBText
      Left = 412
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1090.083333333333000000
        2.645833333333333000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'CenaN'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText11: TQRDBText
      Left = 474
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
        2.645833333333333000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'VredB'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText12: TQRDBText
      Left = 556
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1471.083333333333000000
        2.645833333333333000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'VredN'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText13: TQRDBText
      Left = 637
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        2.645833333333333000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'VredPop'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 58
      Top = 1
      Width = 180
      Height = 17
      Size.Values = (
        44.979166666666670000
        153.458333333333300000
        2.645833333333333000
        476.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'STORITEV'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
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
  object PageFooterBand1: TQRBand
    Left = 38
    Top = 319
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
    Height = 131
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
      Left = 633
      Top = 4
      Width = 85
      Height = 19
      Size.Values = (
        50.270833333333330000
        1674.812500000000000000
        10.583333333333330000
        224.895833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = True
      Color = clWhite
      Data = qrsPageNumber
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Text = 'Stran: '
      Transparent = False
      ExportAs = exptText
      VerticalAlignment = tlTop
      FontSize = 10
    end
    object Naslov: TQRLabel
      Left = 254
      Top = 22
      Width = 328
      Height = 20
      Size.Values = (
        52.916666666666670000
        672.041666666666700000
        58.208333333333330000
        867.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREGLED POPUSTOV OB PRIJAVI GOSTA'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 12
    end
    object QRLabel1: TQRLabel
      Left = 190
      Top = 88
      Width = 44
      Height = 17
      Size.Values = (
        44.979166666666670000
        502.708333333333300000
        232.833333333333300000
        116.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Odstotek'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel2: TQRLabel
      Left = 2
      Top = 88
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        5.291666666666667000
        232.833333333333300000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrsta popusta'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 426
      Top = 104
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        1127.125000000000000000
        275.166666666666700000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Neto cena'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape1: TQRShape
      Left = -2
      Top = 124
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        -5.291666666666667000
        328.083333333333300000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel3: TQRLabel
      Left = 578
      Top = 104
      Width = 69
      Height = 17
      Size.Values = (
        44.979166666666670000
        1529.291666666667000000
        275.166666666666700000
        182.562500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Neto vrednost'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 26
      Top = 104
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        68.791666666666670000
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
    object QRLabel7: TQRLabel
      Left = 360
      Top = 104
      Width = 54
      Height = 17
      Size.Values = (
        44.979166666666670000
        952.500000000000000000
        275.166666666666700000
        142.875000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Bruto cena'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel9: TQRLabel
      Left = 8
      Top = 56
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        148.166666666666700000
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
      Top = 57
      Width = 84
      Height = 17
      Size.Values = (
        44.979166666666670000
        127.000000000000000000
        150.812500000000000000
        222.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv_obrate'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = Naziv_obratePrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 10
    end
    object QRLabel8: TQRLabel
      Left = 264
      Top = 46
      Width = 24
      Height = 17
      Size.Values = (
        44.979166666666670000
        698.500000000000000000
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
      Left = 288
      Top = 46
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        762.000000000000000000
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
      Left = 376
      Top = 46
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        994.833333333333300000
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
      Left = 400
      Top = 46
      Width = 61
      Height = 17
      Size.Values = (
        44.979166666666670000
        1058.333333333333000000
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
    object QRLabel10: TQRLabel
      Left = 216
      Top = 104
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        571.500000000000000000
        275.166666666666700000
        177.270833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrsta storitve'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel11: TQRLabel
      Left = 312
      Top = 104
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        825.500000000000000000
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
    object QRLabel12: TQRLabel
      Left = 492
      Top = 104
      Width = 73
      Height = 17
      Size.Values = (
        44.979166666666670000
        1301.750000000000000000
        275.166666666666700000
        193.145833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Bruto vrednost'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel15: TQRLabel
      Left = 644
      Top = 104
      Width = 88
      Height = 17
      Size.Values = (
        44.979166666666670000
        1703.916666666667000000
        275.166666666666700000
        232.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrednost popusta'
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
    Top = 279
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
    object QRShape2: TQRShape
      Left = 0
      Top = 5
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        13.229166666666670000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr3: TQRExpr
      Left = 474
      Top = 12
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
        31.750000000000000000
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
      Expression = 'SUM(sqlPrijava_popusti.VredB)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr1: TQRExpr
      Left = 556
      Top = 12
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1471.083333333333000000
        31.750000000000000000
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
      Expression = 'SUM(sqlPrijava_popusti.VredN)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 637
      Top = 12
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        31.750000000000000000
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
      Expression = 'SUM(sqlPrijava_popusti.VredPop)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel14: TQRLabel
      Left = 10
      Top = 12
      Width = 43
      Height = 16
      Size.Values = (
        42.333333333333330000
        26.458333333333330000
        31.750000000000000000
        113.770833333333300000)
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
  end
  object grpPopust: TQRGroup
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
    Expression = 'sqlPrijava_popusti.POPUST_ID + sqlPrijava_popusti.POPUST_ODS'
    FooterBand = SkupPopust
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText3: TQRDBText
      Left = 32
      Top = 2
      Width = 151
      Height = 17
      Size.Values = (
        44.979166666666670000
        84.666666666666670000
        5.291666666666667000
        399.520833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'POPUST'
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
    object QRDBText4: TQRDBText
      Left = 0
      Top = 2
      Width = 29
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        5.291666666666667000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'POPUST_ID'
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
    object QRDBText5: TQRDBText
      Left = 190
      Top = 2
      Width = 25
      Height = 17
      Size.Values = (
        44.979166666666670000
        502.708333333333300000
        5.291666666666667000
        66.145833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'POPUST_ODS'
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
    object QRLabel16: TQRLabel
      Left = 220
      Top = 2
      Width = 10
      Height = 16
      Size.Values = (
        42.333333333333330000
        582.083333333333300000
        5.291666666666667000
        26.458333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = '%'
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
  object grpStoritev: TQRGroup
    Left = 38
    Top = 193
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
    Expression = 
      '(sqlPrijava_popusti.STORITEV_ID * 10) + sqlPrijava_popusti.VRSTA' +
      '_STORITVE'
    FooterBand = SkupStoritev
    Master = Owner
    ReprintOnNewPage = False
  end
  object SkupStoritev: TQRBand
    Left = 38
    Top = 219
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
    object QRDBText6: TQRDBText
      Left = 26
      Top = 1
      Width = 180
      Height = 17
      Size.Values = (
        44.979166666666670000
        68.791666666666670000
        2.645833333333333000
        476.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'STORITEV'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 216
      Top = 1
      Width = 90
      Height = 17
      Size.Values = (
        44.979166666666670000
        571.500000000000000000
        2.645833333333333000
        238.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPrijava_popusti
      DataField = 'VRSTA'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRExpr7: TQRExpr
      Left = 474
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
        2.645833333333333000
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
      Font.Style = []
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredB)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr8: TQRExpr
      Left = 556
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1471.083333333333000000
        2.645833333333333000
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
      Font.Style = []
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredN)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr9: TQRExpr
      Left = 637
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        2.645833333333333000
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
      Font.Style = []
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredPop)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr10: TQRExpr
      Left = 316
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        836.083333333333400000
        2.645833333333333000
        79.375000000000000000)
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.Koliko)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr11: TQRExpr
      Left = 348
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        920.750000000000000000
        2.645833333333333000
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
      Font.Style = []
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'AVERAGE(sqlPrijava_popusti.CenaB)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr12: TQRExpr
      Left = 412
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1090.083333333333000000
        2.645833333333333000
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
      Font.Style = []
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'AVERAGE(sqlPrijava_popusti.CenaN)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object SkupPopust: TQRBand
    Left = 38
    Top = 239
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
    object QRLabel17: TQRLabel
      Left = 10
      Top = 4
      Width = 38
      Height = 16
      Size.Values = (
        42.333333333333330000
        26.458333333333330000
        10.583333333333330000
        100.541666666666700000)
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
    object QRExpr4: TQRExpr
      Left = 474
      Top = 4
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredB)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr5: TQRExpr
      Left = 556
      Top = 4
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1471.083333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredN)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
      Left = 637
      Top = 4
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPrijava_popusti.VredPop)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlPrijava_popusti: TFDQuery
    OnCalcFields = sqlPrijava_popustiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.POPUST_ID,POPUST.NAZIV as Popust,PREMESTITEV.' +
        'POPUST_ODS,'
      
        '       STORITEV.NAZIV as Storitev,VRSTA_STORITVE.NAZIV as Vrsta,' +
        ' '
      '       PREMESTITEV.DAT_ZAC,PREMESTITEV.DAT_KON,'
      
        '       PREMESTITEV.KOLICINA,PREMESTITEV.CENA_SIT,PREMESTITEV.CEN' +
        'A_VLT,PREMESTITEV.VALUTA_ID,'
      
        '       PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,PREMES' +
        'TITEV.CENIK_AI,PREMESTITEV.OBLIKA_STORITVE'
      'from PREMESTITEV,POPUST,STORITEV,VRSTA_STORITVE'
      'where PREMESTITEV.POPUST_ID = POPUST.POPUST_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '  and PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        ' and '
      '(('#9'  ((PREMESTITEV.VRSTA_STORITVE = 3) OR '
      
        '       (PREMESTITEV.VRSTA_STORITVE > 4 and PREMESTITEV.OBLIKA_ST' +
        'ORITVE = 1))'
      '  and PREMESTITEV.DAT_KON >  :DatOd'
      '  and PREMESTITEV.DAT_ZAC <= :DatDo'
      ' )'
      'OR'
      
        '(     PREMESTITEV.VRSTA_STORITVE > 4 and PREMESTITEV.OBLIKA_STOR' +
        'ITVE = 0'
      '  and PREMESTITEV.DAT_ZAC >= :DatOd'
      '  and PREMESTITEV.DAT_ZAC <= :DatDo'
      ' ))'
      '  and PREMESTITEV.POPUST_ID <> 0'
      '  and PREMESTITEV.OBRAT_ID = :Obr'
      'order by PREMESTITEV.POPUST_ID,'
      '       PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID'
      '')
    Left = 98
    Top = 20
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        Value = 37622d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        Value = 37653d
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        Value = 37622d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        Value = 37653d
      end
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1001011
      end>
    object sqlPrijava_popustiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object sqlPrijava_popustiPOPUST: TStringField
      FieldName = 'POPUST'
      Size = 30
    end
    object sqlPrijava_popustiPOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
    end
    object sqlPrijava_popustiSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPrijava_popustiVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlPrijava_popustiDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijava_popustiDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijava_popustiKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijava_popustiCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrijava_popustiCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrijava_popustiVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrijava_popustiVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijava_popustiSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlPrijava_popustiOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlPrijava_popustiKoliko: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Koliko'
      Calculated = True
    end
    object sqlPrijava_popustiCenaB: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaB'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrijava_popustiCenaN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CenaN'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrijava_popustiVredB: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VredB'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrijava_popustiVredN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VredN'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrijava_popustiVredPop: TFloatField
      FieldKind = fkCalculated
      FieldName = 'VredPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrijava_popustiCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
    end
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
end
