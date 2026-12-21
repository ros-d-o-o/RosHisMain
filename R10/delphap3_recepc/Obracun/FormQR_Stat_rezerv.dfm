object QR_Stat_rezerv: TQR_Stat_rezerv
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlStat_rez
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
    BandType = rbDetail
    object QRDBText3: TQRDBText
      Left = 554
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1465.791666666667000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'TIP_OBROK_P'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText4: TQRDBText
      Left = 60
      Top = 3
      Width = 145
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        7.937500000000000000
        383.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'NAZIV_TG'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 206
      Top = 3
      Width = 145
      Height = 17
      Size.Values = (
        44.979166666666670000
        545.041666666666700000
        7.937500000000000000
        383.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'NAZIV_TP'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 588
      Top = 3
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1555.750000000000000000
        7.937500000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'KOLIKO_SOB'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 352
      Top = 3
      Width = 140
      Height = 17
      Size.Values = (
        44.979166666666670000
        931.333333333333300000
        7.937500000000000000
        370.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'STORITEV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText2: TQRDBText
      Left = 632
      Top = 3
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1672.166666666667000000
        7.937500000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'KOLIKO_OSEB'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 676
      Top = 3
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1788.583333333333000000
        7.937500000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'KOLIKO_NOCI'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 6
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        15.875000000000000000
        7.937500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'DATUM_ZAC'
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
      Left = 496
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        1312.333333333333000000
        7.937500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'DATUM_KON'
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
      FontSize = 8
    end
  end
  object PageHeaderBand1: TQRBand
    Left = 38
    Top = 38
    Width = 718
    Height = 107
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
      Left = 177
      Top = 20
      Width = 249
      Height = 19
      Size.Values = (
        50.270833333333330000
        468.312500000000000000
        52.916666666666670000
        658.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREDVIDENE REZERVACIJE PO DNEVIH'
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
    object QRLabel2: TQRLabel
      Left = 60
      Top = 76
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        201.083333333333300000
        119.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Tip gosta'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 588
      Top = 76
      Width = 35
      Height = 17
      Size.Values = (
        44.979166666666670000
        1555.750000000000000000
        201.083333333333300000
        92.604166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = #352't. sob'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 676
      Top = 76
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1788.583333333333000000
        201.083333333333300000
        97.895833333333330000)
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
    object QRShape1: TQRShape
      Left = 0
      Top = 96
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        254.000000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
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
    object DatumOd: TQRLabel
      Left = 288
      Top = 46
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        762.000000000000000000
        121.708333333333300000
        119.062500000000000000)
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
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        952.500000000000000000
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
    object DatumDo: TQRLabel
      Left = 384
      Top = 46
      Width = 44
      Height = 17
      Size.Values = (
        44.979166666666670000
        1016.000000000000000000
        121.708333333333300000
        116.416666666666700000)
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
    object QRLabel9: TQRLabel
      Left = 206
      Top = 76
      Width = 64
      Height = 17
      Size.Values = (
        44.979166666666670000
        545.041666666666700000
        201.083333333333300000
        169.333333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Tip programa'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel1: TQRLabel
      Left = 352
      Top = 76
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        931.333333333333300000
        201.083333333333300000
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
    object QRLabel11: TQRLabel
      Left = 632
      Top = 76
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        1672.166666666667000000
        201.083333333333300000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = #352't. oseb'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel3: TQRLabel
      Left = 536
      Top = 76
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1418.166666666667000000
        201.083333333333300000
        140.229166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zac. obrok'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 8
      Top = 54
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        142.875000000000000000
        97.895833333333330000)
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
      Top = 55
      Width = 70
      Height = 16
      Size.Values = (
        42.333333333333330000
        158.750000000000000000
        145.520833333333300000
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
    object QRLabel12: TQRLabel
      Left = 432
      Top = 20
      Width = 76
      Height = 16
      Size.Values = (
        42.333333333333330000
        1143.000000000000000000
        52.916666666666670000
        201.083333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = '- po skupinah'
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
    object QRLabel14: TQRLabel
      Left = 496
      Top = 76
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        1312.333333333333000000
        201.083333333333300000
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
    object QRLabel16: TQRLabel
      Left = 6
      Top = 76
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        15.875000000000000000
        201.083333333333300000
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
  end
  object GroupDatum: TQRGroup
    Left = 38
    Top = 145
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
    Expression = 'sqlStat_rez.DATUM_ZAC'
    FooterBand = QRBand2
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText11: TQRDBText
      Left = 0
      Top = 3
      Width = 105
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        277.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'DATUM_ZAC'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold, fsUnderline]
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
    object QRLabel7: TQRLabel
      Left = 0
      Top = 12
      Width = 39
      Height = 16
      Size.Values = (
        42.333333333333340000
        0.000000000000000000
        31.750000000000000000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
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
    object QRExpr2: TQRExpr
      Left = 588
      Top = 12
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1555.750000000000000000
        31.750000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_SOB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
      Left = 632
      Top = 12
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1672.166666666667000000
        31.750000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_OSEB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr5: TQRExpr
      Left = 676
      Top = 12
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1788.583333333333000000
        31.750000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_NOCI)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object QRBand2: TQRBand
    Left = 38
    Top = 245
    Width = 718
    Height = 34
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      89.958333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRExpr7: TQRExpr
      Left = 588
      Top = 6
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1555.750000000000000000
        15.875000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_SOB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr8: TQRExpr
      Left = 632
      Top = 6
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1672.166666666667000000
        15.875000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_OSEB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr9: TQRExpr
      Left = 676
      Top = 6
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1788.583333333333000000
        15.875000000000000000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_NOCI)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel15: TQRLabel
      Left = 0
      Top = 6
      Width = 39
      Height = 16
      Size.Values = (
        42.333333333333330000
        0.000000000000000000
        15.875000000000000000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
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
    object QRShape2: TQRShape
      Left = 0
      Top = 24
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        63.500000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRDBText10: TQRDBText
      Left = 40
      Top = 6
      Width = 105
      Height = 17
      Size.Values = (
        44.979166666666670000
        105.833333333333300000
        15.875000000000000000
        277.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'DATUM_ZAC'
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
      Left = 0
      Top = 0
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        0.000000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Pen.Style = psDot
      Shape = qrsHorLine
      VertAdjust = 0
    end
  end
  object GroupPartner: TQRGroup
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
    Expression = 'sqlStat_rez.PARTNER'
    FooterBand = QRBand3
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText9: TQRDBText
      Left = 0
      Top = 3
      Width = 240
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        635.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStat_rez
      DataField = 'PARTNER'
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
  object QRBand3: TQRBand
    Left = 38
    Top = 217
    Width = 718
    Height = 28
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      74.083333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRLabel6: TQRLabel
      Left = 0
      Top = 4
      Width = 39
      Height = 16
      Size.Values = (
        42.333333333333340000
        0.000000000000000000
        10.583333333333330000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Caption = '******'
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
      Left = 588
      Top = 4
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1555.750000000000000000
        10.583333333333330000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_SOB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr4: TQRExpr
      Left = 632
      Top = 4
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1672.166666666667000000
        10.583333333333330000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_OSEB)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
      Left = 676
      Top = 4
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1788.583333333333000000
        10.583333333333330000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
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
      Expression = 'SUM(sqlStat_rez.KOLIKO_NOCI)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlStat_rez: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       nvl(STORITEV.NAZIV,'#39'ni storitve'#39') as STORITEV,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZER' +
        'V_DOLOCILA.TIP_OBROK_P,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB,'
      
        '       SUM((REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)' +
        '*REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_NOCI'
      
        'from REZERV_DOLOCILA,REZERV_STORITVE,STORITEV,TIP_GOST,TIP_PROGR' +
        'AM,PARTNER'
      'where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND'
      
        '      REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      
        'group by PARTNER.NAZIV,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,STORITEV' +
        '.NAZIV,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZ' +
        'ERV_DOLOCILA.TIP_OBROK_P'
      '')
    Left = 78
    Top = 18
    ParamData = <
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37834d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37843d
      end
      item
        Name = 'ObrOd'
      end
      item
        Name = 'ObrDo'
      end>
    object sqlStat_rezPARTNER: TStringField
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlStat_rezNAZIV_TG: TStringField
      FieldName = 'NAZIV_TG'
      Size = 30
    end
    object sqlStat_rezNAZIV_TP: TStringField
      FieldName = 'NAZIV_TP'
      Size = 30
    end
    object sqlStat_rezSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlStat_rezDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'
    end
    object sqlStat_rezTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Size = 1
    end
    object sqlStat_rezKOLIKO_SOB: TFloatField
      FieldName = 'KOLIKO_SOB'
    end
    object sqlStat_rezKOLIKO_OSEB: TFloatField
      FieldName = 'KOLIKO_OSEB'
    end
    object sqlStat_rezKOLIKO_NOCI: TFloatField
      FieldName = 'KOLIKO_NOCI'
    end
    object sqlStat_rezDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'
    end
  end
  object sqlStat_k: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select nvl(PARTNER.NAZIV,'#39' individualni'#39') as PARTNER,'
      
        '       TIP_GOST.NAZIV as NAZIV_TG, TIP_PROGRAM.NAZIV as NAZIV_TP' +
        ','
      '       nvl(STORITEV.NAZIV,'#39'ni storitve'#39') as STORITEV,'
      
        '       REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZER' +
        'V_DOLOCILA.TIP_OBROK_P,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_SOB,'
      '       SUM(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_OSEB,'
      
        '       SUM((REZERV_DOLOCILA.DATUM_KON-REZERV_DOLOCILA.DATUM_ZAC)' +
        '*REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_NOCI'
      
        'from REZERV_DOLOCILA,TIP_PROSTOR,REZERV_STORITVE,STORITEV,TIP_GO' +
        'ST,TIP_PROGRAM,PARTNER'
      
        'where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      REZERV_STORITVE.VRSTA_STORITVE(+) = 3 AND'
      
        '      REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+' +
        ') and'
      '      REZERV_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'V'#39' and'
      '      TIP_PROSTOR.KATEGORIJA_ID >= :KatOd and'
      '      TIP_PROSTOR.KATEGORIJA_ID <= :KatDo and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DOd and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :ObrOd and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :ObrDo'
      
        'group by PARTNER.NAZIV,TIP_GOST.NAZIV,TIP_PROGRAM.NAZIV,STORITEV' +
        '.NAZIV,'
      
        '         REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DATUM_KON,REZ' +
        'ERV_DOLOCILA.TIP_OBROK_P'
      '')
    Left = 158
    Top = 18
    ParamData = <
      item
        Name = 'KatOd'
      end
      item
        Name = 'KatDo'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37834d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37843d
      end
      item
        Name = 'ObrOd'
      end
      item
        Name = 'ObrDo'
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
