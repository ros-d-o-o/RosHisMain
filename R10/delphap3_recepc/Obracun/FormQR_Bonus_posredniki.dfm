object QR_Bonus_posredniki: TQR_Bonus_posredniki
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  BeforePrint = QR_Bonus_posrednikiBeforePrint
  DataSet = sqlPosredniki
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
    Top = 141
    Width = 718
    Height = 28
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      74.083333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRDBText2: TQRDBText
      Left = 1
      Top = 2
      Width = 188
      Height = 17
      Size.Values = (
        44.979166666666670000
        2.645833333333333000
        5.291666666666667000
        497.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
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
    object QRDBText5: TQRDBText
      Left = 646
      Top = 2
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        5.291666666666667000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'BONUS'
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
      Left = 193
      Top = 2
      Width = 150
      Height = 17
      Size.Values = (
        44.979166666666670000
        510.645833333333300000
        5.291666666666667000
        396.875000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'NAS_ULICA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 345
      Top = 2
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        912.812500000000000000
        5.291666666666667000
        164.041666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'NAS_POSTA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText3: TQRDBText
      Left = 409
      Top = 2
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        1082.145833333333000000
        5.291666666666667000
        164.041666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'NAS_KRAJ'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText4: TQRDBText
      Left = 489
      Top = 2
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        1293.812500000000000000
        5.291666666666667000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'DRZAVA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 537
      Top = 2
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        1420.812500000000000000
        5.291666666666667000
        164.041666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPosredniki
      DataField = 'STATUS'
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
    Top = 373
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
    Height = 103
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      272.520833333333300000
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
      Left = 264
      Top = 22
      Width = 207
      Height = 20
      Size.Values = (
        52.916666666666670000
        698.500000000000000000
        58.208333333333330000
        547.687500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'ANALIZA BONUS SISTEMA'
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
      Left = 1
      Top = 74
      Width = 104
      Height = 17
      Size.Values = (
        44.979166666666670000
        2.645833333333333000
        195.791666666666700000
        275.166666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Ime gosta - posrednik'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape1: TQRShape
      Left = 0
      Top = 94
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        248.708333333333300000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel17: TQRLabel
      Left = 193
      Top = 74
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        510.645833333333300000
        195.791666666666700000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naslov'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 345
      Top = 74
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        912.812500000000000000
        195.791666666666700000
        74.083333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Po'#353'ta'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 407
      Top = 74
      Width = 58
      Height = 17
      Size.Values = (
        44.979166666666670000
        1076.854166666667000000
        195.791666666666700000
        153.458333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Naziv po'#353'te'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel11: TQRLabel
      Left = 489
      Top = 74
      Width = 36
      Height = 17
      Size.Values = (
        44.979166666666670000
        1293.812500000000000000
        195.791666666666700000
        95.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Dr'#382'ava'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel12: TQRLabel
      Left = 535
      Top = 74
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        1415.520833333333000000
        195.791666666666700000
        164.041666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Status gosta'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel13: TQRLabel
      Left = 648
      Top = 74
      Width = 66
      Height = 17
      Size.Values = (
        44.979166666666670000
        1714.500000000000000000
        195.791666666666700000
        174.625000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'Bonus'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object QRSubDetail1: TQRSubDetail
    Left = 38
    Top = 213
    Width = 718
    Height = 22
    AlignToBottom = False
    BeforePrint = QRSubDetail1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      58.208333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Master = Owner
    DataSet = sqlGosti
    FooterBand = GroupFooterBand1
    HeaderBand = GroupHeaderBand1
    PrintBefore = False
    PrintIfEmpty = False
    object QRDBText8: TQRDBText
      Left = 11
      Top = 2
      Width = 128
      Height = 17
      Size.Values = (
        44.979166666666670000
        29.104166666666670000
        5.291666666666667000
        338.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'NAZIV'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText14: TQRDBText
      Left = 143
      Top = 2
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        378.354166666666700000
        5.291666666666667000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'PRIJAVA_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText15: TQRDBText
      Left = 219
      Top = 2
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
        5.291666666666667000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'NOCITVE'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText16: TQRDBText
      Left = 265
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'ZNESEK'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText17: TQRDBText
      Left = 341
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        902.229166666666700000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText18: TQRDBText
      Left = 417
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'PROMET_H'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText19: TQRDBText
      Left = 493
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1304.395833333333000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'PROMET_D'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText20: TQRDBText
      Left = 569
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1505.479166666667000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'PROMET_Z'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText21: TQRDBText
      Left = 181
      Top = 2
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
        5.291666666666667000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'PROSTOR_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 646
      Top = 2
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        5.291666666666667000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'Bonus'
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
    Top = 235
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
    object QRShape3: TQRShape
      Left = 218
      Top = 2
      Width = 500
      Height = 4
      Size.Values = (
        10.583333333333330000
        576.791666666666700000
        5.291666666666667000
        1322.916666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr7: TQRExpr
      Left = 219
      Top = 10
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
        26.458333333333330000
        111.125000000000000000)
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
      Master = QRSubDetail1
      OnPrint = QRExpr7Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.NOCITVE)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr8: TQRExpr
      Left = 265
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        26.458333333333330000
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
      Master = QRSubDetail1
      OnPrint = QRExpr8Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr9: TQRExpr
      Left = 341
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        902.229166666666700000
        26.458333333333330000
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
      Master = QRSubDetail1
      OnPrint = QRExpr9Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr10: TQRExpr
      Left = 417
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        26.458333333333330000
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
      Master = QRSubDetail1
      OnPrint = QRExpr10Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.PROMET_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr11: TQRExpr
      Left = 493
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1304.395833333333000000
        26.458333333333330000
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
      Master = QRSubDetail1
      OnPrint = QRExpr11Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.PROMET_D)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr12: TQRExpr
      Left = 569
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1505.479166666667000000
        26.458333333333330000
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
      Master = QRSubDetail1
      OnPrint = QRExpr12Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.PROMET_Z)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr13: TQRExpr
      Left = 646
      Top = 10
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        26.458333333333330000
        185.208333333333300000)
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
      Master = QRSubDetail1
      OnPrint = QRExpr13Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlGosti.BONUS)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object GroupHeaderBand1: TQRBand
    Left = 38
    Top = 169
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
    BandType = rbGroupHeader
    object QRLabel14: TQRLabel
      Left = 1
      Top = 10
      Width = 145
      Height = 17
      Size.Values = (
        44.979166666666670000
        2.645833333333333000
        26.458333333333330000
        383.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Seznam posredovanih gostov'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsUnderline]
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel21: TQRLabel
      Left = 11
      Top = 25
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        29.104166666666670000
        66.145833333333330000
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
    object QRLabel25: TQRLabel
      Left = 143
      Top = 25
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        378.354166666666700000
        66.145833333333330000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Prijava'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel26: TQRLabel
      Left = 181
      Top = 25
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
        66.145833333333330000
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
    object QRLabel27: TQRLabel
      Left = 228
      Top = 25
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        603.250000000000000000
        66.145833333333330000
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
    object QRLabel28: TQRLabel
      Left = 310
      Top = 25
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        820.208333333333300000
        66.145833333333330000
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
    object QRLabel29: TQRLabel
      Left = 386
      Top = 25
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1021.291666666667000000
        66.145833333333330000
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
    object QRLabel30: TQRLabel
      Left = 446
      Top = 25
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1180.041666666667000000
        66.145833333333330000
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
    object QRLabel31: TQRLabel
      Left = 520
      Top = 25
      Width = 57
      Height = 17
      Size.Values = (
        44.979166666666670000
        1375.833333333333000000
        66.145833333333330000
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
    object QRLabel32: TQRLabel
      Left = 582
      Top = 25
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1539.875000000000000000
        66.145833333333330000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Termalne stor.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel33: TQRLabel
      Left = 648
      Top = 25
      Width = 66
      Height = 17
      Size.Values = (
        44.979166666666670000
        1714.500000000000000000
        66.145833333333330000
        174.625000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'Bonus'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object QRSubDetail2: TQRSubDetail
    Left = 38
    Top = 311
    Width = 718
    Height = 22
    AlignToBottom = False
    BeforePrint = QRSubDetail2BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      58.208333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Master = Owner
    DataSet = sqlRacuni
    FooterBand = GroupFooterBand2
    HeaderBand = GroupHeaderBand2
    PrintBefore = False
    PrintIfEmpty = False
    object QRDBText10: TQRDBText
      Left = 143
      Top = 2
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        378.354166666666700000
        5.291666666666667000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'RACUN_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText11: TQRDBText
      Left = 219
      Top = 2
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
        5.291666666666667000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'NOCITVE'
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
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'ZNESEK'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText13: TQRDBText
      Left = 341
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        902.229166666666700000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'POPUST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText22: TQRDBText
      Left = 417
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'PROMET_H'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText23: TQRDBText
      Left = 493
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1304.395833333333000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'PROMET_D'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText24: TQRDBText
      Left = 569
      Top = 2
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1505.479166666667000000
        5.291666666666667000
        198.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'PROMET_Z'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText25: TQRDBText
      Left = 646
      Top = 2
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        5.291666666666667000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'Bonus'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText26: TQRDBText
      Left = 181
      Top = 2
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
        5.291666666666667000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuni
      DataField = 'PROSTOR_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object GroupFooterBand2: TQRBand
    Left = 38
    Top = 333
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
      Left = 0
      Top = 30
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        79.375000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRShape5: TQRShape
      Left = 218
      Top = 2
      Width = 500
      Height = 4
      Size.Values = (
        10.583333333333330000
        576.791666666666700000
        5.291666666666667000
        1322.916666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr14: TQRExpr
      Left = 219
      Top = 10
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
        26.458333333333330000
        111.125000000000000000)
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
      Master = QRSubDetail2
      OnPrint = QRExpr14Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.NOCITVE)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr15: TQRExpr
      Left = 265
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        701.145833333333300000
        26.458333333333330000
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
      Master = QRSubDetail2
      OnPrint = QRExpr15Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.ZNESEK)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr16: TQRExpr
      Left = 341
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        902.229166666666700000
        26.458333333333330000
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
      Master = QRSubDetail2
      OnPrint = QRExpr16Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.POPUST)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr17: TQRExpr
      Left = 417
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        26.458333333333330000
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
      Master = QRSubDetail2
      OnPrint = QRExpr17Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.PROMET_H)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr18: TQRExpr
      Left = 493
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1304.395833333333000000
        26.458333333333330000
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
      Master = QRSubDetail2
      OnPrint = QRExpr18Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.PROMET_D)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr19: TQRExpr
      Left = 569
      Top = 10
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        1505.479166666667000000
        26.458333333333330000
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
      Master = QRSubDetail2
      OnPrint = QRExpr19Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.PROMET_Z)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr20: TQRExpr
      Left = 646
      Top = 10
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1709.208333333333000000
        26.458333333333330000
        185.208333333333300000)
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
      Master = QRSubDetail2
      OnPrint = QRExpr20Print
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuni.BONUS)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object GroupHeaderBand2: TQRBand
    Left = 38
    Top = 267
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
    BandType = rbGroupHeader
    object QRLabel16: TQRLabel
      Left = 1
      Top = 10
      Width = 153
      Height = 17
      Size.Values = (
        44.979166666666670000
        2.645833333333333000
        26.458333333333330000
        404.812500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Seznam posrednikovih ra'#269'unov'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsUnderline]
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel1: TQRLabel
      Left = 143
      Top = 25
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        378.354166666666700000
        66.145833333333330000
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
    object QRLabel3: TQRLabel
      Left = 181
      Top = 25
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
        66.145833333333330000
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
      Left = 228
      Top = 25
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        603.250000000000000000
        66.145833333333330000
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
    object QRLabel6: TQRLabel
      Left = 310
      Top = 25
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        820.208333333333300000
        66.145833333333330000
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
    object QRLabel8: TQRLabel
      Left = 386
      Top = 25
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1021.291666666667000000
        66.145833333333330000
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
    object QRLabel9: TQRLabel
      Left = 446
      Top = 25
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1180.041666666667000000
        66.145833333333330000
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
    object QRLabel15: TQRLabel
      Left = 520
      Top = 25
      Width = 57
      Height = 17
      Size.Values = (
        44.979166666666670000
        1375.833333333333000000
        66.145833333333330000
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
    object QRLabel20: TQRLabel
      Left = 582
      Top = 25
      Width = 70
      Height = 17
      Size.Values = (
        44.979166666666670000
        1539.875000000000000000
        66.145833333333330000
        185.208333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Termalne stor.'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel22: TQRLabel
      Left = 648
      Top = 25
      Width = 66
      Height = 17
      Size.Values = (
        44.979166666666670000
        1714.500000000000000000
        66.145833333333330000
        174.625000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Caption = 'Bonus'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object sqlPosredniki: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select distinct PRIJAVA_POSREDNIK.GOST_ID, GOST.NAZIV,'
      #9'   GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, '
      
        #9'   DRZAVA.OZNAKA Drzava, STATUS_GOSTA.NAZIV as Status, GOST.BON' +
        'US'
      'from PRIJAVA_POSREDNIK, GOST, DRZAVA,STATUS_GOSTA '
      'where PRIJAVA_POSREDNIK.GOST_ID = GOST.GOST_ID '
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID'
      '')
    Left = 112
    Top = 18
    object sqlPosrednikiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlPosrednikiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlPosrednikiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlPosrednikiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlPosrednikiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlPosrednikiDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlPosrednikiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlPosrednikiBONUS: TFloatField
      FieldName = 'BONUS'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlGosti: TFDQuery
    OnCalcFields = sqlGostiCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select PRIJAVA_POSREDNIK.PRIJAVA_ID, GOST.GOST_ID, GOST.NAZIV, P' +
        'REMESTITEV.PROSTOR_ID,'
      '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      '       DRZAVA.OZNAKA Drzava, STATUS_GOSTA.NAZIV as Status,'
      
        '       Sum(nvl(ZNESEK_RACUNA,0)) as Znesek, Sum(nvl(Popust,0)) a' +
        's Popust,'
      
        '       Sum(nvl(NOCITVE,0)) as Nocitve, Sum(nvl(PROMET_H,0)) as P' +
        'romet_H,'
      '       Sum(nvl(PROMET_D,0)) as Promet_D,'
      '       Sum(nvl(PROMET_Z,0))  as Promet_Z'
      
        'from PRIJAVA_POSREDNIK, PRIJAVA, GOST, DRZAVA,STATUS_GOSTA, PREM' +
        'ESTITEV,'
      '('
      
        'select RACUNI.PRIJAVA_ID,RACUNI.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA' +
        ','
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+'
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+'
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        '        nvl(S.NOCITVE,0) as NOCITVE, nvl(S.PROMET_H,0) as PROMET' +
        '_H,'
      '        nvl(S.PROMET_D,0)+nvl(S.PROMET_G,0) as PROMET_D,'
      '        nvl(S.PROMET_ZS,0)+nvl(S.PROMET_Z,0) as PROMET_Z'
      'from RACUNI,'
      '(select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITV' +
        'E.KOLICINA,0)) as Nocitve,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G'
      'from RACUN_STORITVE'
      'where RACUN_STORITVE.STATUS <> 3'
      'group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S'
      'where RACUNI.RACUN_ID = S.RACUN_ID(+)'
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+)'
      '  and RACUNI.STATUS <> 3) R'
      'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and PRIJAVA_POSREDNIK.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and PRIJAVA_POSREDNIK.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3'
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '  and PRIJAVA_POSREDNIK.PRIJAVA_ID = R.PRIJAVA_ID(+)'
      '  and PRIJAVA_POSREDNIK.GOST_ID = :GOST_ID'
      
        'group by PRIJAVA_POSREDNIK.PRIJAVA_ID, GOST.GOST_ID, GOST.NAZIV,' +
        ' PREMESTITEV.PROSTOR_ID,'
      '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ,'
      '       DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV'
      '')
    Left = 268
    Top = 18
    ParamData = <
      item
        Name = 'GOST_ID'
        DataType = ftFloat
      end>
    object sqlGostiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlGostiDRZAVA: TStringField
      FieldName = 'DRZAVA'
      Size = 5
    end
    object sqlGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlGostiZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiNOCITVE: TFloatField
      FieldName = 'NOCITVE'
    end
    object sqlGostiPROMET_H: TFloatField
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROMET_D: TFloatField
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROMET_Z: TFloatField
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGostiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlGostiBonus: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Bonus'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object dsPosredniki: TDataSource
    DataSet = sqlPosredniki
    Left = 182
    Top = 18
  end
  object sqlRacuni: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RAC.*,PREMESTITEV.PROSTOR_ID from ('
      'select RACUN_ID, PRIJAVA_ID,'
      
        #9'   Sum(ZNESEK_RACUNA) as Znesek, Sum(Popust) as Popust, Sum(-Bo' +
        'nus) as Bonus,'
      '       Sum(NOCITVE) as Nocitve, Sum(PROMET_H) as Promet_H, '
      '       Sum(PROMET_D) as Promet_D, '
      '       Sum(PROMET_Z)  as Promet_Z '
      'from ( '
      
        'select RACUNI.PRIJAVA_ID,RACUNI.RACUN_ID,RACUNI.ZNESEK_RACUNA,RA' +
        'CUNI.DOLG_RACUNA, '
      
        '       (nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_2,0)+ '
      
        '        nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.VR_PROC_POPUST' +
        '_4,0)+ '
      
        '        nvl(RACUNI.ZNESEK_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPUST_2' +
        ',0)+ '
      
        '        nvl(RACUNI.ZNESEK_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPUST_4' +
        ',0)) as Popust,'
      
        #9#9'decode(RACUNI.POPUST_ID_1,:Bonus_id,nvl(RACUNI.VR_PROC_POPUST_' +
        '1,0)+nvl(RACUNI.ZNESEK_POPUST_1,0),0) +  '
      
        #9#9'decode(RACUNI.POPUST_ID_2,:Bonus_id,nvl(RACUNI.VR_PROC_POPUST_' +
        '2,0)+nvl(RACUNI.ZNESEK_POPUST_2,0),0) +'
      
        #9#9'decode(RACUNI.POPUST_ID_3,:Bonus_id,nvl(RACUNI.VR_PROC_POPUST_' +
        '3,0)+nvl(RACUNI.ZNESEK_POPUST_3,0),0) +'
      
        #9#9'decode(RACUNI.POPUST_ID_4,:Bonus_id,nvl(RACUNI.VR_PROC_POPUST_' +
        '4,0)+nvl(RACUNI.ZNESEK_POPUST_4,0),0) as Bonus, '
      
        '        nvl(S.NOCITVE,0) as NOCITVE, nvl(S.PROMET_H,0) as PROMET' +
        '_H, '
      '        nvl(S.PROMET_D,0)+nvl(S.PROMET_G,0) as PROMET_D, '
      '        nvl(S.PROMET_ZS,0)+nvl(S.PROMET_Z,0) as PROMET_Z '
      'from RACUNI, '
      '(select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP, '
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITV' +
        'E.KOLICINA,0)) as Nocitve, '
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_H, '
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,5,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_D, '
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,6,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_ZS,'
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,7,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_Z, '
      
        '        sum(decode(RACUN_STORITVE.VRSTA_STORITVE,8,RACUN_STORITV' +
        'E.KOLICINA*RACUN_STORITVE.CENA_SIT,0)) as Promet_G '
      'from RACUN_STORITVE '
      'where RACUN_STORITVE.STATUS <> 3 '
      'group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S '
      'where RACUNI.RACUN_ID = S.RACUN_ID(+) '
      '  and RACUNI.RACUN_ZAP = S.RACUN_ZAP(+) '
      '  and RACUNI.STATUS <> 3'
      '  and RACUNI.GOST_ID = :GOST_ID'
      ') R '
      'group by RACUN_ID, PRIJAVA_ID'
      ') RAC, PREMESTITEV'
      'where RAC.BONUS<>0'
      '  and PREMESTITEV.PRIJAVA_ID = RAC.PRIJAVA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = 3 '
      '  and PREMESTITEV.STATUS = '#39'A'#39
      '')
    Left = 350
    Top = 20
    ParamData = <
      item
        Name = 'Bonus_id'
        DataType = ftInteger
        Value = 50
      end
      item
        Name = 'Bonus_id'
        DataType = ftInteger
        Value = 50
      end
      item
        Name = 'Bonus_id'
        DataType = ftInteger
        Value = 50
      end
      item
        Name = 'Bonus_id'
        DataType = ftInteger
        Value = 50
      end
      item
        Name = 'GOST_ID'
        DataType = ftFloat
      end>
    object sqlRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuniZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniPOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniBONUS: TFloatField
      FieldName = 'BONUS'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniNOCITVE: TFloatField
      FieldName = 'NOCITVE'
    end
    object sqlRacuniPROMET_H: TFloatField
      FieldName = 'PROMET_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniPROMET_D: TFloatField
      FieldName = 'PROMET_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniPROMET_Z: TFloatField
      FieldName = 'PROMET_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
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
