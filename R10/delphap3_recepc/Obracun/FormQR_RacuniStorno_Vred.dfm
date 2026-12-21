object QR_RacuniStorno_Vred: TQR_RacuniStorno_Vred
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
      Left = 0
      Top = 3
      Width = 182
      Height = 17
      Size.Values = (
        44.979166666666670000
        0.000000000000000000
        7.937500000000000000
        481.541666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'IMEGOSTA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object SobaGosta: TQRDBText
      Left = 219
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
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
      DataField = 'DATUM_RACUNA'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText3: TQRDBText
      Left = 538
      Top = 3
      Width = 67
      Height = 17
      Size.Values = (
        44.979166666666670000
        1423.458333333333000000
        7.937500000000000000
        177.270833333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'RECEPTOR_S'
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
      Left = 285
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        754.062500000000000000
        7.937500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'STORNO'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText6: TQRDBText
      Left = 185
      Top = 3
      Width = 30
      Height = 17
      Size.Values = (
        44.979166666666670000
        489.479166666666700000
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
      DataField = 'PROSTOR_ID'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText8: TQRDBText
      Left = 612
      Top = 3
      Width = 106
      Height = 17
      Size.Values = (
        44.979166666666670000
        1619.250000000000000000
        7.937500000000000000
        280.458333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'RECEPTOR'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText1: TQRDBText
      Left = 338
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666700000
        7.937500000000000000
        158.750000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'ZNESEK_STORNO'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText5: TQRDBText
      Left = 409
      Top = 3
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        1082.145833333333000000
        7.937500000000000000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      DataSet = sqlRacuniStorno
      DataField = 'RACUN'
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FullJustify = False
      MaxBreakChars = 0
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRDBText7: TQRDBText
      Left = 468
      Top = 3
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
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
      DataSet = sqlRacuniStorno
      DataField = 'ZNESEK'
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
      Left = 196
      Top = 22
      Width = 409
      Height = 20
      Size.Values = (
        52.916666666666670000
        518.583333333333300000
        58.208333333333330000
        1082.145833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'PREGLED RA'#268'UNOV S STORNIRANO VREDNOSTJO'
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
      Left = 285
      Top = 88
      Width = 64
      Height = 17
      Size.Values = (
        44.979166666666670000
        754.062500000000000000
        232.833333333333300000
        169.333333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Storno ra'#269'un'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel4: TQRLabel
      Left = 219
      Top = 88
      Width = 31
      Height = 17
      Size.Values = (
        44.979166666666670000
        579.437500000000000000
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
      Left = 538
      Top = 88
      Width = 41
      Height = 17
      Size.Values = (
        44.979166666666670000
        1423.458333333333000000
        232.833333333333300000
        108.479166666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Storniral'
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
      Left = 408
      Top = 88
      Width = 48
      Height = 17
      Size.Values = (
        44.979166666666670000
        1079.500000000000000000
        232.833333333333300000
        127.000000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zaklj. ra'#269'.'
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
      Left = 352
      Top = 88
      Width = 50
      Height = 17
      Size.Values = (
        44.979166666666670000
        931.333333333333300000
        232.833333333333300000
        132.291666666666700000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Vr. storno'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel3: TQRLabel
      Left = 185
      Top = 88
      Width = 26
      Height = 17
      Size.Values = (
        44.979166666666670000
        489.479166666666700000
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
      Left = 612
      Top = 88
      Width = 39
      Height = 17
      Size.Values = (
        44.979166666666670000
        1619.250000000000000000
        232.833333333333300000
        103.187500000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zaklju'#269'il'
      Color = clWhite
      Transparent = False
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      VerticalAlignment = tlTop
      FontSize = 8
    end
    object QRLabel10: TQRLabel
      Left = 476
      Top = 88
      Width = 54
      Height = 17
      Size.Values = (
        44.979166666666670000
        1259.416666666667000000
        232.833333333333300000
        142.875000000000000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Zaklj. vred.'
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
      Left = 338
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        894.291666666666700000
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
      Expression = 'SUM(sqlRacuniStorno.ZNESEK_STORNO)'
      Mask = '##,###,##0.00'
      ExportAs = exptText
      WrapStyle = BreakOnSpaces
      FontSize = 8
    end
    object QRExpr2: TQRExpr
      Left = 468
      Top = 12
      Width = 60
      Height = 17
      Size.Values = (
        44.979166666666670000
        1238.250000000000000000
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
      Expression = 'SUM(sqlRacuniStorno.ZNESEK)'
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
      
        'select s.dokument_id storno, s.znesek_racuna znesek_storno,s.pop' +
        'ust popust_s, s.datum_racuna datum_s,'
      '       r.dokument_id racun, r.znesek_racuna znesek,'
      '       (nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+'
      '        nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+'
      '        nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+'
      '        nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0)) popust,'
      '       r.datum_racuna, r.prijava_id prijava,r.status,'
      
        '       r.prostor_id,k.imegosta, ss.naziv receptor_s, sr.naziv re' +
        'ceptor, s.opomba'
      'from racuni r, osebje sr, osebje ss, kartprij k,'
      '(select r.racun_id, r.racun_zap, r.dokument_id,'
      
        '        r.prijava_id, r.znesek_racuna, r.datum_racuna, r.hotel_p' +
        'rost, r.oseba_id,'
      '        sum((nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+'
      '             nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+'
      '             nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+'
      
        '             nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0))) po' +
        'pust,'
      '            r.prostor_id, r.status, r.opomba'
      'from racuni r'
      'where r.obrat_id = :Obrat and'
      '      r.datum_racuna >= :DatumOd and'
      '      r.datum_racuna <= :DatumDo and'
      '      nvl(r.Opomba, '#39' '#39') not like '#39'Storno ra'#269'un po ra'#269'unu:%'#39' and'
      '      r.status = 3'
      
        'group by racun_id,r.racun_zap,r.dokument_id,r.prijava_id,r.znese' +
        'k_racuna,r.datum_racuna,r.hotel_prost,r.oseba_id,r.prostor_id,r.' +
        'status, r.opomba) s'
      'where r.prijava_id = s.prijava_id'
      '  and (r.znesek_racuna <> s.znesek_racuna or'
      '       (nvl(vr_proc_popust_1,0)+nvl(znesek_popust_1,0)+'
      '        nvl(vr_proc_popust_2,0)+nvl(znesek_popust_2,0)+'
      '        nvl(vr_proc_popust_3,0)+nvl(znesek_popust_3,0)+'
      
        '        nvl(vr_proc_popust_4,0)+nvl(znesek_popust_4,0)) <> s.pop' +
        'ust)'
      '  and r.hotel_prost = s.hotel_prost'
      '  and trunc(r.datum_racuna) = trunc(s.datum_racuna)'
      '  and r.oseba_id = sr.oseba_id'
      '  and s.oseba_id = ss.oseba_id'
      '  and r.prijava_id = k.prijava_id'
      '  and r.status <> 3'
      '')
    Left = 80
    Top = 22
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
    object sqlRacuniStornoSTORNO: TStringField
      FieldName = 'STORNO'
    end
    object sqlRacuniStornoZNESEK_STORNO: TFloatField
      FieldName = 'ZNESEK_STORNO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniStornoPOPUST_S: TFloatField
      FieldName = 'POPUST_S'
    end
    object sqlRacuniStornoDATUM_S: TDateTimeField
      FieldName = 'DATUM_S'
    end
    object sqlRacuniStornoRACUN: TStringField
      FieldName = 'RACUN'
    end
    object sqlRacuniStornoZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuniStornoPOPUST: TFloatField
      FieldName = 'POPUST'
    end
    object sqlRacuniStornoDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacuniStornoPRIJAVA: TFloatField
      FieldName = 'PRIJAVA'
    end
    object sqlRacuniStornoSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacuniStornoPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlRacuniStornoIMEGOSTA: TStringField
      FieldName = 'IMEGOSTA'
      Size = 50
    end
    object sqlRacuniStornoRECEPTOR_S: TStringField
      FieldName = 'RECEPTOR_S'
      Size = 50
    end
    object sqlRacuniStornoRECEPTOR: TStringField
      FieldName = 'RECEPTOR'
      Size = 50
    end
    object sqlRacuniStornoOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 150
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
