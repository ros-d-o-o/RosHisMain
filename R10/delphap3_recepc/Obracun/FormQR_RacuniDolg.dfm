object QR_RacuniDolg: TQR_RacuniDolg
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlRacuniDolg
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
    80.000000000000000000
    50.000000000000000000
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
    Left = 30
    Top = 187
    Width = 745
    Height = 36
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      95.250000000000000000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRMemo1: TQRMemo
      Left = 28
      Top = 16
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        74.083333333333330000
        42.333333333333330000
        132.291666666666700000)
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
    object QRDBText2: TQRDBText
      Left = 0
      Top = 3
      Width = 187
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        494.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'IME_GOSTA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText4: TQRDBText
      Left = 188
      Top = 3
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        497.416666666666700000
        7.937500000000000000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'DOKUMENT_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 229
      Top = 3
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
        605.895833333333300000
        7.937500000000000000
        113.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'RACUN_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 272
      Top = 3
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        719.666666666666700000
        7.937500000000000000
        119.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'Opis_zapored'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 318
      Top = 3
      Width = 46
      Height = 17
      Size.Values = (
        44.979166666666670000
        841.375000000000000000
        7.937500000000000000
        121.708333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'OPIS'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 367
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        971.020833333333300000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'PROSTOR_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object SobaGosta: TQRDBText
      Left = 399
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1055.687500000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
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
      Left = 460
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1217.083333333333000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'ZNESEK'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 530
      Top = 3
      Width = 106
      Height = 17
      Size.Values = (
        44.979166666666670000
        1402.291666666667000000
        7.937500000000000000
        280.458333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 638
      Top = 3
      Width = 87
      Height = 17
      Size.Values = (
        44.979166666666670000
        1688.041666666667000000
        7.937500000000000000
        230.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniDolg
      DataField = 'OBRAT'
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
    Left = 30
    Top = 319
    Width = 745
    Height = 24
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      63.500000000000000000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageFooter
    object QRDateTime: TQRSysData
      Left = 649
      Top = 4
      Width = 96
      Height = 17
      Size.Values = (
        44.979166666666670000
        1717.145833333333000000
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
    Left = 30
    Top = 38
    Width = 745
    Height = 117
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      309.562500000000000000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageHeader
    object PageNumber: TQRSysData
      Left = 660
      Top = 4
      Width = 85
      Height = 19
      Size.Values = (
        50.270833333333330000
        1746.250000000000000000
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
      Left = 264
      Top = 22
      Width = 221
      Height = 20
      Size.Values = (
        52.916666666666670000
        698.500000000000000000
        58.208333333333330000
        584.729166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'STOP LISTA - RA'#268'UNI DOLG'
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
    object QRShape1: TQRShape
      Left = 0
      Top = 108
      Width = 745
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        285.750000000000000000
        1971.145833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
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
    object QRLabel1: TQRLabel
      Left = 0
      Top = 88
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        232.833333333333300000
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
    object QRLabel2: TQRLabel
      Left = 188
      Top = 88
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        497.416666666666700000
        232.833333333333300000
        198.437500000000000000)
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
    object QRLabel8: TQRLabel
      Left = 272
      Top = 88
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        719.666666666666700000
        232.833333333333300000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zaporedni'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel7: TQRLabel
      Left = 318
      Top = 88
      Width = 23
      Height = 17
      Size.Values = (
        44.979166666666670000
        841.375000000000000000
        232.833333333333300000
        60.854166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Opis'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel3: TQRLabel
      Left = 367
      Top = 88
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        971.020833333333300000
        232.833333333333300000
        68.791666666666670000)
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
    object QRLabel4: TQRLabel
      Left = 399
      Top = 88
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        1055.687500000000000000
        232.833333333333300000
        82.020833333333330000)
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
      Left = 454
      Top = 88
      Width = 74
      Height = 17
      Size.Values = (
        44.979166666666670000
        1201.208333333333000000
        232.833333333333300000
        195.791666666666700000)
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
    object QRLabel6: TQRLabel
      Left = 530
      Top = 88
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        1402.291666666667000000
        232.833333333333300000
        119.062500000000000000)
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
    object QRLabel10: TQRLabel
      Left = 638
      Top = 88
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        1688.041666666667000000
        232.833333333333300000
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
  object QRBand1: TQRBand
    Left = 30
    Top = 279
    Width = 745
    Height = 40
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbSummary
    object QRShape2: TQRShape
      Left = 0
      Top = 5
      Width = 745
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        13.229166666666670000
        1971.145833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr1: TQRExpr
      Left = 460
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1217.083333333333000000
        31.750000000000000000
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
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlRacuniDolg.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object QRGroup1: TQRGroup
    Left = 30
    Top = 155
    Width = 745
    Height = 10
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = True
    Size.Values = (
      26.458333333333330000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlRacuniDolg.OBRAT'
    FooterBand = QRBand2
    Master = Owner
    ReprintOnNewPage = False
  end
  object QRBand2: TQRBand
    Left = 30
    Top = 249
    Width = 745
    Height = 30
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      79.375000000000000000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRShape3: TQRShape
      Left = 0
      Top = 2
      Width = 745
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        5.291666666666667000
        1971.145833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr2: TQRExpr
      Left = 460
      Top = 7
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1217.083333333333000000
        18.520833333333330000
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
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuniDolg.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object QRGroup2: TQRGroup
    Left = 30
    Top = 165
    Width = 745
    Height = 22
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      58.208333333333330000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlRacuniDolg.PARTNER'
    FooterBand = QRBand3
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText11: TQRDBText
      Left = 0
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlRacuniDolg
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
    Left = 30
    Top = 223
    Width = 745
    Height = 26
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      68.791666666666670000
      1971.145833333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRExpr3: TQRExpr
      Left = 460
      Top = 6
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1217.083333333333000000
        15.875000000000000000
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
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuniDolg.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRShape4: TQRShape
      Left = 0
      Top = 1
      Width = 745
      Height = 5
      Size.Values = (
        13.229166666666670000
        0.000000000000000000
        2.645833333333333000
        1971.145833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
  end
  object sqlRacuniDolg: TFDQuery
    OnCalcFields = sqlRacuniDolgCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DOKUMENT_ID, RA' +
        'CUNI.HOTEL_PROST,'
      
        '       decode(RACUNI.DAVCNASTEVILKA,99,'#39'Zaklju'#269'en'#39','#39'DOLG'#39') as OP' +
        'IS,'
      
        '       decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'IME_GOSTA,'
      '       PARTNER.NAZIV as PARTNER,'
      
        '       RACUNI.PROSTOR_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM, R' +
        'ACUNI_PLACILA.ZNESEK,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV, STR_MESTO.NAZIV as OBRAT'
      
        'FROM RACUNI, RACUNI_PLACILA, GOST, OSEBJE, STR_MESTO, PARTNER, O' +
        'BRACUN'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      
        '      decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PART' +
        'NER_ID) = PARTNER.PARTNER_ID(+) AND'
      
        '      (decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PAR' +
        'TNER_ID) in (441469,441470,40934) OR 0 = :P_ID) AND'
      '      RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      RACUNI.STATUS in (1, 2) AND'
      '      NVL (RACUNI.DAVCNASTEVILKA, 0) <> 99 AND'
      '      RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID AND'
      '      RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = :Tip_dolg AND'
      
        '      RACUNI.DATUM_RACUNA BETWEEN OBRACUN.DATUM_URA_OD AND DATUM' +
        '_URA_DO AND '
      '      OBRACUN.OBRAT_ID = RACUNI.OBRAT_ID AND '
      '      OBRACUN.DATUM >= :DatumOd AND'
      '      OBRACUN.DATUM <= :DatumDo'
      
        'order by RACUNI.OBRAT_ID, PARTNER.NAZIV, IME_GOSTA, RACUNI.DOKUM' +
        'ENT_ID'
      '')
    Left = 80
    Top = 22
    ParamData = <
      item
        Name = 'P_ID'
        DataType = ftInteger
      end
      item
        Name = 'Tip_dolg'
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
    object sqlRacuniDolgIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlRacuniDolgPARTNER: TStringField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlRacuniDolgDOKUMENT_ID: TStringField
      DisplayLabel = 'Dokument'
      FieldName = 'DOKUMENT_ID'
    end
    object sqlRacuniDolgRACUN_ID: TFloatField
      DisplayLabel = 'Ra'#269'un'
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniDolgOpis_zapored2: TStringField
      DisplayLabel = 'Zaporedni'
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Calculated = True
    end
    object sqlRacuniDolgOPIS: TStringField
      DisplayLabel = 'Opis'
      FieldName = 'OPIS'
      Size = 9
    end
    object sqlRacuniDolgPROSTOR_ID: TFloatField
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlRacuniDolgDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
    end
    object sqlRacuniDolgZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniDolgNAZIV: TStringField
      DisplayLabel = 'Receptor'
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlRacuniDolgOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlRacuniDolgOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlRacuniDolgRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Visible = False
    end
    object sqlRacuniDolgOpis_vrsta2: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Visible = False
      Calculated = True
    end
    object sqlRacuniDolgHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
      Visible = False
    end
  end
  object sqlDolg: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DOKUMENT_ID, RA' +
        'CUNI.HOTEL_PROST,'
      
        '       decode(RACUNI.DAVCNASTEVILKA,99,'#39'Zaklju'#269'en'#39','#39'DOLG'#39') as OP' +
        'IS,'
      
        '       decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'IME_GOSTA,'
      '       PARTNER.NAZIV as PARTNER,'
      
        '       RACUNI.PROSTOR_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM, R' +
        'ACUNI_PLACILA.ZNESEK,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV, STR_MESTO.NAZIV as OBRAT'
      
        'FROM RACUNI, RACUNI_PLACILA, GOST, OSEBJE, STR_MESTO, PARTNER, O' +
        'BRACUN'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      
        '      decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PART' +
        'NER_ID) = PARTNER.PARTNER_ID(+) AND'
      
        '      (decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PAR' +
        'TNER_ID) in (441469,441470,40934) OR 0 = :P_ID) AND'
      '      RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      RACUNI.STATUS in (1, 2) AND'
      '      NVL (RACUNI.DAVCNASTEVILKA, 0) <> 99 AND'
      '      RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID AND'
      '      RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = :Tip_dolg AND'
      
        '      RACUNI.DATUM_RACUNA BETWEEN OBRACUN.DATUM_URA_OD AND DATUM' +
        '_URA_DO AND '
      '      OBRACUN.OBRAT_ID = RACUNI.OBRAT_ID AND '
      '      OBRACUN.DATUM >= :DatumOd AND'
      '      OBRACUN.DATUM <= :DatumDo'
      
        'order by RACUNI.OBRAT_ID, PARTNER.NAZIV, IME_GOSTA, RACUNI.DOKUM' +
        'ENT_ID'
      '')
    Left = 192
    Top = 20
    ParamData = <
      item
        Name = 'P_ID'
      end
      item
        Name = 'Tip_dolg'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
      end
      item
        Name = 'DatumDo'
      end>
  end
  object sqlAll: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DOKUMENT_ID, RA' +
        'CUNI.HOTEL_PROST,'
      
        '       decode(RACUNI.DAVCNASTEVILKA,99,'#39'Zaklju'#269'en'#39','#39'DOLG'#39') as OP' +
        'IS,'
      
        '       decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'IME_GOSTA,'
      '       PARTNER.NAZIV as PARTNER,'
      
        '       RACUNI.PROSTOR_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM, R' +
        'ACUNI_PLACILA.ZNESEK,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV, STR_MESTO.NAZIV as OBRAT'
      
        'FROM RACUNI, RACUNI_PLACILA, GOST, OSEBJE, STR_MESTO, PARTNER, O' +
        'BRACUN'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      
        '      decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PART' +
        'NER_ID) = PARTNER.PARTNER_ID(+) AND'
      
        '      (decode(RACUNI.PARTNER_ID,0, RACUNI.SKUPINA_ID, RACUNI.PAR' +
        'TNER_ID) in (441469,441470,40934) OR 0 = :P_ID) AND'
      '      RACUNI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      RACUNI.STATUS in (1, 2) AND'
      '      NVL(SUBSTR(RACUNI.OPOMBA,1,6),'#39' '#39') <> '#39'Storno'#39' AND'
      '      RACUNI.RACUN_ID = RACUNI_PLACILA.RACUN_ID AND'
      '      RACUNI.RACUN_ZAP = RACUNI_PLACILA.RACUN_ZAP AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = :Tip_dolg AND'
      
        '      RACUNI.DATUM_RACUNA BETWEEN OBRACUN.DATUM_URA_OD AND DATUM' +
        '_URA_DO AND '
      '      OBRACUN.OBRAT_ID = RACUNI.OBRAT_ID AND '
      '      OBRACUN.DATUM >= :DatumOd AND'
      '      OBRACUN.DATUM <= :DatumDo'
      
        'order by RACUNI.OBRAT_ID, PARTNER.NAZIV, IME_GOSTA, RACUNI.DOKUM' +
        'ENT_ID'
      '')
    Left = 254
    Top = 20
    ParamData = <
      item
        Name = 'P_ID'
      end
      item
        Name = 'Tip_dolg'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
      end
      item
        Name = 'DatumDo'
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
