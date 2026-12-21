object QR_ObracPenzObr: TQR_ObracPenzObr
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlPenzObr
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
    BandType = rbDetail
    object QRDBText2: TQRDBText
      Left = 76
      Top = 2
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        201.083333333333300000
        5.291666666666667000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlPenzObr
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
      Left = 314
      Top = 2
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        830.791666666666700000
        5.291666666666667000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPenzObr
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
      Left = 382
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1010.708333333333000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPenzObr
      DataField = 'Cena'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 468
      Top = 2
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1238.250000000000000000
        5.291666666666667000
        211.666666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPenzObr
      DataField = 'ZNESEK'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 16
      Top = 0
      Width = 35
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333340000
        0.000000000000000000
        92.604166666666670000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlPenzObr
      DataField = 'STORITEV_ID'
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
    Top = 233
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
      FontSize = 8
    end
    object Naslov: TQRLabel
      Left = 252
      Top = 26
      Width = 243
      Height = 17
      Size.Values = (
        44.979166666666670000
        666.750000000000000000
        68.791666666666670000
        642.937500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PORO'#268'ILO O  PENZIONSKIH OBROKIH'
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
      Top = 73
      Width = 70
      Height = 16
      Size.Values = (
        42.333333333333330000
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
        592.666666666666700000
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
      Left = 76
      Top = 107
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        201.083333333333300000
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
    object QRLabel4: TQRLabel
      Left = 338
      Top = 107
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666700000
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
      Left = 438
      Top = 107
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        1158.875000000000000000
        283.104166666666700000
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
    object QRLabel2: TQRLabel
      Left = 514
      Top = 107
      Width = 37
      Height = 17
      Size.Values = (
        44.979166666666670000
        1359.958333333333000000
        283.104166666666700000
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
    object QRLabel6: TQRLabel
      Left = 16
      Top = 107
      Width = 24
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333330000
        283.104166666666700000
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
  end
  object QRBand1: TQRBand
    Left = 38
    Top = 193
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
        42.333333333333330000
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
      Left = 468
      Top = 11
      Width = 80
      Height = 17
      Size.Values = (
        44.979166666666670000
        1238.250000000000000000
        29.104166666666670000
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
      Expression = 'SUM(sqlPenzObr.Znesek)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlPenzObr: TFDQuery
    OnCalcFields = sqlPenzObrCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA_OBROKI.STORITEV_ID_Z as STORITEV_ID, STORITEV.NAZ' +
        'IV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_Z) as Kolicina'
      'FROM PRIJAVA_OBROKI, STORITEV'
      'WHERE PRIJAVA_OBROKI.STORITEV_ID_Z = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_Z <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID = :OBRAT AND'
      '      PRIJAVA_OBROKI.DATUM >= :DATUMOD AND'
      '      PRIJAVA_OBROKI.DATUM <= :DATUMDO'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_Z, STORITEV.NAZIV'
      'union all'
      
        'SELECT PRIJAVA_OBROKI.STORITEV_ID_K as STORITEV_ID, STORITEV.NAZ' +
        'IV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_K) as Kolicina'
      'FROM PRIJAVA_OBROKI, STORITEV'
      'WHERE PRIJAVA_OBROKI.STORITEV_ID_K = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_K <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID = :OBRAT AND'
      '      PRIJAVA_OBROKI.DATUM >= :DATUMOD AND'
      '      PRIJAVA_OBROKI.DATUM <= :DATUMDO'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_K, STORITEV.NAZIV'
      'union all'
      
        'SELECT PRIJAVA_OBROKI.STORITEV_ID_V as STORITEV_ID, STORITEV.NAZ' +
        'IV,'
      '       SUM(PRIJAVA_OBROKI.KOLICINA_V) as Kolicina'
      'FROM PRIJAVA_OBROKI, STORITEV'
      'WHERE PRIJAVA_OBROKI.STORITEV_ID_V = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 2 AND'
      '      PRIJAVA_OBROKI.KOLICINA_V <> 0 AND'
      '      PRIJAVA_OBROKI.OBRAT_ID = :OBRAT AND'
      '      PRIJAVA_OBROKI.DATUM >= :DATUMOD AND'
      '      PRIJAVA_OBROKI.DATUM <= :DATUMDO'
      'GROUP BY PRIJAVA_OBROKI.STORITEV_ID_V, STORITEV.NAZIV'
      '')
    Left = 212
    Top = 10
    ParamData = <
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 37653d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 37681d
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 37653d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 37681d
      end
      item
        Name = 'OBRAT'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DATUMOD'
        DataType = ftDateTime
        Value = 37653d
      end
      item
        Name = 'DATUMDO'
        DataType = ftDateTime
        Value = 37681d
      end>
    object sqlPenzObrSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlPenzObrNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPenzObrKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPenzObrCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPenzObrZnesek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Znesek'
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
