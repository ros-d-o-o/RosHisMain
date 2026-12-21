object QR_Racuni_popusti_skupine: TQR_Racuni_popusti_skupine
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlRacuni_popusti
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
    Top = 199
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
    BandType = rbDetail
    object QRDBText1: TQRDBText
      Left = 238
      Top = 1
      Width = 201
      Height = 17
      Size.Values = (
        44.979166666666700000
        629.708333333333000000
        2.645833333333330000
        531.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NAZIV_POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText2: TQRDBText
      Left = 440
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        1164.166666666670000000
        2.645833333333330000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROC_POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText3: TQRDBText
      Left = 474
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666700000
        1254.125000000000000000
        2.645833333333330000
        211.666666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'VR_PROC_POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 554
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1465.791666666667000000
        2.645833333333333000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText11: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'Skup_pop'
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
    Top = 303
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
      FontSize = 10
    end
    object Naslov: TQRLabel
      Left = 254
      Top = 22
      Width = 256
      Height = 20
      Size.Values = (
        52.916666666666670000
        672.041666666666700000
        58.208333333333330000
        677.333333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREGLED RA'#268'UNOV S POPUSTI'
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
    object QRLabel2: TQRLabel
      Left = 2
      Top = 88
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        5.291666666666667000
        232.833333333333300000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Pla'#269'nik'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 645
      Top = 88
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1706.562500000000000000
        232.833333333333300000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Znesek ra'#269'unov'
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
        10.583333333333300000
        -5.291666666666670000
        328.083333333333000000
        1899.708333333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel3: TQRLabel
      Left = 560
      Top = 104
      Width = 87
      Height = 17
      Size.Values = (
        44.979166666666670000
        1481.666666666667000000
        275.166666666666700000
        230.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zneskovni popust'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 242
      Top = 104
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        640.291666666666700000
        275.166666666666700000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv popusta'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel7: TQRLabel
      Left = 265
      Top = 88
      Width = 39
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        232.833333333333300000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupina'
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
    object QRLabel11: TQRLabel
      Left = 440
      Top = 104
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        275.166666666666700000
        100.541666666666700000)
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
    object QRLabel12: TQRLabel
      Left = 492
      Top = 104
      Width = 74
      Height = 17
      Size.Values = (
        44.979166666666670000
        1301.750000000000000000
        275.166666666666700000
        195.791666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrednost proc.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel15: TQRLabel
      Left = 648
      Top = 104
      Width = 79
      Height = 17
      Size.Values = (
        44.979166666666670000
        1714.500000000000000000
        275.166666666666700000
        209.020833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Znesek popusta'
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
    Top = 263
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
        10.583333333333300000
        0.000000000000000000
        13.229166666666700000
        1899.708333333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel14: TQRLabel
      Left = 10
      Top = 12
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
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
    object QRExpr1: TQRExpr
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
      Master = Owner
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.VR_PROC_POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 554
      Top = 12
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1465.791666666667000000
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
      Master = Owner
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.ZNESEK_POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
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
      Master = Owner
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.Skup_pop)'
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
    Height = 30
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      79.375000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlRacuni_popusti.SKUPINA_ID + sqlRacuni_popusti.PLACNIK_ID'
    FooterBand = QRBand2
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText19: TQRDBText
      Left = 0
      Top = 9
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666700000
        0.000000000000000000
        23.812500000000000000
        108.479166666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PLACNIK_ID'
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
    object QRDBText20: TQRDBText
      Left = 60
      Top = 9
      Width = 180
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        23.812500000000000000
        476.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NAZIV_PLACIKA'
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
    object QRDBText21: TQRDBText
      Left = 265
      Top = 9
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        23.812500000000000000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'SKUPINA_ID'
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
    object QRDBText22: TQRDBText
      Left = 325
      Top = 9
      Width = 180
      Height = 17
      Size.Values = (
        44.979166666666670000
        859.895833333333300000
        23.812500000000000000
        476.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NAZIV_SKUPINE'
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
    object QRDBText29: TQRDBText
      Left = 637
      Top = 9
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666700000
        1685.395833333330000000
        23.812500000000000000
        211.666666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_RACUNA'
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
    Top = 223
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
    object QRShape4: TQRShape
      Left = 238
      Top = 2
      Width = 480
      Height = 3
      Size.Values = (
        7.937500000000000000
        629.708333333333300000
        5.291666666666667000
        1270.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr4: TQRExpr
      Left = 474
      Top = 5
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
        13.229166666666670000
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
      Master = Owner
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.VR_PROC_POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr5: TQRExpr
      Left = 554
      Top = 5
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1465.791666666667000000
        13.229166666666670000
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
      Expression = 'SUM(sqlRacuni_popusti.ZNESEK_POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
      Left = 637
      Top = 5
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        13.229166666666670000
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
      Expression = 'SUM(sqlRacuni_popusti.Skup_pop)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlRacuni_popusti: TFDQuery
    OnCalcFields = sqlRacuni_popustiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT R.SKUPINA_ID, R.NAZIV_SKUPINE,'
      '       R.PLACNIK_ID, R.NAZIV_PLACIKA,'
      '       SUM(R.ZNESEK_RACUNA)AS ZNESEK_RACUNA,'
      '       R.POPUST_ID, POPUST.NAZIV NAZIV_POPUST,'
      '       R.PROC_POPUST,'
      '       SUM(R.VR_PROC_POPUST) VR_PROC_POPUST,'
      '       SUM(R.ZNESEK_POPUST) ZNESEK_POPUST'
      'FROM ('
      'select RACUNI.RACUN_ID,RACUNI.RACUN_ZAP,'
      '       RACUNI.SKUPINA_ID, SKUPINA.NAZIV NAZIV_SKUPINE,'
      
        '       RACUNI.PARTNER_ID PLACNIK_ID, PLACNIK.NAZIV NAZIV_PLACIKA' +
        ','
      
        '       trunc(RACUNI.DATUM_RACUNA) as DATUM, RACUNI.GOST_ID, RACU' +
        'NI.PRIJAVA_ID, RACUNI.PROSTOR_ID,'
      
        '       CASE WHEN ID.ID = 1 AND NVL(RACUNI.POPUST_ID_1,0)<>0 THEN' +
        ' RACUNI.ZNESEK_RACUNA'
      
        '            WHEN ID.ID = 2 AND NVL(RACUNI.POPUST_ID_1,0)=0 AND N' +
        'VL(RACUNI.POPUST_ID_2,0)<>0 THEN RACUNI.ZNESEK_RACUNA'
      
        '            WHEN ID.ID = 3 AND NVL(RACUNI.POPUST_ID_1,0)=0 AND N' +
        'VL(RACUNI.POPUST_ID_2,0)=0 AND NVL(RACUNI.POPUST_ID_3,0)<>0 THEN' +
        ' RACUNI.ZNESEK_RACUNA'
      
        '            WHEN ID.ID = 4 AND NVL(RACUNI.POPUST_ID_1,0)=0 AND N' +
        'VL(RACUNI.POPUST_ID_2,0)=0 AND NVL(RACUNI.POPUST_ID_3,0)=0 AND N' +
        'VL(RACUNI.POPUST_ID_4,0)<>0 THEN RACUNI.ZNESEK_RACUNA'
      '       ELSE 0 END ZNESEK_RACUNA,'
      
        '       DECODE(ID.ID,1,RACUNI.POPUST_ID_1,2,RACUNI.POPUST_ID_2,3,' +
        'RACUNI.POPUST_ID_3,4,RACUNI.POPUST_ID_4) AS POPUST_ID,'
      
        '       DECODE(ID.ID,1,nvl(RACUNI.PROC_POPUST_1,0),2,nvl(RACUNI.P' +
        'ROC_POPUST_2,0),3,nvl(RACUNI.PROC_POPUST_3,0),4,nvl(RACUNI.PROC_' +
        'POPUST_4,0)) as PROC_POPUST,'
      
        '       DECODE(ID.ID,1,nvl(RACUNI.VR_PROC_POPUST_1,0),2,nvl(RACUN' +
        'I.VR_PROC_POPUST_2,0),3,nvl(RACUNI.VR_PROC_POPUST_3,0),4,nvl(RAC' +
        'UNI.VR_PROC_POPUST_4,0)) as VR_PROC_POPUST,'
      
        '       DECODE(ID.ID,1,nvl(RACUNI.ZNESEK_POPUST_1,0),2,nvl(RACUNI' +
        '.ZNESEK_POPUST_2,0),3,nvl(RACUNI.ZNESEK_POPUST_3,0),4,nvl(RACUNI' +
        '.ZNESEK_POPUST_4,0)) as ZNESEK_POPUST'
      'from RACUNI, PARTNER SKUPINA, PARTNER PLACNIK,'
      #9' (SELECT 1 AS ID FROM DUAL UNION'
      #9'  SELECT 2 AS ID FROM DUAL UNION'
      #9'  SELECT 3 AS ID FROM DUAL UNION'
      #9'  SELECT 4 AS ID FROM DUAL) ID'
      
        'where (nvl(VR_PROC_POPUST_1,0)<>0 OR nvl(ZNESEK_POPUST_1,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_2,0)<>0 OR nvl(ZNESEK_POPUST_2,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_3,0)<>0 OR nvl(ZNESEK_POPUST_3,0)<>0 O' +
        'R'
      '       nvl(VR_PROC_POPUST_4,0)<>0 OR nvl(ZNESEK_POPUST_4,0)<>0 )'
      '  and RACUNI.SKUPINA_ID = SKUPINA.PARTNER_ID(+)'
      '  and RACUNI.PARTNER_ID = PLACNIK.PARTNER_ID(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID = :Obr'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      ') R, POPUST'
      'WHERE R.POPUST_ID = POPUST.POPUST_ID(+)'
      '  AND NVL(R.POPUST_ID,0) <> 0'
      'GROUP BY R.SKUPINA_ID, R.NAZIV_SKUPINE,'
      '       R.PLACNIK_ID, R.NAZIV_PLACIKA,'
      '       R.POPUST_ID, POPUST.NAZIV,'
      '       R.PROC_POPUST'
      'ORDER BY R.PLACNIK_ID, R.SKUPINA_ID '
      '')
    Left = 98
    Top = 20
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 111001
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        Value = 40725d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        Value = 40878d
      end>
    object sqlRacuni_popustiSKUPINA_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'SKUPINA_ID'
    end
    object sqlRacuni_popustiNAZIV_SKUPINE: TStringField
      FieldName = 'NAZIV_SKUPINE'
      Size = 80
    end
    object sqlRacuni_popustiPLACNIK_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'PLACNIK_ID'
    end
    object sqlRacuni_popustiNAZIV_PLACIKA: TStringField
      FieldName = 'NAZIV_PLACIKA'
      Size = 80
    end
    object sqlRacuni_popustiZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiPOPUST_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'POPUST_ID'
    end
    object sqlRacuni_popustiNAZIV_POPUST: TStringField
      FieldName = 'NAZIV_POPUST'
      Size = 30
    end
    object sqlRacuni_popustiPROC_POPUST: TFloatField
      FieldName = 'PROC_POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiVR_PROC_POPUST: TFloatField
      FieldName = 'VR_PROC_POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiZNESEK_POPUST: TFloatField
      FieldName = 'ZNESEK_POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiSkup_pop: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skup_pop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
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
