object QRPeriodTaks: TQRPeriodTaks
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = tblSQL_PeriodTaks
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Arial'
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
  object QRBand1: TQRBand
    Left = 38
    Top = 38
    Width = 718
    Height = 115
    AlignToBottom = False
    TransparentBand = False
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial Narrow CE'
    Font.Style = []
    ForceNewColumn = False
    ForceNewPage = False
    ParentFont = False
    Size.Values = (
      304.270833333333300000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageHeader
    object QRLabel10: TQRLabel
      Left = 264
      Top = 38
      Width = 24
      Height = 17
      Size.Values = (
        44.979166666666670000
        698.500000000000000000
        100.541666666666700000
        63.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'Od : '
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object DatumOd: TQRLabel
      Left = 287
      Top = 38
      Width = 45
      Height = 15
      Size.Values = (
        39.687500000000000000
        759.354166666666700000
        100.541666666666700000
        119.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'DatumOd'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      OnPrint = DatumOdPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel13: TQRLabel
      Left = 352
      Top = 38
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        931.333333333333300000
        100.541666666666700000
        58.208333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'do : '
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object DatumDo: TQRLabel
      Left = 374
      Top = 38
      Width = 44
      Height = 15
      Size.Values = (
        39.687500000000000000
        989.541666666666700000
        100.541666666666700000
        116.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'DatumDo'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      OnPrint = DatumDoPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object Naslov: TQRLabel
      Left = 241
      Top = 20
      Width = 236
      Height = 19
      Size.Values = (
        50.270833333333330000
        637.645833333333300000
        52.916666666666670000
        624.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PORO'#268'ILO O TURISTI'#268'NI TAKSI'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 11
    end
    object QRLabel9: TQRLabel
      Left = 8
      Top = 64
      Width = 37
      Height = 15
      Size.Values = (
        39.687500000000000000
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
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
    object QRLabel1: TQRLabel
      Left = 36
      Top = 91
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        95.250000000000000000
        240.770833333333300000
        177.270833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv storitve'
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
    object QRLabel22: TQRLabel
      Left = 310
      Top = 91
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        820.208333333333300000
        240.770833333333300000
        100.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Procent'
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
    object QRLabel4: TQRLabel
      Left = 457
      Top = 91
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1209.145833333333000000
        240.770833333333300000
        100.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Koli'#269'ina'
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
    object QRLabel5: TQRLabel
      Left = 558
      Top = 91
      Width = 26
      Height = 15
      Size.Values = (
        39.687500000000000000
        1476.375000000000000000
        240.770833333333300000
        68.791666666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Cena'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 646
      Top = 91
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        240.770833333333300000
        97.895833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Znesek'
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
    object PageNumber: TQRSysData
      Left = 647
      Top = 4
      Width = 71
      Height = 15
      Size.Values = (
        39.687500000000000000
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Text = 'Stran: '
      Transparent = False
      ExportAs = exptText
      FontSize = 8
    end
    object QRShape1: TQRShape
      Left = 8
      Top = 112
      Width = 700
      Height = 1
      Size.Values = (
        2.645833333333333000
        21.166666666666670000
        296.333333333333300000
        1852.083333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
  end
  object QRGroup1: TQRGroup
    Left = 38
    Top = 153
    Width = 718
    Height = 17
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      44.979166666666670000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'tblSQL_PeriodTaks.DOMACI_TUJ'
    FooterBand = QRBand3
    Master = Owner
    ReprintOnNewPage = False
    object labelGosti: TQRLabel
      Left = 11
      Top = 1
      Width = 83
      Height = 17
      Size.Values = (
        44.979166666666670000
        29.104166666666670000
        2.645833333333333000
        219.604166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Doma'#269'i gosti'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = labelGostiPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 10
    end
  end
  object QRBand3: TQRBand
    Left = 38
    Top = 191
    Width = 718
    Height = 27
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      71.437500000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRExpr1: TQRExpr
      Left = 426
      Top = 4
      Width = 66
      Height = 17
      Size.Values = (
        44.979166666666670000
        1127.125000000000000000
        10.583333333333330000
        174.625000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(tblSQL_PeriodTaks.KOLICINA)'
      Mask = '##,###,##0'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 10
    end
    object QRExpr2: TQRExpr
      Left = 612
      Top = 4
      Width = 73
      Height = 17
      Size.Values = (
        44.979166666666670000
        1619.250000000000000000
        10.583333333333330000
        193.145833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(tblSQL_PeriodTaks.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 10
    end
  end
  object QRBand4: TQRBand
    Left = 38
    Top = 242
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
    BandType = rbPageFooter
    object QRDateTime: TQRSysData
      Left = 622
      Top = 4
      Width = 96
      Height = 15
      Size.Values = (
        39.687500000000000000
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Text = 'Tiskano '
      Transparent = False
      ExportAs = exptText
      FontSize = 8
    end
  end
  object QRBand2: TQRBand
    Left = 38
    Top = 170
    Width = 718
    Height = 21
    AlignToBottom = False
    TransparentBand = False
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial Narrow CE'
    Font.Style = []
    ForceNewColumn = False
    ForceNewPage = False
    ParentFont = False
    Size.Values = (
      55.562500000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRDBText2: TQRDBText
      Left = 35
      Top = 2
      Width = 34
      Height = 18
      Size.Values = (
        47.625000000000000000
        92.604166666666670000
        5.291666666666667000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = tblSQL_PeriodTaks
      DataField = 'NAZIV'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 9
    end
    object QRDBText1: TQRDBText
      Left = 289
      Top = 2
      Width = 82
      Height = 18
      Size.Values = (
        47.625000000000000000
        764.645833333333300000
        5.291666666666667000
        216.958333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      Color = clWhite
      DataSet = tblSQL_PeriodTaks
      DataField = 'DAVEK_PROC'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 9
    end
    object QRDBText3: TQRDBText
      Left = 435
      Top = 2
      Width = 56
      Height = 18
      Size.Values = (
        47.625000000000000000
        1150.937500000000000000
        5.291666666666667000
        148.166666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      Color = clWhite
      DataSet = tblSQL_PeriodTaks
      DataField = 'KOLICINA'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 9
    end
    object QRDBText4: TQRDBText
      Left = 553
      Top = 2
      Width = 31
      Height = 18
      Size.Values = (
        47.625000000000000000
        1463.145833333333000000
        5.291666666666667000
        82.020833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      Color = clWhite
      DataSet = tblSQL_PeriodTaks
      DataField = 'Cena'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 9
    end
    object QRDBText5: TQRDBText
      Left = 635
      Top = 2
      Width = 49
      Height = 18
      Size.Values = (
        47.625000000000000000
        1680.104166666667000000
        5.291666666666667000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      Color = clWhite
      DataSet = tblSQL_PeriodTaks
      DataField = 'ZNESEK'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 9
    end
  end
  object QRBand5: TQRBand
    Left = 38
    Top = 218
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
    object QRExpr3: TQRExpr
      Left = 423
      Top = 4
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1119.187500000000000000
        10.583333333333330000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(tblSQL_PeriodTaks.KOLICINA)'
      Mask = '##,###,##0'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 10
    end
    object QRExpr4: TQRExpr
      Left = 613
      Top = 4
      Width = 72
      Height = 17
      Size.Values = (
        44.979166666666670000
        1621.895833333333000000
        10.583333333333330000
        190.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(tblSQL_PeriodTaks.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 10
    end
    object QRLabel2: TQRLabel
      Left = 12
      Top = 3
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        31.750000000000000000
        7.937500000000000000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupaj:'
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
  object tblSQL_PeriodTaks: TFDQuery
    OnCalcFields = tblSQL_PeriodTaksCalcFields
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
      '      ( SINT_STORITVE.DATUM <= :DATUMDO ) AND'
      '      ( SINT_STORITVE.STORITEV_ID <> :ZAVAROVANJE ) AND'
      '      ( SINT_STORITVE.VRSTA_STORITVE = 4 )'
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
    Left = 112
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
      end
      item
        Name = 'ZAVAROVANJE'
        DataType = ftInteger
        Value = 0
      end>
    object tblSQL_PeriodTaksVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object tblSQL_PeriodTaksDOMACI_TUJ: TFloatField
      FieldName = 'DOMACI_TUJ'
    end
    object tblSQL_PeriodTaksSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object tblSQL_PeriodTaksNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object tblSQL_PeriodTaksKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0'
    end
    object tblSQL_PeriodTaksZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object tblSQL_PeriodTaksOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object tblSQL_PeriodTaksCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblSQL_PeriodTaksDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object tblSQL_PeriodTaksOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblSQL_PeriodTaksDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sqlTT_krit: TFDQuery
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
      '      ( SINT_STORITVE.DATUM <= :DATUMDO ) AND'
      
        '      (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) ) AND'
      
        '      SINT_STORITVE.VRSTA_STORITVE * 1000000 + SINT_STORITVE.STO' +
        'RITEV_ID in ('
      
        '        select STORITEV.VRSTA_STORITVE * 1000000 + STORITEV.STOR' +
        'ITEV_ID from STORITEV'
      '        where STORITEV.KRITERIJ_ID_1 in ('
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4'
      '          minus'
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4 AND STORITEV_ID=:ZAVAROVANJE)'
      '        )'
      'GROUP BY'
      '      SINT_STORITVE.VRSTA_STORITVE ,'
      '      SINT_STORITVE.DOMACI_TUJ,'
      '      SINT_STORITVE.STORITEV_ID ,'
      '      STORITEV.NAZIV ,'
      '      SINT_STORITVE.DAVEK_PROC ,'
      '      SINT_STORITVE.OBRAT_ID'
      'ORDER BY'
      '      SINT_STORITVE.DOMACI_TUJ, SINT_STORITVE.VRSTA_STORITVE,'
      '      SINT_STORITVE.STORITEV_ID, SINT_STORITVE.DAVEK_PROC')
    Left = 208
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
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'ZAVAROVANJE'
        DataType = ftInteger
        Value = 0
      end>
  end
  object sqlTT_Racuni: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUN_STORITVE.VRSTA_STORITVE ,'
      
        '       decode(nvl(GOST.DRZAVA_ID,1), 1,0, 705,0, 1) as DOMACI_TU' +
        'J,'
      '       RACUN_STORITVE.STORITEV_ID ,'
      '       STORITEV.NAZIV ,'
      '       RACUN_STORITVE.DAVEK_PROC ,'
      '       sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '       sum(RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) as' +
        ' Znesek,'
      '       RACUN_STORITVE.OBRAT_ID'
      'FROM RACUNI,'
      
        '     RACUN_STORITVE left outer join STORITEV on RACUN_STORITVE.V' +
        'RSTA_STORITVE = STORITEV.VRSTA_STORITVE AND'
      
        '                                                RACUN_STORITVE.S' +
        'TORITEV_ID = STORITEV.STORITEV_ID'
      
        '                    left outer join PRIJAVA on RACUN_STORITVE.PR' +
        'IJAVA_ID = PRIJAVA.PRIJAVA_ID'
      
        '                    left outer join GOST on PRIJAVA.GOST_ID = GO' +
        'ST.GOST_ID'
      '   , OBRACUN'
      'WHERE RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.OBRAT_ID = :OBRAT AND'
      
        '      RACUNI.DATUM_RACUNA between OBRACUN.DATUM_URA_OD and OBRAC' +
        'UN.DATUM_URA_DO and'
      '      RACUNI.STATUS between 1 and 2 and'
      '      OBRACUN.OBRAT_ID = :OBRAT AND'
      '      OBRACUN.DATUM >= :DATUMOD AND'
      '      OBRACUN.DATUM <= :DATUMDO AND'
      
        '      (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) ) AND'
      
        '      RACUN_STORITVE.VRSTA_STORITVE * 1000000 + RACUN_STORITVE.S' +
        'TORITEV_ID in ('
      
        '        select STORITEV.VRSTA_STORITVE * 1000000 + STORITEV.STOR' +
        'ITEV_ID from STORITEV'
      '        where STORITEV.KRITERIJ_ID_1 in ('
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4'
      '          minus'
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4 AND STORITEV_ID=:ZAVAROVANJE)'
      '        )'
      'GROUP BY'
      '      RACUN_STORITVE.VRSTA_STORITVE ,'
      '      decode(nvl(GOST.DRZAVA_ID,1), 1,0, 705,0, 1),'
      '      RACUN_STORITVE.STORITEV_ID ,'
      '      STORITEV.NAZIV ,'
      '      RACUN_STORITVE.DAVEK_PROC ,'
      '      RACUN_STORITVE.OBRAT_ID'
      'ORDER BY'
      '      DOMACI_TUJ, VRSTA_STORITVE,'
      '      STORITEV_ID, DAVEK_PROC'
      '')
    Left = 282
    Top = 8
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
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
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'ZAVAROVANJE'
        DataType = ftInteger
        Value = 0
      end>
  end
  object sqlTT_PS: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT PLACANE_STOR.VRSTA_STORITVE ,'
      
        '       decode(PLACANE_STOR.DRZAVA_ID, 1,0, 705,0, 1) as DOMACI_T' +
        'UJ,'
      '       PLACANE_STOR.STORITEV_ID ,'
      '       STORITEV.NAZIV ,'
      '       PLACANE_STOR.DAVEK as DAVEK_PROC,'
      '       sum(PLACANE_STOR.KOLICINA) as Kolicina,'
      '       sum(PLACANE_STOR.ZNESEK) as Znesek,'
      '       PLACANE_STOR.OBRAT_ID'
      'FROM PLACANE_STOR , STORITEV'
      
        'WHERE PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) A' +
        'ND'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      '      PLACANE_STOR.OBRAT_ID =:OBRAT AND'
      '      PLACANE_STOR.DATUM >=:DATUMOD AND'
      '      PLACANE_STOR.DATUM <= :DATUMDO AND'
      
        '      (STORITEV.KRITERIJ_ID_1 in (:KRITERIJ_replace) or 0 in (:K' +
        'RITERIJ_replace) ) AND'
      
        '      PLACANE_STOR.VRSTA_STORITVE * 1000000 + PLACANE_STOR.STORI' +
        'TEV_ID in ('
      
        '        select STORITEV.VRSTA_STORITVE * 1000000 + STORITEV.STOR' +
        'ITEV_ID from STORITEV'
      '        where STORITEV.KRITERIJ_ID_1 in ('
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4'
      '          minus'
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4 AND STORITEV_ID=:ZAVAROVANJE)'
      '        )'
      'GROUP BY'
      '      PLACANE_STOR.VRSTA_STORITVE,'
      '      decode(PLACANE_STOR.DRZAVA_ID, 1,0, 705,0, 1),'
      '      PLACANE_STOR.STORITEV_ID,'
      '      STORITEV.NAZIV,'
      '      PLACANE_STOR.DAVEK,'
      '      PLACANE_STOR.OBRAT_ID'
      'ORDER BY'
      '      DOMACI_TUJ, PLACANE_STOR.VRSTA_STORITVE,'
      '      PLACANE_STOR.STORITEV_ID, PLACANE_STOR.DAVEK')
    Left = 360
    Top = 10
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
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'KRITERIJ_replace'
      end
      item
        Name = 'ZAVAROVANJE'
        DataType = ftInteger
        Value = 0
      end>
  end
  object sqlTT_kritMS: TFDQuery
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
      
        'WHERE ( SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE )' +
        ' AND'
      '      ( SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID ) AND'
      '      ( SINT_STORITVE.OBRAT_ID =:OBRAT ) AND'
      '      ( SINT_STORITVE.DATUM >=:DATUMOD ) AND'
      '      ( SINT_STORITVE.DATUM <= :DATUMDO ) AND'
      
        '      SINT_STORITVE.VRSTA_STORITVE * 1000000 + SINT_STORITVE.STO' +
        'RITEV_ID in ('
      
        '        select STORITEV.VRSTA_STORITVE * 1000000 + STORITEV.STOR' +
        'ITEV_ID from STORITEV'
      '        where STORITEV.KRITERIJ_ID_1 in ('
      
        '          select distinct STORITEV.KRITERIJ_ID_1 from STORITEV w' +
        'here STORITEV.VRSTA_STORITVE=4 AND STORITEV_ID not in (ZAVAROVAN' +
        'JE)'
      '        ) )'
      'GROUP BY'
      '      SINT_STORITVE.VRSTA_STORITVE ,'
      '      SINT_STORITVE.DOMACI_TUJ,'
      '      SINT_STORITVE.STORITEV_ID ,'
      '      STORITEV.NAZIV ,'
      '      SINT_STORITVE.DAVEK_PROC ,'
      '      SINT_STORITVE.OBRAT_ID'
      'ORDER BY'
      '      SINT_STORITVE.DOMACI_TUJ, SINT_STORITVE.VRSTA_STORITVE,'
      '      SINT_STORITVE.STORITEV_ID, SINT_STORITVE.DAVEK_PROC')
    Left = 440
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
  end
  object sqlTT_Racuni_old: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select * from ('
      'SELECT RACUN_STORITVE.VRSTA_STORITVE ,'
      '       decode(nvl(GOST.TIP_GOST,'#39'D'#39'),'#39'D'#39',0,1) as DOMACI_TUJ,'
      '       RACUN_STORITVE.STORITEV_ID ,'
      '       STORITEV.NAZIV ,'
      '       RACUN_STORITVE.DAVEK_PROC ,'
      '       sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '       sum(RACUN_STORITVE.KOLICINA * RACUN_STORITVE.CENA_SIT) as' +
        ' Znesek,'
      '       RACUN_STORITVE.OBRAT_ID'
      'FROM RACUNI, RACUN_STORITVE, STORITEV, GOST'
      'WHERE RACUNI.RACUN_ID=RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP=RACUN_STORITVE.RACUN_ZAP and'
      
        '      RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+)' +
        ' AND'
      '      RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) AND'
      '      RACUNI.OBRAT_ID = :OBRAT AND'
      '      RACUNI.DATUM_RACUNA >= :DATUMOD AND'
      '      RACUNI.DATUM_RACUNA <= :DATUMDO AND'
      '      RACUNI.STATUS between 1 and 2'
      'GROUP BY'
      '      RACUN_STORITVE.VRSTA_STORITVE ,'
      '      decode(nvl(GOST.TIP_GOST,'#39'D'#39'),'#39'D'#39',0,1),'
      '      RACUN_STORITVE.STORITEV_ID ,'
      '      STORITEV.NAZIV ,'
      '      RACUN_STORITVE.DAVEK_PROC ,'
      '      RACUN_STORITVE.OBRAT_ID'
      ')R,'
      
        '(select STORITEV.VRSTA_STORITVE,STORITEV.STORITEV_ID from STORIT' +
        'EV where STORITEV.KRITERIJ_ID_1 in ('
      
        '        select distinct STORITEV.KRITERIJ_ID_1 from STORITEV whe' +
        're STORITEV.VRSTA_STORITVE=4'
      '        minus'
      
        '        select distinct STORITEV.KRITERIJ_ID_1 from STORITEV whe' +
        're STORITEV.VRSTA_STORITVE=4 AND STORITEV_ID=:ZAVAROVANJE'
      '        )'
      ') S'
      'where'
      '  R.VRSTA_STORITVE = S.VRSTA_STORITVE and'
      '  R.STORITEV_ID = S.STORITEV_ID'
      'ORDER BY'
      '      R.DOMACI_TUJ, R.VRSTA_STORITVE, '
      '      R.STORITEV_ID, R.DAVEK_PROC')
    Left = 536
    Top = 10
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
      end
      item
        Name = 'ZAVAROVANJE'
        DataType = ftInteger
        Value = 0
      end>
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
