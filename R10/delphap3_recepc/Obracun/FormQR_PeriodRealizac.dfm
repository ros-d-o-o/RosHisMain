object QR_PeriodRealizac: TQR_PeriodRealizac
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
    Top = 213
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
      Left = 0
      Top = 4
      Width = 163
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        10.583333333333330000
        431.270833333333400000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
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
    object QRDBText11: TQRDBText
      Left = 220
      Top = 2
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        582.083333333333200000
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
    object QRDBText3: TQRDBText
      Left = 247
      Top = 2
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        653.520833333333200000
        5.291666666666667000
        105.833333333333300000)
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
      Left = 287
      Top = 2
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        759.354166666666800000
        5.291666666666667000
        132.291666666666700000)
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
      Left = 338
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666800000
        5.291666666666667000
        198.437500000000000000)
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
      Left = 566
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1497.541666666667000000
        5.291666666666667000
        198.437500000000000000)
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
      Left = 642
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1698.625000000000000000
        5.291666666666667000
        198.437500000000000000)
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
    object QRDBText6: TQRDBText
      Left = 169
      Top = 2
      Width = 51
      Height = 17
      Size.Values = (
        44.979166666666670000
        447.145833333333300000
        5.291666666666667000
        134.937500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
      DataField = 'STR_MESTO_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 414
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1095.375000000000000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
      DataField = 'POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 490
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1296.458333333333000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPeriodReal
      DataField = 'Promet'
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
    Top = 353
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
      Left = 252
      Top = 26
      Width = 155
      Height = 17
      Size.Values = (
        44.979166666666670000
        666.750000000000000000
        68.791666666666680000
        410.104166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PERIODNA REALIZACIJA'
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
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        190.500000000000000000
        97.895833333333320000)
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
      Width = 70
      Height = 16
      Size.Values = (
        42.333333333333340000
        158.750000000000000000
        193.145833333333300000
        185.208333333333300000)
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
      Left = 224
      Top = 46
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
        592.666666666666800000
        121.708333333333300000
        113.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'od dne : '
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
    object Datum_od: TQRLabel
      Left = 276
      Top = 46
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        730.250000000000000000
        121.708333333333300000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Datum_od'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      OnPrint = Datum_odPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel12: TQRLabel
      Left = 348
      Top = 46
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
        920.750000000000000000
        121.708333333333300000
        113.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'do dne : '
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
    object Datum_do: TQRLabel
      Left = 400
      Top = 46
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        1058.333333333333000000
        121.708333333333300000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Datum_do'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      OnPrint = Datum_doPrint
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
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333340000
        283.104166666666700000
        177.270833333333300000)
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
    object QRLabel22: TQRLabel
      Left = 220
      Top = 107
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        582.083333333333400000
        283.104166666666700000
        68.791666666666680000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Proc.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 247
      Top = 107
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        653.520833333333400000
        283.104166666666700000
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
    object QRLabel5: TQRLabel
      Left = 311
      Top = 107
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        822.854166666666800000
        283.104166666666700000
        68.791666666666680000)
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
      Left = 380
      Top = 107
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1005.416666666667000000
        283.104166666666700000
        97.895833333333320000)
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
      Left = 607
      Top = 107
      Width = 39
      Height = 17
      Size.Values = (
        44.979166666666670000
        1606.020833333333000000
        283.104166666666700000
        103.187500000000000000)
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
      Left = 688
      Top = 107
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        1820.333333333333000000
        283.104166666666700000
        82.020833333333340000)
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
    object QRLabel6: TQRLabel
      Left = 169
      Top = 107
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        447.145833333333400000
        283.104166666666700000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Str. mesto'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel19: TQRLabel
      Left = 456
      Top = 107
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1206.500000000000000000
        283.104166666666700000
        89.958333333333320000)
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
      Top = 107
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1407.583333333333000000
        283.104166666666700000
        89.958333333333320000)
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
  end
  object QRBand1: TQRBand
    Left = 38
    Top = 313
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
      Left = 1
      Top = 11
      Width = 43
      Height = 16
      Size.Values = (
        42.333333333333340000
        2.645833333333333000
        29.104166666666670000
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
    object Sk_stor: TQRExpr
      Left = 338
      Top = 11
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666800000
        29.104166666666670000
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
      Left = 566
      Top = 11
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1497.541666666667000000
        29.104166666666670000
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
      Left = 642
      Top = 11
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1698.625000000000000000
        29.104166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Davek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr13: TQRExpr
      Left = 414
      Top = 11
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1095.375000000000000000
        29.104166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr14: TQRExpr
      Left = 490
      Top = 11
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1296.458333333333000000
        29.104166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Promet)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object Group_Obrat: TQRGroup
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
    Expression = 'sqlPeriodReal.OBRAT_ID'
    FooterBand = SkupajObrat
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText5: TQRDBText
      Left = 1
      Top = 2
      Width = 79
      Height = 16
      Size.Values = (
        42.333333333333340000
        2.645833333333333000
        5.291666666666667000
        209.020833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlPeriodReal
      DataField = 'NAZIVOBRATA'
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
  object SkupajObrat: TQRBand
    Left = 38
    Top = 273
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
    object QRLabel8: TQRLabel
      Left = 1
      Top = 3
      Width = 21
      Height = 16
      Size.Values = (
        42.333333333333340000
        2.645833333333333000
        7.937500000000000000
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
    object QRExpr2: TQRExpr
      Left = 338
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666800000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
      Left = 566
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1497.541666666667000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Osnova)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr4: TQRExpr
      Left = 642
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Davek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr11: TQRExpr
      Left = 414
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr12: TQRExpr
      Left = 490
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1296.458333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Promet)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object Group_kat: TQRGroup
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
    Expression = 'sqlPeriodReal.KATEGORIJA_ID'
    FooterBand = SkupajKat
    Master = Owner
    ReprintOnNewPage = False
    object QRLabel10: TQRLabel
      Left = 2
      Top = 2
      Width = 88
      Height = 16
      Size.Values = (
        42.333333333333340000
        5.291666666666667000
        5.291666666666667000
        232.833333333333400000)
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
      OnPrint = QRLabel10Print
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object SkupajKat: TQRBand
    Left = 38
    Top = 233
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
    object QRLabel11: TQRLabel
      Left = 2
      Top = 3
      Width = 13
      Height = 16
      Size.Values = (
        42.333333333333340000
        5.291666666666667000
        7.937500000000000000
        34.395833333333340000)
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
    object QRExpr1: TQRExpr
      Left = 338
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666800000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr7: TQRExpr
      Left = 566
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1497.541666666667000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Osnova)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr8: TQRExpr
      Left = 642
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Davek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr9: TQRExpr
      Left = 414
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr10: TQRExpr
      Left = 490
      Top = 3
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1296.458333333333000000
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
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlPeriodReal.Promet)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlPeriodReal: TFDQuery
    OnCalcFields = sqlPeriodRealCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      '       SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       decode(STORITEV_KRITERIJ.STR_MESTO_ID,null,STR_MESTO.KNJI' +
        'G_SIFRA,STORITEV_KRITERIJ.STR_MESTO_ID) as STR_MESTO_ID,'
      '       SINT_STORITVE.DAVEK_PROC ,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as POPUST'
      'FROM SINT_STORITVE , STORITEV, STORITEV_KRITERIJ, STR_MESTO'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.OBRAT_ID >= :OBRATOD and'
      '      SINT_STORITVE.OBRAT_ID <= :OBRATDO and'
      '      SINT_STORITVE.DATUM >=:DATUMOD and'
      '      SINT_STORITVE.DATUM <=:DATUMDO'
      'GROUP BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,SINT_STORITVE.KATEG' +
        'ORIJA_ID,'
      '      STORITEV_KRITERIJ.STR_MESTO_ID,STR_MESTO.KNJIG_SIFRA,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID,'
      '      STORITEV_KRITERIJ.NAZIV,'
      '      SINT_STORITVE.DAVEK_PROC ,'
      '      SINT_STORITVE.OBRAT_ID'
      'ORDER BY'
      
        '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,SINT_STORITVE.KATEG' +
        'ORIJA_ID,'
      
        '      STORITEV_KRITERIJ.KRITERIJ_ID,STORITEV_KRITERIJ.NAZIV,SINT' +
        '_STORITVE.DAVEK_PROC'
      '')
    Left = 212
    Top = 10
    ParamData = <
      item
        Name = 'OBRATOD'
        DataType = ftInteger
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end>
    object sqlPeriodRealNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPeriodRealKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlPeriodRealDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sqlPeriodRealKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPeriodRealZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPeriodRealPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPeriodRealOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPeriodRealNAZIVOBRATA: TStringField
      FieldName = 'NAZIVOBRATA'
      Size = 30
    end
    object sqlPeriodRealSTR_MESTO_ID: TStringField
      FieldName = 'STR_MESTO_ID'
      Size = 40
    end
    object sqlPeriodRealCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealOsnova: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Osnova'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealPromet: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Promet'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPeriodRealDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sqlPR_obrat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, NazivObrata, KATEGORIJA_ID, NAZIV, STR_MESTO_ID' +
        ', DAVEK_PROC,'
      
        '       sum(Kolicina) as Kolicina, sum(Znesek) as Znesek, sum(Pop' +
        'ust) Popust'
      'from ('
      'SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       1.0 as KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STOR' +
        'ITEV_KRITERIJ.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.' +
        'KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MEST' +
        'O_ID,'
      '       SINT_STORITVE.DAVEK_PROC ,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as POPUST'
      'FROM STR_MESTO, SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      '      SINT_STORITVE.OBRAT_ID >= :OBRATOD and'
      '      SINT_STORITVE.OBRAT_ID <= :OBRATDO and'
      '      SINT_STORITVE.DATUM >=:DATUMOD and'
      '      SINT_STORITVE.DATUM <=:DATUMDO'
      'GROUP BY'
      '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '      decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.K' +
        'NJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),'
      '      SINT_STORITVE.DAVEK_PROC'
      'union all'
      'select PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       1.0 as KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STOR' +
        'ITEV_KRITERIJ.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.' +
        'KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MEST' +
        'O_ID,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 as KOLICINA,'
      '       0.0 as ZNESEK,'
      '       sum(PLACANE_STOR.POPUST) as POPUST'
      'from STR_MESTO, PLACANE_STOR, STORITEV, STORITEV_KRITERIJ '
      'where PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.OBRAT_ID >= :OBRATOD and'
      '      PLACANE_STOR.OBRAT_ID <= :OBRATDO and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'group by PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '         decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MEST' +
        'O.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),'
      '         PLACANE_STOR.DAVEK'
      ')'
      
        'group by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, NAZI' +
        'V, STR_MESTO_ID, DAVEK_PROC'
      
        'order by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, STR_' +
        'MESTO_ID, DAVEK_PROC'
      '')
    Left = 288
    Top = 10
    ParamData = <
      item
        Name = 'DaNe'
        DataType = ftString
        Value = 'X'
      end
      item
        Name = 'OBRATOD'
        DataType = ftInteger
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end
      item
        Name = 'DaNe'
        DataType = ftString
      end
      item
        Name = 'OBRATOD'
        DataType = ftInteger
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
      end>
  end
  object sqlPR_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, NazivObrata, KATEGORIJA_ID, NAZIV, STR_MESTO_ID' +
        ', DAVEK_PROC,'
      
        '       sum(Kolicina) as Kolicina, sum(Znesek) as Znesek, sum(Pop' +
        'ust) Popust'
      'from ('
      'SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_I' +
        'D, STORITEV_KRITERIJ.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.' +
        'KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MEST' +
        'O_ID,'
      '       SINT_STORITVE.DAVEK_PROC,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as POPUST'
      'FROM STR_MESTO, SINT_STORITVE, STORITEV, STORITEV_KRITERIJ'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=SINT_STORITVE.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      SINT_STORITVE.OBRAT_ID >= :OBRATOD and'
      '      SINT_STORITVE.OBRAT_ID <= :OBRATDO and'
      '      SINT_STORITVE.KATEGORIJA_ID >= :KATOD and'
      '      SINT_STORITVE.KATEGORIJA_ID <= :KATDO and'
      '      SINT_STORITVE.DATUM >=:DATUMOD and'
      '      SINT_STORITVE.DATUM <=:DATUMDO'
      'GROUP BY'
      '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,'
      
        '      SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID' +
        ', STORITEV_KRITERIJ.NAZIV,'
      
        '      decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.K' +
        'NJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),'
      '      SINT_STORITVE.DAVEK_PROC'
      'union all'
      'select PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       PLACANE_STOR.KATEGORIJA KATEGORIJA_ID, STORITEV_KRITERIJ.' +
        'KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MESTO.' +
        'KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)) as STR_MEST' +
        'O_ID,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 as KOLICINA,'
      '       0.0 as ZNESEK,'
      '       sum(PLACANE_STOR.POPUST) as POPUST'
      'from STR_MESTO, PLACANE_STOR, STORITEV, STORITEV_KRITERIJ'
      'where PLACANE_STOR.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      NVL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      NVL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (NVL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITERIJ.' +
        'OBRAT_ID=PLACANE_STOR.OBRAT_ID) and'
      
        '      STORITEV.KRITERIJ_ID_1 = STORITEV_KRITERIJ.KRITERIJ_ID(+) ' +
        'and'
      
        '      PLACANE_STOR.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) a' +
        'nd'
      '      PLACANE_STOR.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      PLACANE_STOR.OBRAT_ID >= :OBRATOD and'
      '      PLACANE_STOR.OBRAT_ID <= :OBRATDO and'
      '      PLACANE_STOR.KATEGORIJA >= :KATOD and'
      '      PLACANE_STOR.KATEGORIJA <= :KATDO and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'group by PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,'
      
        '         PLACANE_STOR.KATEGORIJA, STORITEV_KRITERIJ.KRITERIJ_ID,' +
        ' STORITEV_KRITERIJ.NAZIV,'
      
        '         decode(nvl(STORITEV_KRITERIJ.STR_MESTO_ID,0),0,STR_MEST' +
        'O.KNJIG_SIFRA,TO_CHAR(STORITEV_KRITERIJ.STR_MESTO_ID)),'
      '         PLACANE_STOR.DAVEK'
      ')'
      
        'group by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, NAZI' +
        'V, STR_MESTO_ID, DAVEK_PROC'
      
        'order by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, STR_' +
        'MESTO_ID, DAVEK_PROC'
      '')
    Left = 354
    Top = 10
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OBRATOD'
      end
      item
        Name = 'OBRATDO'
      end
      item
        Name = 'KATOD'
      end
      item
        Name = 'KATDO'
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OBRATOD'
      end
      item
        Name = 'OBRATDO'
      end
      item
        Name = 'KATOD'
      end
      item
        Name = 'KATDO'
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
      end>
  end
  object sqlPR_obratMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, NazivObrata, KATEGORIJA_ID, NAZIV, STR_MESTO_ID' +
        ', DAVEK_PROC,'
      
        '       sum(Kolicina) as Kolicina, sum(Znesek) as Znesek, sum(Pop' +
        'ust) Popust'
      'from ('
      'SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       1.0 as KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STOR' +
        'ITEV_KRITERIJ.NAZIV,'
      
        '       CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_M' +
        'ESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR' +
        '_MESTO_ID) END  as STR_MESTO_ID,'
      '       SINT_STORITVE.DAVEK_PROC ,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as POPUST'
      
        'FROM   SINT_STORITVE  LEFT OUTER JOIN STORITEV ON (SINT_STORITVE' +
        '.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND SINT_STORITVE.STORIT' +
        'EV_ID=STORITEV.STORITEV_ID)  '
      
        '                      LEFT OUTER JOIN STORITEV_KRITERIJ ON STORI' +
        'TEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,STR_MESTO'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID   and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID)  and'
      '      SINT_STORITVE.OBRAT_ID >= :OBRATOD and'
      '      SINT_STORITVE.OBRAT_ID <= :OBRATDO and'
      '      SINT_STORITVE.DATUM >=:DATUMOD and'
      '      SINT_STORITVE.DATUM <=:DATUMDO'
      'GROUP BY'
      '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,'
      '      STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '      CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_ME' +
        'STO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR_' +
        'MESTO_ID) END ,'
      '      SINT_STORITVE.DAVEK_PROC'
      'union all'
      'select PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       1.0 as KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID, STOR' +
        'ITEV_KRITERIJ.NAZIV,'
      
        '       CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_M' +
        'ESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR' +
        '_MESTO_ID) END  as STR_MESTO_ID,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 as KOLICINA,'
      '       0.0 as ZNESEK,'
      '       sum(PLACANE_STOR.POPUST) as POPUST'
      
        'from   PLACANE_STOR  LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.S' +
        'TORITEV_ID=STORITEV.STORITEV_ID AND PLACANE_STOR.VRSTA_STORITVE=' +
        'STORITEV.VRSTA_STORITVE)'
      
        '                     LEFT OUTER JOIN STORITEV_KRITERIJ ON STORIT' +
        'EV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,STR_MESTO'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID   and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID)    and'
      '      PLACANE_STOR.OBRAT_ID >= :OBRATOD and'
      '      PLACANE_STOR.OBRAT_ID <= :OBRATDO and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'group by PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,'
      '         STORITEV_KRITERIJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '         CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR' +
        '_MESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.S' +
        'TR_MESTO_ID) END ,'
      '         PLACANE_STOR.DAVEK'
      ') A'
      
        'group by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, NAZI' +
        'V, STR_MESTO_ID, DAVEK_PROC'
      
        'order by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, STR_' +
        'MESTO_ID, DAVEK_PROC'
      ''
      '')
    Left = 440
    Top = 8
    ParamData = <
      item
        Name = 'DaNe'
        DataType = ftString
        Value = 'X'
      end
      item
        Name = 'OBRATOD'
        DataType = ftInteger
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end
      item
        Name = 'DaNe'
        DataType = ftString
        Value = 'X'
      end
      item
        Name = 'OBRATOD'
        DataType = ftInteger
      end
      item
        Name = 'OBRATDO'
        DataType = ftInteger
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end>
  end
  object sqlPR_katMS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select OBRAT_ID, NazivObrata, KATEGORIJA_ID, NAZIV, STR_MESTO_ID' +
        ', DAVEK_PROC,'
      
        '       sum(Kolicina) as Kolicina, sum(Znesek) as Znesek, sum(Pop' +
        'ust) Popust'
      'from ('
      'SELECT SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_I' +
        'D, STORITEV_KRITERIJ.NAZIV,'
      
        '       CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_M' +
        'ESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR' +
        '_MESTO_ID) END  as STR_MESTO_ID,'
      '       SINT_STORITVE.DAVEK_PROC ,'
      '       sum(SINT_STORITVE.KOLICINA) as Kolicina,'
      '       sum(SINT_STORITVE.ZNESEK) as Znesek,'
      '       0.0 as POPUST'
      
        'FROM   SINT_STORITVE  LEFT OUTER JOIN STORITEV ON (SINT_STORITVE' +
        '.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE AND SINT_STORITVE.STORIT' +
        'EV_ID=STORITEV.STORITEV_ID)'
      
        '                      LEFT OUTER JOIN STORITEV_KRITERIJ ON STORI' +
        'TEV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,STR_MESTO'
      'WHERE SINT_STORITVE.OBRAT_ID=STR_MESTO.STR_MESTO_ID   and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=SINT_STORITVE.OBRAT_ID)  and'
      '      SINT_STORITVE.OBRAT_ID >= :OBRATOD and'
      '      SINT_STORITVE.OBRAT_ID <= :OBRATDO and'
      '      SINT_STORITVE.KATEGORIJA_ID >= :KATOD and'
      '      SINT_STORITVE.KATEGORIJA_ID <= :KATDO and'
      '      SINT_STORITVE.DATUM >=:DATUMOD and'
      '      SINT_STORITVE.DATUM <=:DATUMDO'
      'GROUP BY'
      '      SINT_STORITVE.OBRAT_ID,STR_MESTO.NAZIV,'
      
        '      SINT_STORITVE.KATEGORIJA_ID, STORITEV_KRITERIJ.KRITERIJ_ID' +
        ', STORITEV_KRITERIJ.NAZIV,'
      
        '      CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_ME' +
        'STO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR_' +
        'MESTO_ID) END ,'
      '      SINT_STORITVE.DAVEK_PROC'
      'union all'
      'select PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV as NazivObrata,'
      
        '       PLACANE_STOR.KATEGORIJA as KATEGORIJA_ID, STORITEV_KRITER' +
        'IJ.KRITERIJ_ID, STORITEV_KRITERIJ.NAZIV,'
      
        '       CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR_M' +
        'ESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.STR' +
        '_MESTO_ID) END  as STR_MESTO_ID,'
      '       PLACANE_STOR.DAVEK,'
      '       0.0 as KOLICINA,'
      '       0.0 as ZNESEK,'
      '       sum(PLACANE_STOR.POPUST) as POPUST'
      
        'from   PLACANE_STOR  LEFT OUTER JOIN STORITEV ON (PLACANE_STOR.S' +
        'TORITEV_ID=STORITEV.STORITEV_ID AND PLACANE_STOR.VRSTA_STORITVE=' +
        'STORITEV.VRSTA_STORITVE)'
      
        '                     LEFT OUTER JOIN STORITEV_KRITERIJ ON STORIT' +
        'EV.KRITERIJ_ID_1=STORITEV_KRITERIJ.KRITERIJ_ID ,STR_MESTO'
      'WHERE PLACANE_STOR.OBRAT_ID=STR_MESTO.STR_MESTO_ID   and'
      '      ISNULL(STORITEV_KRITERIJ.SKUPINA_ID,1) = 1 and'
      '      ISNULL(STORITEV_KRITERIJ.PROMET_DA_NE,'#39'D'#39') <> :DaNe and'
      
        '      (ISNULL(STORITEV_KRITERIJ.OBRAT_ID,0)=0 OR STORITEV_KRITER' +
        'IJ.OBRAT_ID=PLACANE_STOR.OBRAT_ID)    and'
      '      PLACANE_STOR.OBRAT_ID >= :OBRATOD and'
      '      PLACANE_STOR.OBRAT_ID <= :OBRATDO and'
      '      PLACANE_STOR.KATEGORIJA >= :KATOD and'
      '      PLACANE_STOR.KATEGORIJA <= :KATDO and'
      '      PLACANE_STOR.DATUM >= :DATUMOD and'
      '      PLACANE_STOR.DATUM <= :DATUMDO'
      'group by PLACANE_STOR.OBRAT_ID,STR_MESTO.NAZIV,'
      
        '         PLACANE_STOR.KATEGORIJA, STORITEV_KRITERIJ.KRITERIJ_ID,' +
        ' STORITEV_KRITERIJ.NAZIV,'
      
        '         CASE STORITEV_KRITERIJ.STR_MESTO_ID WHEN null  THEN STR' +
        '_MESTO.KNJIG_SIFRA  ELSE CONVERT(VARCHAR(40),STORITEV_KRITERIJ.S' +
        'TR_MESTO_ID) END ,'
      '         PLACANE_STOR.DAVEK'
      ') A'
      
        'group by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, NAZI' +
        'V, STR_MESTO_ID, DAVEK_PROC'
      
        'order by OBRAT_ID, NazivObrata, KATEGORIJA_ID, KRITERIJ_ID, STR_' +
        'MESTO_ID, DAVEK_PROC'
      ''
      '')
    Left = 534
    Top = 8
    ParamData = <
      item
        Name = 'DaNe'
      end
      item
        Name = 'OBRATOD'
      end
      item
        Name = 'OBRATDO'
      end
      item
        Name = 'KATOD'
      end
      item
        Name = 'KATDO'
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end
      item
        Name = 'DaNe'
      end
      item
        Name = 'OBRATOD'
      end
      item
        Name = 'OBRATDO'
      end
      item
        Name = 'KATOD'
      end
      item
        Name = 'KATDO'
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 36892d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 36982d
      end>
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 664
    Top = 8
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 664
    Top = 72
  end
end
