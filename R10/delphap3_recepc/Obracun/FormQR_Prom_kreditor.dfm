object QR_Prom_kreditor: TQR_Prom_kreditor
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  BeforePrint = QR_Prom_kreditorBeforePrint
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
  OnNeedData = QR_Prom_kreditorNeedData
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
  object PageFooterBand1: TQRBand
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
      Left = 228
      Top = 22
      Width = 190
      Height = 20
      Size.Values = (
        52.916666666666670000
        603.250000000000000000
        58.208333333333330000
        502.708333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PROMET KREDITORJEV'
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
      Left = 0
      Top = 76
      Width = 24
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        201.083333333333300000
        63.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = #352'ifra'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel2: TQRLabel
      Left = 52
      Top = 76
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        137.583333333333300000
        201.083333333333300000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv kreditorja'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 254
      Top = 76
      Width = 36
      Height = 17
      Size.Values = (
        44.979166666666670000
        672.041666666666700000
        201.083333333333300000
        95.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Gostov'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 288
      Top = 76
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        762.000000000000000000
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
        10.583333333333300000
        0.000000000000000000
        254.000000000000000000
        1899.708333333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel3: TQRLabel
      Left = 352
      Top = 76
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        931.333333333333300000
        201.083333333333300000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Promet'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 544
      Top = 76
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1439.333333333333000000
        201.083333333333300000
        140.229166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Hotel. stor.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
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
    object QRLabel10: TQRLabel
      Left = 24
      Top = 76
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        63.500000000000000000
        201.083333333333300000
        84.666666666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Ra'#269'un'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel20: TQRLabel
      Left = 400
      Top = 76
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1058.333333333333000000
        201.083333333333300000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Popust'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel21: TQRLabel
      Left = 434
      Top = 76
      Width = 35
      Height = 17
      Size.Values = (
        44.979166666666670000
        1148.291666666667000000
        201.083333333333300000
        92.604166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = '% pop.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel22: TQRLabel
      Left = 472
      Top = 76
      Width = 64
      Height = 17
      Size.Values = (
        44.979166666666670000
        1248.833333333333000000
        201.083333333333300000
        169.333333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Povp. promet'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel23: TQRLabel
      Left = 604
      Top = 76
      Width = 57
      Height = 17
      Size.Values = (
        44.979166666666670000
        1598.083333333333000000
        201.083333333333300000
        150.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Dodat. stor.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel24: TQRLabel
      Left = 656
      Top = 76
      Width = 58
      Height = 17
      Size.Values = (
        44.979166666666700000
        1735.666666666670000000
        201.083333333333000000
        153.458333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'Neto no'#269'itve'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object GroupPartner: TQRGroup
    Left = 38
    Top = 145
    Width = 718
    Height = 24
    AlignToBottom = False
    BeforePrint = GroupPartnerBeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      63.500000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlProm_kred.PARTNER_ID'
    FooterBand = SkupPartner
    Master = SubDetail_racun
    ReprintOnNewPage = False
    object QRDBText10: TQRDBText
      Left = 0
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666700000
        0.000000000000000000
        7.937500000000000000
        132.291666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'PARTNER_ID'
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
    object QRDBText11: TQRDBText
      Left = 52
      Top = 3
      Width = 200
      Height = 17
      Size.Values = (
        44.979166666666700000
        137.583333333333000000
        7.937500000000000000
        529.166666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'NAZIV'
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
    object QRShape2: TQRShape
      Left = 0
      Top = 0
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        0.000000000000000000
        1899.708333333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
  end
  object SkupPartner: TQRBand
    Left = 38
    Top = 341
    Width = 718
    Height = 38
    AlignToBottom = False
    BeforePrint = SkupPartnerBeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      100.541666666666700000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRDBText8: TQRDBText
      Left = 0
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666700000
        0.000000000000000000
        7.937500000000000000
        132.291666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'PARTNER_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 52
      Top = 3
      Width = 200
      Height = 17
      Size.Values = (
        44.979166666666700000
        137.583333333333000000
        7.937500000000000000
        529.166666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object K_Gostov: TQRExpr
      Left = 256
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        677.333333333333000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Gostov)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object K_Nocitev: TQRExpr
      Left = 288
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        762.000000000000000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Nocitev)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object K_BRUTO: TQRExpr
      Left = 322
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        851.958333333333000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.BRUTO)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel11: TQRLabel
      Left = 26
      Top = 3
      Width = 86
      Height = 17
      Size.Values = (
        44.979166666666670000
        68.791666666666670000
        7.937500000000000000
        227.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupaj kreditor'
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
    object QRExpr5: TQRExpr
      Left = 384
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666700000
        1016.000000000000000000
        7.937500000000000000
        132.291666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Popust)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr6: TQRExpr
      Left = 530
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1402.291666666670000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Prom_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr7: TQRExpr
      Left = 592
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1566.333333333330000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Prom_D)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr11: TQRExpr
      Left = 654
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1730.375000000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Master = SubDetail_racun
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.N_Prom_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel16: TQRLabel
      Left = 436
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        1153.583333333330000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'QRLabel16'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel17: TQRLabel
      Left = 468
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1238.250000000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'QRLabel16'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRMemo1: TQRMemo
      Left = 72
      Top = 18
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        190.500000000000000000
        47.625000000000000000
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
  end
  object QRBand1: TQRBand
    Left = 38
    Top = 379
    Width = 718
    Height = 40
    AlignToBottom = False
    BeforePrint = QRBand1BeforePrint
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
      Width = 43
      Height = 16
      Size.Values = (
        42.333333333333330000
        0.000000000000000000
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
      Left = 256
      Top = 12
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        677.333333333333000000
        31.750000000000000000
        79.375000000000000000)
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Gostov)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 288
      Top = 12
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        762.000000000000000000
        31.750000000000000000
        79.375000000000000000)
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Nocitev)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
      Left = 322
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        851.958333333333000000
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.BRUTO)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr4: TQRExpr
      Left = 384
      Top = 12
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666700000
        1016.000000000000000000
        31.750000000000000000
        132.291666666667000000)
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Popust)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr8: TQRExpr
      Left = 530
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1402.291666666670000000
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Prom_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr9: TQRExpr
      Left = 592
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1566.333333333330000000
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.Prom_D)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr10: TQRExpr
      Left = 654
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1730.375000000000000000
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
      Master = SubDetail_racun
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlProm_kred.N_Prom_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRShape3: TQRShape
      Left = 0
      Top = 2
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        5.291666666666670000
        1899.708333333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel18: TQRLabel
      Left = 436
      Top = 12
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        1153.583333333330000000
        31.750000000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'QRLabel16'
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
    object QRLabel19: TQRLabel
      Left = 468
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1238.250000000000000000
        31.750000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'QRLabel16'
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
  object SubDetail_stor: TQRSubDetail
    Left = 38
    Top = 213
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
    Master = SubDetail_racun
    DataSet = sqlStorRacun
    FooterBand = NogaStoritev
    HeaderBand = GlavaStor
    PrintBefore = False
    PrintIfEmpty = False
    object Storitev: TQRDBText
      Left = 72
      Top = 1
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        190.500000000000000000
        2.645833333333333000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlStorRacun
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object Kolicina: TQRDBText
      Left = 368
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        973.666666666667000000
        2.645833333333330000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStorRacun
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
      Left = 430
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666700000
        1137.708333333330000000
        2.645833333333330000
        211.666666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStorRacun
      DataField = 'Cena_sit'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object Vrednost: TQRDBText
      Left = 520
      Top = 1
      Width = 100
      Height = 17
      Size.Values = (
        44.979166666666700000
        1375.833333333330000000
        2.645833333333330000
        264.583333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStorRacun
      DataField = 'VREDNOST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object NogaStoritev: TQRBand
    Left = 38
    Top = 231
    Width = 718
    Height = 36
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      95.250000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object Skupaj: TQRLabel
      Left = 416
      Top = 3
      Width = 72
      Height = 17
      Size.Values = (
        44.979166666666670000
        1100.666666666667000000
        7.937500000000000000
        190.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupaj storitve'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object SkupStor: TQRExpr
      Left = 520
      Top = 3
      Width = 100
      Height = 17
      Size.Values = (
        44.979166666666700000
        1375.833333333330000000
        7.937500000000000000
        264.583333333333000000)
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
      Master = SubDetail_stor
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlStorRacun.VREDNOST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object GlavaStor: TQRBand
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
    BandType = rbGroupHeader
    object QRLabel9: TQRLabel
      Left = 24
      Top = 2
      Width = 51
      Height = 17
      Size.Values = (
        44.979166666666670000
        63.500000000000000000
        5.291666666666667000
        134.937500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'STORITVE'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel12: TQRLabel
      Left = 396
      Top = 2
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1047.750000000000000000
        5.291666666666667000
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
    object QRLabel14: TQRLabel
      Left = 484
      Top = 2
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        1280.583333333333000000
        5.291666666666667000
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
    object QRLabel15: TQRLabel
      Left = 584
      Top = 2
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1545.166666666667000000
        5.291666666666667000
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
  end
  object SubDetail_racun: TQRSubDetail
    Left = 38
    Top = 169
    Width = 718
    Height = 24
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      63.500000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Master = Owner
    DataSet = frmProm_kreditor.sqlProm_kred
    PrintBefore = False
    PrintIfEmpty = False
    object QRDBText7: TQRDBText
      Left = 24
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        63.500000000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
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
    object QRDBText3: TQRDBText
      Left = 256
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        677.333333333333000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Gostov'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText4: TQRDBText
      Left = 288
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        762.000000000000000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Nocitev'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 322
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        851.958333333333000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'BRUTO'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 386
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666700000
        1021.291666666670000000
        7.937500000000000000
        132.291666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Popust'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 436
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666700000
        1153.583333333330000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Proc_pop'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText2: TQRDBText
      Left = 468
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1238.250000000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Povp_prom'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText12: TQRDBText
      Left = 530
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1402.291666666670000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Prom_H'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText13: TQRDBText
      Left = 592
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1566.333333333330000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'Prom_D'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText14: TQRDBText
      Left = 654
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        1730.375000000000000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = frmProm_kreditor.sqlProm_kred
      DataField = 'N_Prom_H'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object SubDetail_SumStor: TQRSubDetail
    Left = 38
    Top = 287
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
    Master = SubDetail_racun
    DataSet = sqlSumStor
    FooterBand = NogaSumStor
    HeaderBand = GlavaSumStor
    PrintBefore = False
    PrintIfEmpty = False
    object QRDBText15: TQRDBText
      Left = 72
      Top = 1
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        190.500000000000000000
        2.645833333333333000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlSumStor
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText16: TQRDBText
      Left = 368
      Top = 1
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666700000
        973.666666666667000000
        2.645833333333330000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlSumStor
      DataField = 'KOLICINA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText17: TQRDBText
      Left = 430
      Top = 1
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666700000
        1137.708333333330000000
        2.645833333333330000
        211.666666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlSumStor
      DataField = 'Cena_sit'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText18: TQRDBText
      Left = 520
      Top = 1
      Width = 100
      Height = 17
      Size.Values = (
        44.979166666666700000
        1375.833333333330000000
        2.645833333333330000
        264.583333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlSumStor
      DataField = 'VREDNOST'
      OnPrint = QRDBText18Print
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object NogaSumStor: TQRBand
    Left = 38
    Top = 305
    Width = 718
    Height = 36
    AfterPrint = NogaSumStorAfterPrint
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      95.250000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRLabel29: TQRLabel
      Left = 416
      Top = 3
      Width = 72
      Height = 17
      Size.Values = (
        44.979166666666670000
        1100.666666666667000000
        7.937500000000000000
        190.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupaj storitve'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel30: TQRLabel
      Left = 520
      Top = 3
      Width = 100
      Height = 17
      Size.Values = (
        44.979166666666700000
        1375.833333333330000000
        7.937500000000000000
        264.583333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'QRLabel30'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRLabel30Print
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object GlavaSumStor: TQRBand
    Left = 38
    Top = 267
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
    BandType = rbGroupHeader
    object QRLabel25: TQRLabel
      Left = 24
      Top = 2
      Width = 51
      Height = 17
      Size.Values = (
        44.979166666666670000
        63.500000000000000000
        5.291666666666667000
        134.937500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'STORITVE'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel26: TQRLabel
      Left = 396
      Top = 2
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        1047.750000000000000000
        5.291666666666667000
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
    object QRLabel27: TQRLabel
      Left = 484
      Top = 2
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        1280.583333333333000000
        5.291666666666667000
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
    object QRLabel28: TQRLabel
      Left = 584
      Top = 2
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1545.166666666667000000
        5.291666666666667000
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
  end
  object sqlStorRacun: TFDQuery
    OnCalcFields = sqlStorRacunCalcFields
    MasterSource = dsProm_kred
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost'
      ' from RACUN_STORITVE,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.STATUS<>3 and'
      '       RACUN_STORITVE.RACUN_ID= :RACUN_ID  and'
      '       RACUN_STORITVE.VRSTA_STORITVE=3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,'
      '          STORITEV.NAZIV,RACUN_STORITVE.CENA_SIT)'
      'union'
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost'
      ' from RACUN_STORITVE,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.STATUS<>3 and'
      '       RACUN_STORITVE.RACUN_ID= :RACUN_ID and'
      '       RACUN_STORITVE.VRSTA_STORITVE<>3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,'
      '          STORITEV.NAZIV)'
      '')
    Left = 226
    Top = 8
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
      end>
    object sqlStorRacunVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStorRacunSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStorRacunNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStorRacunKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStorRacunCena_sit: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_sit'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStorRacunVREDNOST: TFloatField
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsProm_kred: TDataSource
    DataSet = frmProm_kreditor.sqlProm_kred
    Left = 136
    Top = 16
  end
  object sqlSumStor: TFDQuery
    OnCalcFields = sqlSumStorCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost'
      ' from RACUN_STORITVE,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.STATUS<>3 and'
      '       RACUN_STORITVE.RACUN_ID in (:Racuni) and'
      '       RACUN_STORITVE.VRSTA_STORITVE=3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,'
      '          STORITEV.NAZIV,RACUN_STORITVE.CENA_SIT)'
      'union'
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost'
      ' from RACUN_STORITVE,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.STATUS<>3 and'
      '       RACUN_STORITVE.RACUN_ID in (:Racuni) and'
      '       RACUN_STORITVE.VRSTA_STORITVE<>3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,'
      '          STORITEV.NAZIV)'
      '')
    Left = 328
    Top = 6
    ParamData = <
      item
        Name = 'Racuni'
        DataType = ftString
      end
      item
        Name = 'Racuni'
        DataType = ftString
      end>
    object sqlSumStorVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlSumStorSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlSumStorNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlSumStorKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlSumStorVREDNOST: TFloatField
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSumStorCena_sit: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_sit'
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
