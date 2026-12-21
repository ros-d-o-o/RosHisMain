object QR_Racuni_popusti: TQR_Racuni_popusti
  Left = 0
  Top = 0
  Width = 1123
  Height = 794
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
  Page.Orientation = poLandscape
  Page.PaperSize = A4
  Page.Continuous = False
  Page.Values = (
    100.000000000000000000
    2100.000000000000000000
    100.000000000000000000
    2970.000000000000000000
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
    Width = 1047
    Height = 40
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRDBText2: TQRDBText
      Left = 89
      Top = 9
      Width = 170
      Height = 17
      Size.Values = (
        44.979166666666670000
        235.479166666666700000
        23.812500000000000000
        449.791666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'ImeGosta'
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
    object SobaGosta: TQRDBText
      Left = 465
      Top = 9
      Width = 68
      Height = 17
      Size.Values = (
        44.979166666666670000
        1230.312500000000000000
        23.812500000000000000
        179.916666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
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
      Left = 637
      Top = 9
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        23.812500000000000000
        211.666666666666700000)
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
    object QRDBText1: TQRDBText
      Left = 0
      Top = 9
      Width = 48
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        23.812500000000000000
        127.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'RACUN_ID'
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
    object QRDBText7: TQRDBText
      Left = 50
      Top = 9
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        132.291666666666700000
        23.812500000000000000
        84.666666666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'Opis_zapored'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRMemo1: TQRMemo
      Left = 28
      Top = 22
      Width = 46
      Height = 17
      Size.Values = (
        44.979166666666670000
        74.083333333333330000
        58.208333333333330000
        121.708333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoStretch = True
      Color = clWhite
      Transparent = False
      FullJustify = False
      MaxBreakChars = 0
      FontSize = 8
    end
    object QRDBText11: TQRDBText
      Left = 303
      Top = 9
      Width = 160
      Height = 17
      Size.Values = (
        44.979166666666670000
        801.687500000000000000
        23.812500000000000000
        423.333333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText12: TQRDBText
      Left = 265
      Top = 9
      Width = 35
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        23.812500000000000000
        92.604166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROSTOR_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText30: TQRDBText
      Left = 536
      Top = 9
      Width = 100
      Height = 17
      Size.Values = (
        44.979166666666670000
        1418.166666666667000000
        23.812500000000000000
        264.583333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'RECEPTOR'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText31: TQRDBText
      Left = 750
      Top = 9
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1984.375000000000000000
        23.812500000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NOCITEV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText32: TQRDBText
      Left = 800
      Top = 9
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        2116.666666666667000000
        23.812500000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'DN_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText33: TQRDBText
      Left = 845
      Top = 9
      Width = 77
      Height = 17
      Size.Values = (
        44.979166666666670000
        2235.729166666667000000
        23.812500000000000000
        203.729166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'DELOVNI_NALOG'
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
    Top = 424
    Width = 1047
    Height = 24
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      63.500000000000000000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageFooter
    object QRDateTime: TQRSysData
      Left = 962
      Top = 4
      Width = 85
      Height = 17
      Size.Values = (
        44.979166666666670000
        2545.291666666667000000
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
    Width = 1047
    Height = 131
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      346.604166666666700000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageHeader
    object PageNumber: TQRSysData
      Left = 975
      Top = 4
      Width = 72
      Height = 19
      Size.Values = (
        50.270833333333330000
        2579.687500000000000000
        10.583333333333330000
        190.500000000000000000)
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
      Width = 207
      Height = 20
      Size.Values = (
        52.916666666666670000
        672.041666666666700000
        58.208333333333330000
        547.687500000000000000)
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
    object QRLabel1: TQRLabel
      Left = 89
      Top = 88
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        235.479166666666700000
        232.833333333333300000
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
    object QRLabel2: TQRLabel
      Left = 2
      Top = 88
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
        5.291666666666667000
        232.833333333333300000
        113.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = #352't. ra'#269'una'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 465
      Top = 88
      Width = 27
      Height = 17
      Size.Values = (
        44.979166666666670000
        1230.312500000000000000
        232.833333333333300000
        71.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Datum'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 652
      Top = 88
      Width = 63
      Height = 17
      Size.Values = (
        44.979166666666670000
        1725.083333333333000000
        232.833333333333300000
        166.687500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Znesek ra'#269'una'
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
      Left = 560
      Top = 104
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1481.666666666667000000
        275.166666666666700000
        198.437500000000000000)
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
      Width = 61
      Height = 17
      Size.Values = (
        44.979166666666670000
        640.291666666666700000
        275.166666666666700000
        161.395833333333300000)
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
      Left = 303
      Top = 88
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        801.687500000000000000
        232.833333333333300000
        89.958333333333330000)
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
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        148.166666666666700000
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
      Top = 57
      Width = 69
      Height = 17
      Size.Values = (
        44.979166666666670000
        127.000000000000000000
        150.812500000000000000
        182.562500000000000000)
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
    object DatumUraOd: TQRLabel
      Left = 288
      Top = 46
      Width = 54
      Height = 17
      Size.Values = (
        44.979166666666670000
        762.000000000000000000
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
      Left = 376
      Top = 46
      Width = 20
      Height = 17
      Size.Values = (
        44.979166666666670000
        994.833333333333300000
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
      Left = 400
      Top = 46
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1058.333333333333000000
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
    object QRLabel10: TQRLabel
      Left = 265
      Top = 88
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        232.833333333333300000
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
    object QRLabel11: TQRLabel
      Left = 440
      Top = 104
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        275.166666666666700000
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
    object QRLabel12: TQRLabel
      Left = 492
      Top = 104
      Width = 61
      Height = 17
      Size.Values = (
        44.979166666666670000
        1301.750000000000000000
        275.166666666666700000
        161.395833333333300000)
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
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        1714.500000000000000000
        275.166666666666700000
        177.270833333333300000)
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
    object QRLabel16: TQRLabel
      Left = 536
      Top = 88
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1418.166666666667000000
        232.833333333333300000
        100.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Receptor'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel17: TQRLabel
      Left = 750
      Top = 88
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        1984.375000000000000000
        232.833333333333300000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'No'#269'itev'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel18: TQRLabel
      Left = 800
      Top = 88
      Width = 57
      Height = 17
      Size.Values = (
        44.979166666666670000
        2116.666666666667000000
        232.833333333333300000
        150.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Delovni nalog'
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
    Top = 384
    Width = 1047
    Height = 40
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      2770.187500000000000000)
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
      Expression = 'SUM(sqlRacuni_popusti.Skupaj_procent)'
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
      Expression = 'SUM(sqlRacuni_popusti.SkupajZneskonvo)'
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
      Expression = 'SUM(sqlRacuni_popusti.SkupajPopust)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel14: TQRLabel
      Left = 10
      Top = 12
      Width = 39
      Height = 17
      Size.Values = (
        44.979166666666670000
        26.458333333333330000
        31.750000000000000000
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
  end
  object ChildBand1: TQRChildBand
    Left = 38
    Top = 239
    Width = 1047
    Height = 20
    AlignToBottom = False
    BeforePrint = ChildBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      52.916666666666670000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = DetailBand1
    PrintOrder = cboAfterParent
    object QRDBText4: TQRDBText
      Left = 440
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        2.645833333333333000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROC_POPUST_1'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'VR_PROC_POPUST_1'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_POPUST_1'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText13: TQRDBText
      Left = 238
      Top = 1
      Width = 201
      Height = 17
      Size.Values = (
        44.979166666666670000
        629.708333333333300000
        2.645833333333333000
        531.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NazivPopusta_1'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText26: TQRDBText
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
      DataField = 'Skupaj_P_1'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object ChildBand2: TQRChildBand
    Left = 38
    Top = 259
    Width = 1047
    Height = 20
    AlignToBottom = False
    BeforePrint = ChildBand2BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      52.916666666666670000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = ChildBand1
    PrintOrder = cboAfterParent
    object QRDBText8: TQRDBText
      Left = 440
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        2.645833333333333000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROC_POPUST_2'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'VR_PROC_POPUST_2'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText10: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_POPUST_2'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText14: TQRDBText
      Left = 238
      Top = 1
      Width = 201
      Height = 17
      Size.Values = (
        44.979166666666670000
        629.708333333333300000
        2.645833333333333000
        531.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NazivPopusta_2'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText27: TQRDBText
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
      DataField = 'Skupaj_P_2'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object ChildBand3: TQRChildBand
    Left = 38
    Top = 279
    Width = 1047
    Height = 20
    AlignToBottom = False
    BeforePrint = ChildBand3BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      52.916666666666670000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = ChildBand2
    PrintOrder = cboAfterParent
    object QRDBText15: TQRDBText
      Left = 238
      Top = 1
      Width = 201
      Height = 17
      Size.Values = (
        44.979166666666670000
        629.708333333333300000
        2.645833333333333000
        531.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NazivPopusta_3'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText16: TQRDBText
      Left = 440
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        2.645833333333333000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROC_POPUST_3'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText17: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'VR_PROC_POPUST_3'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText18: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_POPUST_3'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText28: TQRDBText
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
      DataField = 'Skupaj_P_3'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object ChildBand4: TQRChildBand
    Left = 38
    Top = 299
    Width = 1047
    Height = 20
    AlignToBottom = False
    BeforePrint = ChildBand4BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      52.916666666666670000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = ChildBand3
    PrintOrder = cboAfterParent
    object QRDBText19: TQRDBText
      Left = 238
      Top = 1
      Width = 201
      Height = 17
      Size.Values = (
        44.979166666666670000
        629.708333333333300000
        2.645833333333333000
        531.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'NazivPopusta_4'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText20: TQRDBText
      Left = 440
      Top = 1
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1164.166666666667000000
        2.645833333333333000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'PROC_POPUST_4'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText21: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'VR_PROC_POPUST_4'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText22: TQRDBText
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
      DataSet = sqlRacuni_popusti
      DataField = 'ZNESEK_POPUST_4'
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
      DataField = 'Skupaj_P_4'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object ChildBand5: TQRChildBand
    Left = 38
    Top = 319
    Width = 1047
    Height = 25
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      66.145833333333330000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = ChildBand4
    PrintOrder = cboAfterParent
    object QRDBText23: TQRDBText
      Left = 474
      Top = 3
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1254.125000000000000000
        7.937500000000000000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'Skupaj_procent'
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
    object QRDBText24: TQRDBText
      Left = 556
      Top = 3
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1471.083333333333000000
        7.937500000000000000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'SkupajZneskonvo'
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
    object QRDBText25: TQRDBText
      Left = 637
      Top = 3
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1685.395833333333000000
        7.937500000000000000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni_popusti
      DataField = 'SkupajPopust'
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
    object QRShape3: TQRShape
      Left = 238
      Top = 0
      Width = 480
      Height = 3
      Size.Values = (
        7.937500000000000000
        629.708333333333400000
        0.000000000000000000
        1270.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
  end
  object QRGroup1: TQRGroup
    Left = 38
    Top = 169
    Width = 1047
    Height = 30
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      79.375000000000000000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlRacuni_popusti.TIP_PLACILO_ID'
    FooterBand = QRBand2
    Master = Owner
    ReprintOnNewPage = False
    object OpisR_D: TQRLabel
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
      Caption = 'OpisR_D'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = OpisR_DPrint
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object QRBand2: TQRBand
    Left = 38
    Top = 344
    Width = 1047
    Height = 40
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      2770.187500000000000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRExpr4: TQRExpr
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
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.Skupaj_procent)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr5: TQRExpr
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
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.SkupajZneskonvo)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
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
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni_popusti.SkupajPopust)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRShape4: TQRShape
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
  end
  object sqlRacuni_popusti: TFDQuery
    OnCalcFields = sqlRacuni_popustiCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.RACUN_ID,RACUNI.RACUN_ZAP, RACUNI.HOTEL_PROST, RAC' +
        'UNI.TIP_PLACILO_ID,'
      '       GOST.NAZIV as Ime_Gosta,RACUNI.NAZIV_GOST,PARTNER.NAZIV,'
      
        '       trunc(RACUNI.DATUM_RACUNA) as DATUM, RACUNI.ZNESEK_RACUNA' +
        ', RACUNI.GOST_ID, RACUNI.PRIJAVA_ID, RACUNI.PROSTOR_ID,'
      
        '       RACUNI.POPUST_ID_1, nvl(RACUNI.PROC_POPUST_1,0) as PROC_P' +
        'OPUST_1, nvl(RACUNI.VR_PROC_POPUST_1,0) as VR_PROC_POPUST_1, nvl' +
        '(RACUNI.ZNESEK_POPUST_1,0) as ZNESEK_POPUST_1,'
      
        '       RACUNI.POPUST_ID_2, nvl(RACUNI.PROC_POPUST_2,0) as PROC_P' +
        'OPUST_2, nvl(RACUNI.VR_PROC_POPUST_2,0) as VR_PROC_POPUST_2, nvl' +
        '(RACUNI.ZNESEK_POPUST_2,0) as ZNESEK_POPUST_2,'
      
        '       RACUNI.POPUST_ID_3, nvl(RACUNI.PROC_POPUST_3,0) as PROC_P' +
        'OPUST_3, nvl(RACUNI.VR_PROC_POPUST_3,0) as VR_PROC_POPUST_3, nvl' +
        '(RACUNI.ZNESEK_POPUST_3,0) as ZNESEK_POPUST_3,'
      
        '       RACUNI.POPUST_ID_4, nvl(RACUNI.PROC_POPUST_4,0) as PROC_P' +
        'OPUST_4, nvl(RACUNI.VR_PROC_POPUST_4,0) as VR_PROC_POPUST_4, nvl' +
        '(RACUNI.ZNESEK_POPUST_4,0) as ZNESEK_POPUST_4,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV as RECEPTOR,'
      '       0.0 NOCITEV,'
      '       '#39'               '#39' DN_ID,'
      
        '       '#39'                                                  '#39' DELO' +
        'VNI_NALOG'
      'from RACUNI,GOST,PARTNER, OSEBJE'
      
        'where (nvl(VR_PROC_POPUST_1,0)<>0 OR nvl(ZNESEK_POPUST_1,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_2,0)<>0 OR nvl(ZNESEK_POPUST_2,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_3,0)<>0 OR nvl(ZNESEK_POPUST_3,0)<>0 O' +
        'R'
      '       nvl(VR_PROC_POPUST_4,0)<>0 OR nvl(ZNESEK_POPUST_4,0)<>0 )'
      '  and RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID = :Obr'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      'order by RACUNI.TIP_PLACILO_ID, RACUNI.RACUN_ID')
    Left = 98
    Top = 20
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        Value = 37438d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        Value = 37591d
      end>
    object sqlRacuni_popustiRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuni_popustiRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuni_popustiHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuni_popustiIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlRacuni_popustiNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object sqlRacuni_popustiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlRacuni_popustiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlRacuni_popustiZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiPOPUST_ID_1: TFloatField
      FieldName = 'POPUST_ID_1'
    end
    object sqlRacuni_popustiPROC_POPUST_1: TFloatField
      FieldName = 'PROC_POPUST_1'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiPOPUST_ID_2: TFloatField
      FieldName = 'POPUST_ID_2'
    end
    object sqlRacuni_popustiPROC_POPUST_2: TFloatField
      FieldName = 'PROC_POPUST_2'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiPOPUST_ID_3: TFloatField
      FieldName = 'POPUST_ID_3'
    end
    object sqlRacuni_popustiPROC_POPUST_3: TFloatField
      FieldName = 'PROC_POPUST_3'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiPOPUST_ID_4: TFloatField
      FieldName = 'POPUST_ID_4'
    end
    object sqlRacuni_popustiPROC_POPUST_4: TFloatField
      FieldName = 'PROC_POPUST_4'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_popustiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlRacuni_popustiOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Size = 15
      Calculated = True
    end
    object sqlRacuni_popustiNazivPopusta_1: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_1'
      Size = 30
      Calculated = True
    end
    object sqlRacuni_popustiNazivPopusta_2: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_2'
      Size = 30
      Calculated = True
    end
    object sqlRacuni_popustiNazivPopusta_3: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_3'
      Size = 30
      Calculated = True
    end
    object sqlRacuni_popustiNazivPopusta_4: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivPopusta_4'
      Size = 30
      Calculated = True
    end
    object sqlRacuni_popustiImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlRacuni_popustiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRacuni_popustiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuni_popustiSkupaj_procent: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skupaj_procent'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupajZneskonvo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SkupajZneskonvo'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupajPopust: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SkupajPopust'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupaj_P_1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skupaj_P_1'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupaj_P_2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skupaj_P_2'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupaj_P_3: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skupaj_P_3'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiSkupaj_P_4: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Skupaj_P_4'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_popustiRECEPTOR: TStringField
      FieldName = 'RECEPTOR'
      Size = 50
    end
    object sqlRacuni_popustiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlRacuni_popustiNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object sqlRacuni_popustiDN_ID: TStringField
      FieldName = 'DN_ID'
      Size = 15
    end
    object sqlRacuni_popustiDELOVNI_NALOG: TStringField
      FieldName = 'DELOVNI_NALOG'
      Size = 50
    end
    object sqlRacuni_popustiTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
  end
  object sqlRacuni_popusti_DN: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI.RACUN_ID,RACUNI.RACUN_ZAP, RACUNI.HOTEL_PROST, RAC' +
        'UNI.TIP_PLACILO_ID,'
      '       GOST.NAZIV as Ime_Gosta,RACUNI.NAZIV_GOST,PARTNER.NAZIV,'
      
        '       trunc(RACUNI.DATUM_RACUNA) as DATUM, RACUNI.ZNESEK_RACUNA' +
        ', RACUNI.GOST_ID, RACUNI.PRIJAVA_ID, RACUNI.PROSTOR_ID,'
      
        '       RACUNI.POPUST_ID_1, nvl(RACUNI.PROC_POPUST_1,0) as PROC_P' +
        'OPUST_1, nvl(RACUNI.VR_PROC_POPUST_1,0) as VR_PROC_POPUST_1, nvl' +
        '(RACUNI.ZNESEK_POPUST_1,0) as ZNESEK_POPUST_1,'
      
        '       RACUNI.POPUST_ID_2, nvl(RACUNI.PROC_POPUST_2,0) as PROC_P' +
        'OPUST_2, nvl(RACUNI.VR_PROC_POPUST_2,0) as VR_PROC_POPUST_2, nvl' +
        '(RACUNI.ZNESEK_POPUST_2,0) as ZNESEK_POPUST_2,'
      
        '       RACUNI.POPUST_ID_3, nvl(RACUNI.PROC_POPUST_3,0) as PROC_P' +
        'OPUST_3, nvl(RACUNI.VR_PROC_POPUST_3,0) as VR_PROC_POPUST_3, nvl' +
        '(RACUNI.ZNESEK_POPUST_3,0) as ZNESEK_POPUST_3,'
      
        '       RACUNI.POPUST_ID_4, nvl(RACUNI.PROC_POPUST_4,0) as PROC_P' +
        'OPUST_4, nvl(RACUNI.VR_PROC_POPUST_4,0) as VR_PROC_POPUST_4, nvl' +
        '(RACUNI.ZNESEK_POPUST_4,0) as ZNESEK_POPUST_4,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV as RECEPTOR,'
      '       RN.NOCITEV, DN.DN_ID, DN.DELOVNI_NALOG'
      'from RACUNI,GOST,PARTNER, OSEBJE,'
      '     (select RP.RACUN_ID, RP.RACUN_ZAP,'
      
        '             DN_GL.DN_ID, SUBSTR(DN_GL.NAZIV,1,50) as DELOVNI_NA' +
        'LOG'
      
        '      from (select RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN' +
        '_ZAP,'
      '                   Min(RACUNI_PLACILA.STAT_NALOG) STAT_NALOG'
      '            from RACUNI_PLACILA'
      '            where RACUNI_PLACILA.STAT_NALOG is not null'
      
        '            group by RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RAC' +
        'UN_ZAP'
      '      ) RP, DN_GL'
      '      where RP.STAT_NALOG = DN_GL.DN_AI(+)'
      '      ) DN,'
      '      (select RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZAP,'
      '              sum(RACUN_STORITVE.KOLICINA) AS NOCITEV'
      '       from RACUN_STORITVE'
      '       where RACUN_STORITVE.VRSTA_STORITVE = 3'
      
        '       group by RACUN_STORITVE.RACUN_ID, RACUN_STORITVE.RACUN_ZA' +
        'P'
      '      ) RN'
      
        'where (nvl(VR_PROC_POPUST_1,0)<>0 OR nvl(ZNESEK_POPUST_1,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_2,0)<>0 OR nvl(ZNESEK_POPUST_2,0)<>0 O' +
        'R'
      
        '       nvl(VR_PROC_POPUST_3,0)<>0 OR nvl(ZNESEK_POPUST_3,0)<>0 O' +
        'R'
      '       nvl(VR_PROC_POPUST_4,0)<>0 OR nvl(ZNESEK_POPUST_4,0)<>0 )'
      '  and RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI.RACUN_ID = DN.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = DN.RACUN_ZAP(+)'
      '  and RACUNI.RACUN_ID = RN.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = RN.RACUN_ZAP(+)'
      '  and RACUNI.STATUS in (1,2)'
      '  and RACUNI.OBRAT_ID = :Obr'
      '  and RACUNI.DATUM_RACUNA >= :DatOd'
      '  and RACUNI.DATUM_RACUNA <= :DatDo'
      'order by RACUNI.TIP_PLACILO_ID, RACUNI.RACUN_ID')
    Left = 210
    Top = 20
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        Value = 37438d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        Value = 37591d
      end>
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 544
    Top = 384
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 552
    Top = 392
  end
end
