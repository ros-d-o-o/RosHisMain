object QR_Povezave: TQR_Povezave
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  BeforePrint = QR_PovezaveBeforePrint
  DataSet = sqlGosti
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
    Top = 156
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
    object ImeGosta: TQRDBText
      Left = 0
      Top = 1
      Width = 189
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        2.645833333333333000
        500.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'IMEGOSTA'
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
    object Drzava: TQRDBText
      Left = 198
      Top = 1
      Width = 27
      Height = 17
      Size.Values = (
        44.979166666666670000
        523.875000000000000000
        2.645833333333333000
        71.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'OZNAKA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object SobaGosta: TQRDBText
      Left = 240
      Top = 1
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        635.000000000000000000
        2.645833333333333000
        97.895833333333330000)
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
    object Datum_prih: TQRDBText
      Left = 290
      Top = 1
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        767.291666666666700000
        2.645833333333333000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'DAT_PRI'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object Datum_odh: TQRDBText
      Left = 350
      Top = 1
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        926.041666666666700000
        2.645833333333333000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'DAT_ODH'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 417
      Top = 1
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        2.645833333333333000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlGosti
      DataField = 'DAT_ROJSTVA'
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
    Top = 250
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
    Height = 99
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      261.937500000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageHeader
    object PageNumber: TQRSysData
      Left = 646
      Top = 4
      Width = 72
      Height = 19
      Size.Values = (
        50.270833333333330000
        1709.208333333333000000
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
    object QRShape1: TQRShape
      Left = 0
      Top = 95
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        251.354166666666700000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object Naslov: TQRLabel
      Left = 296
      Top = 9
      Width = 95
      Height = 17
      Size.Values = (
        44.979166666666670000
        783.166666666666700000
        23.812500000000000000
        251.354166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'SEZNAM GOSTOV'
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
    object QRLabel1: TQRLabel
      Left = 2
      Top = 79
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        5.291666666666667000
        209.020833333333300000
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
      Left = 198
      Top = 79
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        523.875000000000000000
        209.020833333333300000
        82.020833333333330000)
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
    object QRLabel3: TQRLabel
      Left = 240
      Top = 79
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        635.000000000000000000
        209.020833333333300000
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
    object QRLabel5: TQRLabel
      Left = 290
      Top = 79
      Width = 27
      Height = 17
      Size.Values = (
        44.979166666666670000
        767.291666666666700000
        209.020833333333300000
        71.437500000000000000)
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
    object QRLabel4: TQRLabel
      Left = 350
      Top = 79
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        926.041666666666700000
        209.020833333333300000
        74.083333333333330000)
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
    object QRLabel8: TQRLabel
      Left = 417
      Top = 79
      Width = 58
      Height = 17
      Size.Values = (
        44.979166666666670000
        1103.312500000000000000
        209.020833333333300000
        153.458333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Datum rojstva'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 0
      Top = 33
      Width = 36
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        87.312500000000000000
        95.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Ra'#269'un :'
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
    object QRLabel7: TQRLabel
      Left = 0
      Top = 55
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        145.520833333333300000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Skupina:'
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
    object QRLabel9: TQRLabel
      Left = 60
      Top = 34
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        89.958333333333330000
        119.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'QRLabel9'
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
    object QRLabel10: TQRLabel
      Left = 60
      Top = 56
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        148.166666666666700000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'QRLabel10'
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
  object QRBand1: TQRBand
    Left = 38
    Top = 216
    Width = 718
    Height = 34
    AlignToBottom = False
    BeforePrint = GroupFooterBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      89.958333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbSummary
    object QRLabel11: TQRLabel
      Left = 0
      Top = 10
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        26.458333333333330000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = #352't. gostov:'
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
      Left = 60
      Top = 10
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        158.750000000000000000
        26.458333333333330000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'COUNT'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRShape2: TQRShape
      Left = 0
      Top = 2
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        5.291666666666667000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr4: TQRExpr
      Left = 436
      Top = 10
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1153.583333333333000000
        26.458333333333330000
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
      Master = QRSubDetail1
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlStoritve.VRED_SIT)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRLabel14: TQRLabel
      Left = 500
      Top = 10
      Width = 15
      Height = 17
      Size.Values = (
        44.979166666666670000
        1322.916666666667000000
        26.458333333333330000
        39.687500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'SIT'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRLabel12Print
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRExpr5: TQRExpr
      Left = 606
      Top = 10
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1603.375000000000000000
        26.458333333333330000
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
      Master = QRSubDetail1
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlStoritve.VRED_VLT)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRDBText12: TQRDBText
      Left = 674
      Top = 10
      Width = 25
      Height = 17
      Size.Values = (
        44.979166666666670000
        1783.291666666667000000
        26.458333333333330000
        66.145833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'OZNAKA'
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
  object QRSubDetail1: TQRSubDetail
    Left = 38
    Top = 178
    Width = 718
    Height = 17
    AlignToBottom = False
    BeforePrint = QRSubDetail1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      44.979166666666670000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Master = Owner
    DataSet = sqlStoritve
    FooterBand = GroupFooterBand1
    HeaderBand = GroupHeaderBand1
    PrintBefore = False
    PrintIfEmpty = False
    object QRDBText2: TQRDBText
      Left = 48
      Top = 0
      Width = 141
      Height = 17
      Size.Values = (
        44.979166666666670000
        127.000000000000000000
        0.000000000000000000
        373.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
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
      Left = 198
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        523.875000000000000000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'DAT_ZAC'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText4: TQRDBText
      Left = 259
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        685.270833333333300000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'DAT_KON'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 333
      Top = 0
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        881.062500000000000000
        0.000000000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'KOLICINA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 372
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        984.250000000000000000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'CENA_SIT'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 436
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1153.583333333333000000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'VRED_SIT'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel12: TQRLabel
      Left = 500
      Top = 0
      Width = 15
      Height = 17
      Size.Values = (
        44.979166666666670000
        1322.916666666667000000
        0.000000000000000000
        39.687500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'SIT'
      Color = clWhite
      OnPrint = QRLabel12Print
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 542
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1434.041666666667000000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'CENA_VLT'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 606
      Top = 0
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1603.375000000000000000
        0.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'VRED_VLT'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText10: TQRDBText
      Left = 674
      Top = 0
      Width = 25
      Height = 17
      Size.Values = (
        44.979166666666670000
        1783.291666666667000000
        0.000000000000000000
        66.145833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'OZNAKA'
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
    Top = 195
    Width = 718
    Height = 21
    AlignToBottom = False
    BeforePrint = GroupFooterBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      55.562500000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRShape4: TQRShape
      Left = 0
      Top = 18
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        47.625000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRExpr2: TQRExpr
      Left = 436
      Top = 2
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1153.583333333333000000
        5.291666666666667000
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
      Master = QRSubDetail1
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlStoritve.VRED_SIT)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr3: TQRExpr
      Left = 606
      Top = 2
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1603.375000000000000000
        5.291666666666667000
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
      Master = QRSubDetail1
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlStoritve.VRED_VLT)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRDBText11: TQRDBText
      Left = 674
      Top = 2
      Width = 25
      Height = 17
      Size.Values = (
        44.979166666666670000
        1783.291666666667000000
        5.291666666666667000
        66.145833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlStoritve
      DataField = 'OZNAKA'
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
    object QRLabel13: TQRLabel
      Left = 500
      Top = 2
      Width = 15
      Height = 17
      Size.Values = (
        44.979166666666670000
        1322.916666666667000000
        5.291666666666667000
        39.687500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'SIT'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRLabel12Print
      ParentFont = False
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object GroupHeaderBand1: TQRBand
    Left = 38
    Top = 176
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
    BandType = rbGroupHeader
  end
  object ChildBand1: TQRChildBand
    Left = 38
    Top = 137
    Width = 718
    Height = 19
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      50.270833333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    ParentBand = PageHeaderBand1
    PrintOrder = cboAfterParent
    object QRShape3: TQRShape
      Left = 0
      Top = 16
      Width = 718
      Height = 3
      Size.Values = (
        7.937500000000000000
        0.000000000000000000
        42.333333333333330000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel15: TQRLabel
      Left = 48
      Top = 0
      Width = 32
      Height = 17
      Size.Values = (
        44.979166666666670000
        127.000000000000000000
        0.000000000000000000
        84.666666666666670000)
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
    object QRLabel16: TQRLabel
      Left = 198
      Top = 0
      Width = 46
      Height = 17
      Size.Values = (
        44.979166666666670000
        523.875000000000000000
        0.000000000000000000
        121.708333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Od datuma'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel17: TQRLabel
      Left = 259
      Top = 0
      Width = 45
      Height = 17
      Size.Values = (
        44.979166666666670000
        685.270833333333300000
        0.000000000000000000
        119.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Do datuma'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel18: TQRLabel
      Left = 333
      Top = 0
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        881.062500000000000000
        0.000000000000000000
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
    object QRLabel19: TQRLabel
      Left = 407
      Top = 0
      Width = 23
      Height = 17
      Size.Values = (
        44.979166666666670000
        1076.854166666667000000
        0.000000000000000000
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
    object QRLabel20: TQRLabel
      Left = 459
      Top = 0
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1214.437500000000000000
        0.000000000000000000
        97.895833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrednost'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel21: TQRLabel
      Left = 577
      Top = 0
      Width = 23
      Height = 17
      Enabled = False
      Size.Values = (
        44.979166666666670000
        1526.645833333333000000
        0.000000000000000000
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
    object QRLabel22: TQRLabel
      Left = 627
      Top = 0
      Width = 37
      Height = 17
      Enabled = False
      Size.Values = (
        44.979166666666670000
        1658.937500000000000000
        0.000000000000000000
        97.895833333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrednost'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
  end
  object sqlGosti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.NAZIV as IMEGOSTA, DRZAVA.OZNAKA,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as Status,'
      
        '       PREMESTITEV.PROSTOR_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,' +
        ' GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA'
      'where GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      
        '      PRIJAVA.PRIJAVA_ID in (select distinct PRIJAVA_ID from RAC' +
        'UN_STORITVE where RACUN_ID = :RACUN_ID and RACUN_ZAP = :RACUN_ZA' +
        'P)'
      'order by PREMESTITEV.PROSTOR_ID')
    Left = 56
    Top = 14
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3115
      end
      item
        Name = 'RACUN_ZAP'
        ParamType = ptInput
      end>
    object sqlGostiIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlGostiOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 30
    end
    object sqlGostiPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlGostiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlGostiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlGostiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
  end
  object dsGosti: TDataSource
    DataSet = sqlGosti
    Left = 104
    Top = 14
  end
  object sqlStoritve: TFDQuery
    MasterSource = dsGosti
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA_ID,Min(DAT_ZAC) as DAT_ZAC, Max(DAT_KON)+1 as DAT' +
        '_KON,'
      '       VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      
        '       VALUTA_ID, OZNAKA, CENA_SIT, CENA_VLT, POPUST_ODS, SUM(KO' +
        'LICINA) as KOLICINA,'
      
        '       CENA_SIT*SUM(KOLICINA) as VRED_SIT, CENA_VLT*SUM(KOLICINA' +
        ') as VRED_VLT,'
      '       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      'from ('
      'select RACUN_STORITVE.PRIJAVA_ID,'
      
        '       Trunc(RACUN_STORITVE.DATUM) as DAT_ZAC, RACUN_STORITVE.DA' +
        'TUM as DAT_KON, RACUN_STORITVE.VRSTA_STORITVE, RACUN_STORITVE.ST' +
        'ORITEV_ID, STORITEV.NAZIV,'
      '       RACUN_STORITVE.VALUTA_ID, VALUTA.OZNAKA,'
      
        '       case when RACUN_STORITVE.KOLICINA=0 then RACUN_STORITVE.C' +
        'ENA_SIT else ((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-' +
        'coalesce(RACUN_STORITVE.VREDNOST_POPUSTA,0))/RACUN_STORITVE.KOLI' +
        'CINA end CENA_SIT,'
      '       RACUN_STORITVE.CENA_VLT, 0.0 as POPUST_ODS,'
      '       RACUN_STORITVE.KOLICINA,'
      
        '       RACUN_STORITVE.RACUN_ID as RACUN_ID_PLACILO,RACUN_STORITV' +
        'E.RACUN_ZAP as RACUN_ZAP_PLACILO, 0.0 as OBLIKA_STORITVE'
      'from RACUN_STORITVE,STORITEV,VALUTA'
      'where RACUN_STORITVE.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '  and not (RACUN_STORITVE.VRSTA_STORITVE=5 AND RACUN_STORITVE.ST' +
        'ORITEV_ID=:Stor_id)'
      '  and RACUN_STORITVE.PRIJAVA_ID = :Prijava_id'
      '  and RACUN_STORITVE.RACUN_ID = :Racun_id'
      '  and RACUN_STORITVE.RACUN_ZAP = :Racun_zap'
      ') P'
      'group by PRIJAVA_ID,VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      '         VALUTA_ID, OZNAKA, CENA_SIT, CENA_VLT, POPUST_ODS,'
      #9'       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      'having SUM(KOLICINA)  <> 0'
      'order by PRIJAVA_ID,VRSTA_STORITVE,DAT_ZAC,STORITEV_ID')
    Left = 176
    Top = 16
    ParamData = <
      item
        Name = 'Stor_id'
        ParamType = ptInput
      end
      item
        Name = 'Prijava_id'
        DataType = ftFloat
        ParamType = ptInput
        Size = 8
        Value = Null
      end
      item
        Name = 'RACUN_ID'
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ZAP'
        ParamType = ptInput
      end>
    object sqlStoritvePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlStoritveDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlStoritveDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlStoritveVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStoritveSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritveNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStoritveVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlStoritveOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStoritveCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritvePOPUST_ODS: TFloatField
      FieldName = 'POPUST_ODS'
    end
    object sqlStoritveKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStoritveVRED_SIT: TFloatField
      FieldName = 'VRED_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveVRED_VLT: TFloatField
      FieldName = 'VRED_VLT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
    end
    object sqlStoritveRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
    end
    object sqlStoritveOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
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
  object sqlGosti_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select GOST.NAZIV as IMEGOSTA, DRZAVA.OZNAKA,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as Status,'
      
        '       PREMESTITEV.PROSTOR_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,' +
        ' GOST.DAT_ROJSTVA, PRIJAVA.PRIJAVA_ID'
      'from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA'
      'where GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      PRIJAVA.PRIJAVA_ID in ('
      'select distinct RACUNI.PRIJAVA_ID'
      'from RACUNI'
      'where RACUNI.STATUS <> 3 AND'
      '      RACUNI.PRIJAVA_ID <> 0 AND'
      '      RACUNI.RACUN_ID = :RACUN_ID'
      'union all'
      'select RACUN_PRIJAVE.PRIJAVA_ID'
      'from RACUN_PRIJAVE'
      'where RACUN_PRIJAVE.STATUS <> 3 AND'
      '      RACUN_PRIJAVE.RACUN_ID = :RACUN_ID)'
      'order by PREMESTITEV.PROSTOR_ID')
    Left = 496
    Top = 22
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3115
      end>
  end
  object sqlStoritve_old: TFDQuery
    MasterSource = dsGosti
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PRIJAVA_ID,Min(DAT_ZAC) as DAT_ZAC, Max(DAT_KON) as DAT_K' +
        'ON,'
      '       VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      
        '       VALUTA_ID, OZNAKA, CENA_SIT, CENA_VLT, POPUST_ODS, SUM(KO' +
        'LICINA) as KOLICINA,'
      
        '       CENA_SIT*SUM(KOLICINA) as VRED_SIT, CENA_VLT*SUM(KOLICINA' +
        ') as VRED_VLT,'
      '       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      'from ('
      'select PREMESTITEV.PRIJAVA_ID,'
      
        '       Trunc(PREMESTITEV.DAT_ZAC) as DAT_ZAC, PREMESTITEV.DAT_KO' +
        'N, PREMESTITEV.VRSTA_STORITVE, PREMESTITEV.STORITEV_ID, STORITEV' +
        '.NAZIV,'
      
        '       PREMESTITEV.VALUTA_ID, VALUTA.OZNAKA, PREMESTITEV.CENA_SI' +
        'T, PREMESTITEV.CENA_VLT, PREMESTITEV.POPUST_ODS,'
      
        '       cast(case when PREMESTITEV.VRSTA_STORITVE in (3,4) or PRE' +
        'MESTITEV.OBLIKA_STORITVE = 1'
      
        '                 then PREMESTITEV.DAT_KON - Trunc(PREMESTITEV.DA' +
        'T_ZAC)'
      '                 else PREMESTITEV.KOLICINA'
      '            end as float) as KOLICINA,'
      
        '       PREMESTITEV.RACUN_ID_PLACILO,PREMESTITEV.RACUN_ZAP_PLACIL' +
        'O, PREMESTITEV.OBLIKA_STORITVE'
      'from PREMESTITEV,STORITEV,VALUTA'
      'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE'
      '  and PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID'
      
        '  and not (PREMESTITEV.VRSTA_STORITVE=5 AND PREMESTITEV.STORITEV' +
        '_ID=:Stor_id) '
      '  and PREMESTITEV.PRIJAVA_ID = :Prijava_id'
      '  and PREMESTITEV.NAC_OBR_STORITEV = :NacObr'
      ') P'
      'group by PRIJAVA_ID,VRSTA_STORITVE, STORITEV_ID, NAZIV,'
      '         VALUTA_ID, OZNAKA, CENA_SIT, CENA_VLT, POPUST_ODS,'
      #9'       RACUN_ID_PLACILO, RACUN_ZAP_PLACILO, OBLIKA_STORITVE'
      'having SUM(KOLICINA)  <> 0'
      'order by PRIJAVA_ID,VRSTA_STORITVE,DAT_ZAC,STORITEV_ID')
    Left = 568
    Top = 32
    ParamData = <
      item
        Name = 'Stor_id'
        ParamType = ptInput
      end
      item
        Name = 'Prijava_id'
        DataType = ftFloat
        ParamType = ptInput
        Size = 8
        Value = Null
      end
      item
        Name = 'NacObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end>
  end
end
