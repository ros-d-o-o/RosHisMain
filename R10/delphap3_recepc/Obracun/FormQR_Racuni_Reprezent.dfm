object QR_Racuni_Reprezent: TQR_Racuni_Reprezent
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
    Top = 177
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
      Left = 200
      Top = 3
      Width = 160
      Height = 17
      Size.Values = (
        44.979166666666670000
        529.166666666666700000
        7.937500000000000000
        423.333333333333300000)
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
      Left = 575
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1521.354166666667000000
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
      Width = 43
      Height = 17
      Size.Values = (
        44.979166666666670000
        116.416666666666700000
        7.937500000000000000
        113.770833333333300000)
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
      Left = 145
      Top = 3
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        383.645833333333300000
        7.937500000000000000
        140.229166666666700000)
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
      Left = 90
      Top = 3
      Width = 53
      Height = 17
      Size.Values = (
        44.979166666666670000
        238.125000000000000000
        7.937500000000000000
        140.229166666666700000)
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
      Left = 543
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        1436.687500000000000000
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
      Left = 374
      Top = 3
      Width = 140
      Height = 17
      Size.Values = (
        44.979166666666670000
        989.541666666666700000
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
      DataField = 'NAZIV_PLACNIK'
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
    Top = 278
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
      Left = 230
      Top = 22
      Width = 324
      Height = 20
      Size.Values = (
        52.916666666666670000
        608.541666666666700000
        58.208333333333330000
        857.250000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREGLED RA'#268'UNOV - REPREZENTANCA'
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
      Left = 200
      Top = 88
      Width = 47
      Height = 17
      Size.Values = (
        44.979166666666670000
        529.166666666666700000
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
      Left = 20
      Top = 88
      Width = 75
      Height = 17
      Size.Values = (
        44.979166666666670000
        52.916666666666670000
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
    object QRLabel4: TQRLabel
      Left = 575
      Top = 88
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        1521.354166666667000000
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
      Left = 654
      Top = 88
      Width = 74
      Height = 17
      Size.Values = (
        44.979166666666670000
        1730.375000000000000000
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
      Left = 145
      Top = 88
      Width = 28
      Height = 17
      Size.Values = (
        44.979166666666670000
        383.645833333333300000
        232.833333333333300000
        74.083333333333330000)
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
    object QRLabel8: TQRLabel
      Left = 90
      Top = 88
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        238.125000000000000000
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
    object QRLabel3: TQRLabel
      Left = 543
      Top = 88
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        1436.687500000000000000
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
    object QRLabel6: TQRLabel
      Left = 374
      Top = 88
      Width = 69
      Height = 17
      Size.Values = (
        44.979166666666670000
        989.541666666666700000
        232.833333333333300000
        182.562500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Nosilec pla'#269'ila'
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
    Top = 238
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
  end
  object QRGroup1: TQRGroup
    Left = 38
    Top = 155
    Width = 718
    Height = 22
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      58.208333333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    Expression = 'sqlRacuniStorno.TIP_PLACILO'
    FooterBand = QRBand2
    Master = Owner
    ReprintOnNewPage = False
    object QRDBText10: TQRDBText
      Left = 0
      Top = 3
      Width = 72
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        190.500000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'TIP_PLACILO'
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
  object QRBand2: TQRBand
    Left = 38
    Top = 213
    Width = 718
    Height = 25
    AlignToBottom = False
    TransparentBand = False
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      66.145833333333330000
      1899.708333333333000000)
    PreCaluculateBandHeight = False
    KeepOnOnePage = False
    BandType = rbGroupFooter
    object QRExpr2: TQRExpr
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
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      Color = clWhite
      ParentFont = False
      ResetAfterPrint = True
      Transparent = False
      Expression = 'SUM(sqlRacuniStorno.ZNESEK_RACUNA)'
      Mask = '##,###,##0.00'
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
      
        '       decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,GOST.NAZIV) as ' +
        'IME_GOSTA,'
      
        '       RACUNI.PRIJAVA_ID, Trunc(RACUNI.DATUM_RACUNA) as DATUM, R' +
        'ACUNI.ZNESEK_RACUNA,'
      '       P.TIP_PLACILO, P.PARTNER_ID, P.NAZIV as NAZIV_PLACNIK,'
      '       RACUNI.OPOMBA, OSEBJE.NAZIV'
      'FROM RACUNI, GOST, OSEBJE,'
      
        '     (select RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, ' +
        'PLACILO.TIP_PLACILO,'
      '             RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV'
      '      from RACUNI_PLACILA, PLACILO, PARTNER'
      '      where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      
        '        and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_' +
        'ID'
      '        and PLACILO.TIP_PARTNER = 5) P'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+) AND'
      '      RACUNI.STATUS in (1,2) AND'
      '      RACUNI.RACUN_ID = P.RACUN_ID AND'
      '      RACUNI.RACUN_ZAP = P.RACUN_ZAP AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo'
      'order by P.TIP_PLACILO,RACUNI.DOKUMENT_ID'
      '')
    Left = 58
    Top = 20
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'DatumOd'
        DataType = ftDate
      end
      item
        Name = 'DatumDo'
        DataType = ftDate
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
    object sqlRacuniStornoTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlRacuniStornoPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlRacuniStornoNAZIV_PLACNIK: TStringField
      FieldName = 'NAZIV_PLACNIK'
      Size = 80
    end
    object sqlRacuniStornoNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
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
