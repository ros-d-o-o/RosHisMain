object QR_Racuni_DZ: TQR_Racuni_DZ
  Left = 0
  Top = 0
  Width = 794
  Height = 1123
  ShowingPreview = False
  DataSet = sqlRacuniStorno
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
    Top = 155
    Width = 718
    Height = 36
    AlignToBottom = False
    BeforePrint = DetailBand1BeforePrint
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      95.250000000000000000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbDetail
    object QRDBText2: TQRDBText
      Left = 181
      Top = 3
      Width = 155
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
        7.937500000000000000
        410.104166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'IME_GOSTA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object SobaGosta: TQRDBText
      Left = 547
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1447.270833333333000000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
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
      DataSet = sqlRacuniStorno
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
      Left = 44
      Top = 3
      Width = 48
      Height = 17
      Size.Values = (
        44.979166666666670000
        116.416666666666700000
        7.937500000000000000
        127.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'RACUN_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 136
      Top = 3
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        359.833333333333300000
        7.937500000000000000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'Opis_vrsta'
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
      Top = 16
      Width = 46
      Height = 17
      Size.Values = (
        44.979166666666670000
        74.083333333333330000
        42.333333333333330000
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
    object QRDBText4: TQRDBText
      Left = 0
      Top = 3
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        111.125000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'DOKUMENT_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 93
      Top = 3
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        246.062500000000000000
        7.937500000000000000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'Opis_zapored'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 517
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1367.895833333333000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'StevilkaSobe'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 376
      Top = 3
      Width = 140
      Height = 17
      Size.Values = (
        44.979166666666670000
        994.833333333333300000
        7.937500000000000000
        370.416666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'NAZIV_PARTNER'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText9: TQRDBText
      Left = 337
      Top = 3
      Width = 38
      Height = 17
      Size.Values = (
        44.979166666666670000
        891.645833333333300000
        7.937500000000000000
        100.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'DAVCNAST'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText10: TQRDBText
      Left = 608
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1608.666666666667000000
        7.937500000000000000
        79.375000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'NOCITEV'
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
    Top = 231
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
    Height = 117
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      309.562500000000000000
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
    object Naslov: TQRLabel
      Left = 230
      Top = 22
      Width = 291
      Height = 20
      Size.Values = (
        52.916666666666670000
        608.541666666666700000
        58.208333333333330000
        769.937500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREGLED RA'#268'UNOV ZA DAV'#268'NE ZAVEZANCE'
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
      Left = 181
      Top = 88
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        478.895833333333300000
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
      Left = 16
      Top = 88
      Width = 65
      Height = 17
      Size.Values = (
        44.979166666666670000
        42.333333333333330000
        232.833333333333300000
        171.979166666666700000)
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
    object QRLabel4: TQRLabel
      Left = 547
      Top = 88
      Width = 27
      Height = 17
      Size.Values = (
        44.979166666666670000
        1447.270833333333000000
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
      Left = 654
      Top = 88
      Width = 63
      Height = 17
      Size.Values = (
        44.979166666666670000
        1730.375000000000000000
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
      Left = 0
      Top = 108
      Width = 718
      Height = 4
      Size.Values = (
        10.583333333333330000
        0.000000000000000000
        285.750000000000000000
        1899.708333333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Shape = qrsHorLine
      VertAdjust = 0
    end
    object QRLabel7: TQRLabel
      Left = 136
      Top = 88
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        359.833333333333300000
        232.833333333333300000
        58.208333333333330000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vrsta'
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
      Left = 90
      Top = 88
      Width = 42
      Height = 17
      Size.Values = (
        44.979166666666670000
        238.125000000000000000
        232.833333333333300000
        111.125000000000000000)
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
    object QRLabel3: TQRLabel
      Left = 517
      Top = 88
      Width = 22
      Height = 17
      Size.Values = (
        44.979166666666670000
        1367.895833333333000000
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
    object QRLabel6: TQRLabel
      Left = 376
      Top = 88
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        994.833333333333300000
        232.833333333333300000
        87.312500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Podjetje'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 337
      Top = 88
      Width = 21
      Height = 17
      Size.Values = (
        44.979166666666670000
        891.645833333333300000
        232.833333333333300000
        55.562500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'ID'#352'T'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel11: TQRLabel
      Left = 608
      Top = 88
      Width = 33
      Height = 17
      Size.Values = (
        44.979166666666670000
        1608.666666666667000000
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
  end
  object QRBand1: TQRBand
    Left = 38
    Top = 191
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
    object QRExpr1: TQRExpr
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
      Expression = 'SUM(sqlRacuniStorno.ZNESEK_RACUNA)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 608
      Top = 12
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1608.666666666667000000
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
      ParentFont = False
      ResetAfterPrint = False
      Transparent = False
      Expression = 'SUM(sqlRacuniStorno.NOCITEV)'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
  end
  object sqlRacuniStorno: TFDQuery
    OnCalcFields = sqlRacuniStornoCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.DOKUMENT_ID, RA' +
        'CUNI.HOTEL_PROST,'
      
        '       case when RACUNI.GOST_ID=0 then RACUNI.NAZIV_GOST else GO' +
        'ST.NAZIV end as IME_GOSTA,'
      '       RACUNI.PRIJAVA_ID,'
      #9'     Trunc(RACUNI.DATUM_RACUNA) as DATUM,'
      #9'     RS.NOCITEV, RACUNI.ZNESEK_RACUNA,'
      '       RACUNI.PARTNER_ID, RACUNI.DAVCNAST, RACUNI.NAZIV_PARTNER,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV'
      'FROM RACUNI'
      '     left outer join GOST on GOST.GOST_ID = RACUNI.GOST_ID'
      #9'   left outer join OSEBJE on OSEBJE.OSEBA_ID = RACUNI.OSEBA_ID'
      
        '     left outer join (select RACUN_ID, RACUN_ZAP, sum(KOLICINA) ' +
        'NOCITEV'
      '                        from RACUN_STORITVE'
      '                       where VRSTA_STORITVE=3'
      
        '                      group by RACUN_ID, RACUN_ZAP) RS on RS.RAC' +
        'UN_ID = RACUNI.RACUN_ID'
      
        #9#9#9#9#9'                                  and RS.RACUN_ZAP = RACUNI' +
        '.RACUN_ZAP'
      'WHERE RACUNI.STATUS in (1,2) AND'
      '      RACUNI.TIP_PLACILO_ID = 0 AND'
      '      RACUNI.DAVCNAST is not null AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo'
      'order by RACUNI.DOKUMENT_ID')
    Left = 58
    Top = 20
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlRacuniStornoRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuniStornoRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuniStornoDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
    object sqlRacuniStornoHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacuniStornoIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlRacuniStornoPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacuniStornoDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlRacuniStornoNOCITEV: TFloatField
      FieldName = 'NOCITEV'
    end
    object sqlRacuniStornoZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniStornoOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
    end
    object sqlRacuniStornoOpis_vrsta: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_vrsta'
      Calculated = True
    end
    object sqlRacuniStornoOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Calculated = True
    end
    object sqlRacuniStornoStevilkaSobe: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StevilkaSobe'
      Calculated = True
    end
    object sqlRacuniStornoNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlRacuniStornoPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRacuniStornoDAVCNAST: TStringField
      FieldName = 'DAVCNAST'
      Size = 24
    end
    object sqlRacuniStornoNAZIV_PARTNER: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV_PARTNER'
      Size = 80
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
end
