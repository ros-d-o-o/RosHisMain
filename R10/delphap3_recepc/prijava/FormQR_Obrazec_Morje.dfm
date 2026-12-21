object QR_Obrazec_Morje: TQR_Obrazec_Morje
  Left = 0
  Top = 0
  Width = 816
  Height = 1056
  ShowingPreview = False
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
  Page.PaperSize = Letter
  Page.Continuous = False
  Page.Values = (
    100.000000000000000000
    2794.000000000000000000
    100.000000000000000000
    2159.000000000000000000
    100.000000000000000000
    100.000000000000000000
    0.000000000000000000)
  PrinterSettings.Copies = 1
  PrinterSettings.OutputBin = Auto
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
  PrintIfEmpty = True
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
    Width = 740
    Height = 40
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      1957.916666666667000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbPageHeader
  end
  object QRBand2: TQRBand
    Left = 38
    Top = 78
    Width = 740
    Height = 856
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      2264.833333333333000000
      1957.916666666667000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRLabel8: TQRLabel
      Left = 14
      Top = 98
      Width = 93
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        259.291666666666700000
        246.062500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NOME E COGNOME:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel5: TQRLabel
      Left = 14
      Top = 58
      Width = 72
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        153.458333333333300000
        190.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'IME IN PRIIMEK:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel6: TQRLabel
      Left = 14
      Top = 71
      Width = 103
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        187.854166666666700000
        272.520833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NAME AND SURNAME:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel7: TQRLabel
      Left = 14
      Top = 85
      Width = 104
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        224.895833333333300000
        275.166666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NAME UND VORNAME:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape1: TQRShape
      Left = 8
      Top = 115
      Width = 721
      Height = 1
      Size.Values = (
        2.645833333333333000
        21.166666666666670000
        304.270833333333400000
        1907.645833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel9: TQRLabel
      Left = 14
      Top = 118
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        312.208333333333300000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NASLOV:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 14
      Top = 131
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        346.604166666666700000
        124.354166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'ADDRESS:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel11: TQRLabel
      Left = 14
      Top = 144
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        381.000000000000000000
        124.354166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'FDRESSE:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel12: TQRLabel
      Left = 14
      Top = 157
      Width = 49
      Height = 17
      Size.Values = (
        44.979166666666670000
        37.041666666666670000
        415.395833333333300000
        129.645833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'INDIRIZZO:'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape2: TQRShape
      Left = 8
      Top = 172
      Width = 721
      Height = 1
      Size.Values = (
        2.645833333333330000
        21.166666666666700000
        455.083333333333000000
        1907.645833333330000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel45: TQRLabel
      Left = 160
      Top = 473
      Width = 331
      Height = 18
      Size.Values = (
        47.625000000000000000
        423.333333333333300000
        1251.479166666667000000
        875.770833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NA'#268'IN PLA'#268'ILA  /  TYPE OF PAYMENT  /  ZAHLUNGSART  /  PAGAMENTO'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape8: TQRShape
      Left = 8
      Top = 503
      Width = 29
      Height = 27
      Size.Values = (
        71.437500000000000000
        21.166666666666670000
        1330.854166666667000000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRShape9: TQRShape
      Left = 8
      Top = 529
      Width = 29
      Height = 27
      Size.Values = (
        71.437500000000000000
        21.166666666666670000
        1399.645833333333000000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRShape10: TQRShape
      Left = 363
      Top = 503
      Width = 29
      Height = 27
      Size.Values = (
        71.437500000000000000
        960.437500000000000000
        1330.854166666667000000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRLabel46: TQRLabel
      Left = 45
      Top = 505
      Width = 186
      Height = 17
      Size.Values = (
        44.979166666666670000
        119.062500000000000000
        1336.145833333333000000
        492.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'GOTOVINA  /  CASH  /  BAR  /  CONTANTI'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel47: TQRLabel
      Left = 45
      Top = 528
      Width = 174
      Height = 17
      Size.Values = (
        44.979166666666670000
        119.062500000000000000
        1397.000000000000000000
        460.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'KREDITNA KARTICA  /  CREDIT CARD /'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel48: TQRLabel
      Left = 398
      Top = 505
      Width = 119
      Height = 17
      Size.Values = (
        44.979166666666670000
        1053.041666666667000000
        1336.145833333333000000
        314.854166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NARO'#268'ILNICA / VOUCHER'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape15: TQRShape
      Left = 8
      Top = 657
      Width = 29
      Height = 27
      Size.Values = (
        71.437500000000000000
        21.166666666666670000
        1738.312500000000000000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRShape16: TQRShape
      Left = 363
      Top = 658
      Width = 29
      Height = 27
      Size.Values = (
        71.437500000000000000
        960.437500000000000000
        1740.958333333333000000
        76.729166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRLabel53: TQRLabel
      Left = 20
      Top = 599
      Width = 700
      Height = 17
      Size.Values = (
        44.979166666666670000
        52.916666666666660000
        1584.854166666667000000
        1852.083333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      AutoSize = False
      Caption = 
        #381'ELITE, DA VAS OBVE'#352#268'AMO O NOVOSTIH IN NA'#352'IH PONUDBAH? / WOULD Y' +
        'OU LIKE TO BE UPDATED ABOUT'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel54: TQRLabel
      Left = 400
      Top = 663
      Width = 109
      Height = 17
      Size.Values = (
        44.979166666666670000
        1058.333333333333000000
        1754.187500000000000000
        288.395833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'NE  /  NO  /  NEIN  /  NO'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel55: TQRLabel
      Left = 45
      Top = 663
      Width = 95
      Height = 17
      Size.Values = (
        44.979166666666670000
        119.062500000000000000
        1754.187500000000000000
        251.354166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'DA  /  YES  /  JA  /  SI'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRShape7: TQRShape
      Left = 8
      Top = 393
      Width = 722
      Height = 60
      Size.Values = (
        158.750000000000000000
        21.166666666666700000
        1039.812500000000000000
        1910.291666666670000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsRectangle
      VertAdjust = 0
    end
    object QRLabel4: TQRLabel
      Left = 72
      Top = 23
      Width = 563
      Height = 17
      Size.Values = (
        44.979166666666670000
        190.500000000000000000
        60.854166666666670000
        1489.604166666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      Caption = 
        'BITTE, MIT DRUCKSCHRIFT AUSFUELLEN / VI PREGHIAMO, DI COMPILARE ' +
        'IL MODULO IN STAMPATELLO'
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
    object QRLabel3: TQRLabel
      Left = 93
      Top = 6
      Width = 519
      Height = 17
      Size.Values = (
        44.979166666666670000
        246.062500000000000000
        15.875000000000000000
        1373.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      Caption = 
        'PROSIMO, IZPOLNITE Z VELIKIMI TISKANIMI '#268'RKAMI / PLEASE, FILL IN' +
        ' WITH CAPITAL LETTERS'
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
    object qrImeGosta: TQRLabel
      Left = 140
      Top = 75
      Width = 62
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        198.437500000000000000
        164.041666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrImeGosta'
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
    object qrNaslov: TQRLabel
      Left = 140
      Top = 133
      Width = 48
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        351.895833333333300000
        127.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrNaslov'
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
    object qrPosta: TQRLabel
      Left = 140
      Top = 187
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        494.770833333333300000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrPosta'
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
    object qrKraj: TQRLabel
      Left = 480
      Top = 187
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        1270.000000000000000000
        494.770833333333300000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrKraj'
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
    object qrDrzava: TQRLabel
      Left = 140
      Top = 240
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        635.000000000000000000
        124.354166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrDrzava'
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
    object qrDrzavljan: TQRLabel
      Left = 480
      Top = 240
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1270.000000000000000000
        635.000000000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrDrzavljan'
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
    object rqDat_roj: TQRLabel
      Left = 140
      Top = 303
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        801.687500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrDat_roj'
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
    object qrKraj_roj: TQRLabel
      Left = 480
      Top = 303
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        1270.000000000000000000
        801.687500000000000000
        140.229166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrKraj_roj'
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
    object qrTel: TQRLabel
      Left = 140
      Top = 355
      Width = 27
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        939.270833333333300000
        71.437500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrTel'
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
    object qrEmail: TQRLabel
      Left = 480
      Top = 355
      Width = 40
      Height = 17
      Size.Values = (
        44.979166666666670000
        1270.000000000000000000
        939.270833333333300000
        105.833333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrEmail'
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
    object qrPrih: TQRLabel
      Left = 140
      Top = 402
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        370.416666666666700000
        1063.625000000000000000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrPrih'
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
    object qrOdh: TQRLabel
      Left = 480
      Top = 402
      Width = 34
      Height = 17
      Size.Values = (
        44.979166666666670000
        1270.000000000000000000
        1063.625000000000000000
        89.958333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'qrOdh'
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
    object QRLabel64: TQRLabel
      Left = 45
      Top = 544
      Width = 170
      Height = 17
      Size.Values = (
        44.979166666666670000
        119.062500000000000000
        1439.333333333333000000
        449.791666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'KREDIT KARTE  /  CARTA DI CREDITO'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel49: TQRLabel
      Left = 20
      Top = 615
      Width = 700
      Height = 17
      Size.Values = (
        44.979166666666670000
        52.916666666666660000
        1627.187500000000000000
        1852.083333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      AutoSize = False
      Caption = 
        'NOVELITIES AND OUR OFFERS? /  W'#220'NSCHEN SIE, DAS WIR SIE '#220'BER NEU' +
        'HEITEN UND UNSERE ANGEBOTE '
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel50: TQRLabel
      Left = 20
      Top = 631
      Width = 700
      Height = 17
      Size.Values = (
        44.979166666666670000
        52.916666666666660000
        1669.520833333333000000
        1852.083333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taCenter
      AlignToBand = False
      AutoSize = False
      Caption = 
        'INFORMIEREN? /  DESIDERATE ESSERE INFORMATI SULLE NOVITA E NOSTR' +
        'E OFFERTE?'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRMemo1: TQRMemo
      Left = 12
      Top = 784
      Width = 721
      Height = 70
      Size.Values = (
        185.208333333333300000
        31.750000000000000000
        2074.333333333333000000
        1907.645833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsItalic]
      Lines.Strings = (
        
          'Skladno z dolo'#269'ili 9. '#269'lena Zakon o prijavi bivali'#353#269'a (Ur. List ' +
          'RS) je hotel dol'#382'an izvr'#353'iti prijavo vsakega gosta nastanjenega ' +
          'v hotelu s slede'#269'imi obveznimi podatki: ime in priimek, datum in' +
          ' kraj rojstva, dr'#382'ava in dr'#382'avljanstvo, vrsta in '#353't dokumenta.  '
        
          'Istrabenz Turizem  d.d. se zavezuje, da bo navedene osebne podat' +
          'ke, pridobival, vodil in obdeloval izklju'#269'no za potrebe dolo'#269'b Z' +
          'akona o prijavi bivali'#353#269'a in da bo z njimi ravnal v skladu z dol' +
          'o'#269'ili Zakona o varstvu osebnih podatkov.')
      ParentFont = False
      Transparent = False
      FullJustify = False
      MaxBreakChars = 0
      FontSize = 8
    end
  end
  object QRShape3: TQRShape
    Left = 46
    Top = 309
    Width = 721
    Height = 1
    Size.Values = (
      2.645833333333330000
      121.708333333333000000
      817.562500000000000000
      1907.645833333330000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel15: TQRLabel
    Left = 52
    Top = 312
    Width = 41
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      825.500000000000000000
      108.479166666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DR'#381'AVA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel16: TQRLabel
    Left = 52
    Top = 325
    Width = 51
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      859.895833333333300000
      134.937500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'COUNTRY:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel17: TQRLabel
    Left = 52
    Top = 338
    Width = 34
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      894.291666666666700000
      89.958333333333330000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'STAAT:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel18: TQRLabel
    Left = 52
    Top = 351
    Width = 35
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      928.687500000000000000
      92.604166666666670000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'STATO:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRShape4: TQRShape
    Left = 46
    Top = 368
    Width = 721
    Height = 1
    Size.Values = (
      2.645833333333330000
      121.708333333333000000
      973.666666666667000000
      1907.645833333330000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel19: TQRLabel
    Left = 52
    Top = 371
    Width = 83
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      981.604166666666700000
      219.604166666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATUM ROJSTVA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel20: TQRLabel
    Left = 52
    Top = 384
    Width = 74
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1016.000000000000000000
      195.791666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATE OF BIRTH:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel21: TQRLabel
    Left = 52
    Top = 397
    Width = 85
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1050.395833333333000000
      224.895833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'GEBURTS DATUM:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel22: TQRLabel
    Left = 52
    Top = 410
    Width = 82
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1084.791666666667000000
      216.958333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATA DI NASCITA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRShape5: TQRShape
    Left = 46
    Top = 427
    Width = 721
    Height = 1
    Size.Values = (
      2.645833333333330000
      121.708333333333000000
      1129.770833333330000000
      1907.645833333330000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel23: TQRLabel
    Left = 465
    Top = 253
    Width = 28
    Height = 17
    Size.Values = (
      44.979166666666670000
      1230.312500000000000000
      669.395833333333300000
      74.083333333333330000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'KRAJ:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel24: TQRLabel
    Left = 459
    Top = 266
    Width = 34
    Height = 17
    Size.Values = (
      44.979166666666670000
      1214.437500000000000000
      703.791666666666700000
      89.958333333333330000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'PLACE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel25: TQRLabel
    Left = 440
    Top = 279
    Width = 52
    Height = 17
    Size.Values = (
      44.979166666666670000
      1164.166666666667000000
      738.187500000000000000
      137.583333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'WOHNORT:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel26: TQRLabel
    Left = 437
    Top = 292
    Width = 56
    Height = 17
    Size.Values = (
      44.979166666666670000
      1156.229166666667000000
      772.583333333333300000
      148.166666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'RESIDENZA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel27: TQRLabel
    Left = 410
    Top = 312
    Width = 83
    Height = 17
    Size.Values = (
      44.979166666666670000
      1084.791666666667000000
      825.500000000000000000
      219.604166666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DR'#381'AVLJANSTVO:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel28: TQRLabel
    Left = 429
    Top = 325
    Width = 64
    Height = 17
    Size.Values = (
      44.979166666666670000
      1135.062500000000000000
      859.895833333333300000
      169.333333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'NATIONALITY:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel29: TQRLabel
    Left = 378
    Top = 338
    Width = 115
    Height = 17
    Size.Values = (
      44.979166666666670000
      1000.125000000000000000
      894.291666666666700000
      304.270833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'STAATSANGEH'#214'RIGKEIT:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel30: TQRLabel
    Left = 429
    Top = 351
    Width = 64
    Height = 17
    Size.Values = (
      44.979166666666670000
      1135.062500000000000000
      928.687500000000000000
      169.333333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'NAZIONALITA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel35: TQRLabel
    Left = 52
    Top = 435
    Width = 47
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1150.937500000000000000
      124.354166666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'TELEFON:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel36: TQRLabel
    Left = 459
    Top = 435
    Width = 34
    Height = 17
    Size.Values = (
      44.979166666666670000
      1214.437500000000000000
      1150.937500000000000000
      89.958333333333330000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'E-MAIL:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRShape6: TQRShape
    Left = 46
    Top = 458
    Width = 721
    Height = 1
    Size.Values = (
      2.645833333333330000
      121.708333333333000000
      1211.791666666670000000
      1907.645833333330000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel37: TQRLabel
    Left = 52
    Top = 473
    Width = 80
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1251.479166666667000000
      211.666666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATUM PRIHODA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel38: TQRLabel
    Left = 52
    Top = 486
    Width = 43
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1285.875000000000000000
      113.770833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'ARRIVAL:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel39: TQRLabel
    Left = 52
    Top = 499
    Width = 44
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1320.270833333333000000
      116.416666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'ANREISE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel40: TQRLabel
    Left = 52
    Top = 512
    Width = 39
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      1354.666666666667000000
      103.187500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'ARRIVO:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel41: TQRLabel
    Left = 415
    Top = 473
    Width = 78
    Height = 17
    Size.Values = (
      44.979166666666670000
      1098.020833333333000000
      1251.479166666667000000
      206.375000000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATUM ODHODA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel42: TQRLabel
    Left = 432
    Top = 486
    Width = 61
    Height = 17
    Size.Values = (
      44.979166666666670000
      1143.000000000000000000
      1285.875000000000000000
      161.395833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DEPARTURE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel43: TQRLabel
    Left = 450
    Top = 499
    Width = 43
    Height = 17
    Size.Values = (
      44.979166666666670000
      1190.625000000000000000
      1320.270833333333000000
      113.770833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'ABREISE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel44: TQRLabel
    Left = 439
    Top = 512
    Width = 54
    Height = 17
    Size.Values = (
      44.979166666666670000
      1161.520833333333000000
      1354.666666666667000000
      142.875000000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'PARTENZA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRShape11: TQRShape
    Left = 403
    Top = 638
    Width = 364
    Height = 5
    Size.Values = (
      13.229166666666700000
      1066.270833333330000000
      1688.041666666670000000
      963.083333333333000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel56: TQRLabel
    Left = 52
    Top = 792
    Width = 40
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      2095.500000000000000000
      105.833333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATUM:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel57: TQRLabel
    Left = 52
    Top = 805
    Width = 31
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      2129.895833333333000000
      82.020833333333330000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel58: TQRLabel
    Left = 52
    Top = 818
    Width = 40
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      2164.291666666667000000
      105.833333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATUM:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel59: TQRLabel
    Left = 52
    Top = 831
    Width = 33
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      2198.687500000000000000
      87.312500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'DATA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel60: TQRLabel
    Left = 377
    Top = 792
    Width = 40
    Height = 17
    Size.Values = (
      44.979166666666670000
      997.479166666666700000
      2095.500000000000000000
      105.833333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'PODPIS:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel61: TQRLabel
    Left = 377
    Top = 805
    Width = 62
    Height = 17
    Size.Values = (
      44.979166666666670000
      997.479166666666700000
      2129.895833333333000000
      164.041666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'SIGNATURE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel62: TQRLabel
    Left = 377
    Top = 818
    Width = 79
    Height = 17
    Size.Values = (
      44.979166666666670000
      997.479166666666700000
      2164.291666666667000000
      209.020833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'UNTERSCHRIFT:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel63: TQRLabel
    Left = 377
    Top = 831
    Width = 35
    Height = 17
    Size.Values = (
      44.979166666666670000
      997.479166666666700000
      2198.687500000000000000
      92.604166666666670000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'FIRMA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRShape17: TQRShape
    Left = 377
    Top = 847
    Width = 393
    Height = 3
    Size.Values = (
      7.937500000000000000
      997.479166666666900000
      2241.020833333333000000
      1039.812500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Shape = qrsHorLine
    VertAdjust = 0
  end
  object QRLabel1: TQRLabel
    Left = 52
    Top = 253
    Width = 88
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      669.395833333333300000
      232.833333333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'PO'#352'TNA '#352'TEVILKA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel2: TQRLabel
    Left = 52
    Top = 266
    Width = 69
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      703.791666666666700000
      182.562500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'POSTAL CODE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel13: TQRLabel
    Left = 52
    Top = 279
    Width = 71
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      738.187500000000000000
      187.854166666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'POSTLEITZAHL:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel14: TQRLabel
    Left = 52
    Top = 292
    Width = 84
    Height = 17
    Size.Values = (
      44.979166666666670000
      137.583333333333300000
      772.583333333333300000
      222.250000000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'CODICE POSTALE:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel31: TQRLabel
    Left = 419
    Top = 371
    Width = 74
    Height = 17
    Size.Values = (
      44.979166666666670000
      1108.604166666667000000
      981.604166666666700000
      195.791666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'KRAJ ROJSTVA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel32: TQRLabel
    Left = 413
    Top = 384
    Width = 80
    Height = 17
    Size.Values = (
      44.979166666666670000
      1092.729166666667000000
      1016.000000000000000000
      211.666666666666700000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'PLACE OF BIRTH:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel33: TQRLabel
    Left = 421
    Top = 397
    Width = 72
    Height = 17
    Size.Values = (
      44.979166666666670000
      1113.895833333333000000
      1050.395833333333000000
      190.500000000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'GEBURTS ORT:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel34: TQRLabel
    Left = 402
    Top = 410
    Width = 91
    Height = 17
    Size.Values = (
      44.979166666666670000
      1063.625000000000000000
      1084.791666666667000000
      240.770833333333300000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'LUOGO DI NASCITA:'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
end
