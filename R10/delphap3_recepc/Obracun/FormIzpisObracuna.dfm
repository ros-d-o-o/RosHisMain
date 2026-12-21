object QRDnevniObrac: TQRDnevniObrac
  Left = 208
  Top = 78
  Width = 718
  Height = 747
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 87
  VertScrollBar.Range = 2000
  Caption = 'QuickReport List'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  TextHeight = 16
  object QuickReport: TQuickRep
    Left = 0
    Top = -87
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickReportBeforePrint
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
    OnNeedData = QuickReportNeedData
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
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 104
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        275.166666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 638
        Top = 4
        Width = 77
        Height = 17
        Size.Values = (
          44.979166666666670000
          1688.041666666667000000
          10.583333333333330000
          203.729166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran :  '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 36
        Top = 75
        Width = 59
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          198.437500000000000000
          156.104166666666700000)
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
      object QRLabel2: TQRLabel
        Left = 300
        Top = 75
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          793.750000000000000000
          198.437500000000000000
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
      object QRLabel4: TQRLabel
        Left = 436
        Top = 75
        Width = 23
        Height = 17
        Size.Values = (
          44.979166666666670000
          1153.583333333333000000
          198.437500000000000000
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
      object QRLabel5: TQRLabel
        Left = 580
        Top = 75
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1534.583333333333000000
          198.437500000000000000
          84.666666666666670000)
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
      object QRShape1: TQRShape
        Left = 0
        Top = 96
        Width = 625
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          254.000000000000000000
          1653.645833333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel20: TQRLabel
        Left = 188
        Top = 19
        Width = 240
        Height = 17
        Size.Values = (
          44.979166666666670000
          497.416666666666700000
          50.270833333333330000
          635.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DNEVNI OBRA'#268'UN RECEPCIJE  dne :  '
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
      object QRLabel21: TQRLabel
        Left = 428
        Top = 19
        Width = 42
        Height = 17
        Size.Values = (
          44.979166666666670000
          1132.416666666667000000
          50.270833333333330000
          111.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel21Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 8
        Top = 48
        Width = 29
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          127.000000000000000000
          76.729166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat :'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 48
        Top = 49
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          129.645833333333300000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv_obrate'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 819
      Width = 718
      Height = 24
      Frame.Width = 0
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
        Left = 581
        Top = 4
        Width = 99
        Height = 17
        Size.Values = (
          44.979166666666670000
          1537.229166666667000000
          10.583333333333330000
          261.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano  '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NogaVrste: TQRBand
      Left = 38
      Top = 178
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
      BandType = rbGroupFooter
      object QRLabel7: TQRLabel
        Left = 28
        Top = 3
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          74.083333333333330000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
        Left = 257
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          679.979166666667000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlStoritve_obr.KOLICINA)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 544
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_Storitve
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlStoritve_obr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NetoPromet: TQRBand
      Left = 38
      Top = 202
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel6: TQRLabel
        Left = 12
        Top = 3
        Width = 68
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          7.937500000000000000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NETO PROMET'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object ZnesekStoritev: TQRExpr
        Left = 544
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_Storitve
        OnPrint = ZnesekStoritevPrint
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlStoritve_obr.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GlavaPlacil: TQRBand
      Left = 38
      Top = 389
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel8: TQRLabel
        Left = 12
        Top = 19
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          50.270833333333330000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IZTR'#381'EK RECEPCIJE'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object NogaPlacil: TQRBand
      Left = 38
      Top = 444
      Width = 718
      Height = 91
      AlignToBottom = False
      BeforePrint = NogaPlacilBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        240.770833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel13: TQRLabel
        Left = 12
        Top = 63
        Width = 130
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          166.687500000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SALDO ODPRTIH RA'#268'UNOV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object KoncniSaldo: TQRDBText
        Left = 544
        Top = 60
        Width = 80
        Height = 16
        Size.Values = (
          42.333333333333330000
          1439.333333333333000000
          158.750000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracun
        DataField = 'KONCNI_SALDO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
        Left = 432
        Top = 21
        Width = 193
        Height = 4
        Size.Values = (
          10.583333333333300000
          1143.000000000000000000
          55.562500000000000000
          510.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 8
        Top = 84
        Width = 617
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          222.250000000000000000
          1632.479166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object ZnesekPlacil: TQRExpr
        Left = 544
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_Placila
        OnPrint = ZnesekPlacilPrint
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_placila.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 12
        Top = 22
        Width = 164
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          58.208333333333330000
          433.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obra'#269'un zajema ra'#269'une od '#353'tevilke '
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
      object MinR: TQRLabel
        Left = 180
        Top = 22
        Width = 25
        Height = 16
        Size.Values = (
          42.333333333333330000
          476.250000000000000000
          58.208333333333330000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MinR'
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
      object QRLabel24: TQRLabel
        Left = 227
        Top = 22
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          600.604166666666700000
          58.208333333333330000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do '#353'tevilke '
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
      object MaxR: TQRLabel
        Left = 283
        Top = 22
        Width = 26
        Height = 16
        Size.Values = (
          42.333333333333330000
          748.770833333333300000
          58.208333333333330000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MaxR'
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
        Left = 28
        Top = 3
        Width = 13
        Height = 17
        Size.Values = (
          44.979166666666670000
          74.083333333333330000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel42: TQRLabel
        Left = 12
        Top = 38
        Width = 152
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          100.541666666666700000
          402.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pregled zajema avans. ra'#269'. od '#353't.'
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
      object MinAvR: TQRLabel
        Left = 180
        Top = 38
        Width = 25
        Height = 16
        Size.Values = (
          42.333333333333330000
          476.250000000000000000
          100.541666666666700000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MinR'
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
      object QRLabel44: TQRLabel
        Left = 227
        Top = 38
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          600.604166666666700000
          100.541666666666700000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do '#353'tevilke '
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
      object MaxAvR: TQRLabel
        Left = 283
        Top = 38
        Width = 26
        Height = 16
        Size.Values = (
          42.333333333333330000
          748.770833333333300000
          100.541666666666700000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MaxR'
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
    object Glava_popust: TQRBand
      Left = 38
      Top = 237
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel14: TQRLabel
        Left = 12
        Top = 19
        Width = 110
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          50.270833333333330000
          291.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'INDIVIDUALNI POPUSTI'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object Noga_popust: TQRBand
      Left = 38
      Top = 292
      Width = 718
      Height = 97
      AlignToBottom = False
      BeforePrint = Noga_popustBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        256.645833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel15: TQRLabel
        Left = 28
        Top = 3
        Width = 13
        Height = 17
        Size.Values = (
          44.979166666666670000
          74.083333333333330000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 12
        Top = 43
        Width = 113
        Height = 17
        Size.Values = (
          44.979166666666670000
          31.750000000000000000
          113.770833333333300000
          298.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odprti saldo prej'#353'njega dne'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object ZacetniSaldo: TQRDBText
        Left = 544
        Top = 42
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          111.125000000000000000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlObracun
        DataField = 'ZACETNI_SALDO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape2: TQRShape
        Left = 432
        Top = 61
        Width = 193
        Height = 4
        Size.Values = (
          10.583333333333300000
          1143.000000000000000000
          161.395833333333000000
          510.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel12: TQRLabel
        Left = 12
        Top = 67
        Width = 76
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          177.270833333333300000
          201.083333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'BRUTO PROMET'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object ZnesekPopustov: TQRExpr
        Left = 544
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_Popusti
        OnPrint = ZnesekPopustovPrint
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_popusti.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object BrutoZnesek: TQRLabel
        Left = 544
        Top = 68
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          179.916666666667000000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'BrutoZnesek'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = BrutoZnesekPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaPrijav: TQRBand
      Left = 38
      Top = 630
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel16: TQRLabel
        Left = 12
        Top = 19
        Width = 149
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          50.270833333333330000
          394.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PREGLED SALDA PO PRIJAVAH'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object NogaPrijav: TQRBand
      Left = 38
      Top = 683
      Width = 718
      Height = 41
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.479166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel17: TQRLabel
        Left = 24
        Top = 6
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          15.875000000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
      object QRExpr3: TQRExpr
        Left = 559
        Top = 6
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1479.020833333333000000
          15.875000000000000000
          171.979166666666700000)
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
        Master = SubDetail_Prijave
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_prijave.DOLG)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 355
        Top = 6
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          939.270833333333300000
          15.875000000000000000
          171.979166666666700000)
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
        Master = SubDetail_Prijave
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_prijave.KORISTI)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 424
        Top = 6
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1121.833333333333000000
          15.875000000000000000
          171.979166666666700000)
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
        Master = SubDetail_Prijave
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_prijave.PLACA)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 492
        Top = 6
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1301.750000000000000000
          15.875000000000000000
          171.979166666666700000)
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
        Master = SubDetail_Prijave
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlSint_prijave.POPUST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr7: TQRExpr
        Left = 70
        Top = 6
        Width = 34
        Height = 16
        Size.Values = (
          42.333333333333330000
          185.208333333333300000
          15.875000000000000000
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
        Master = SubDetail_Prijave
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'COUNT'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GlavaStatist: TQRBand
      Left = 38
      Top = 724
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel18: TQRLabel
        Left = 12
        Top = 19
        Width = 121
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          50.270833333333330000
          320.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'STATISTIKA PO DR'#381'AVAH'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object NogaStatist: TQRBand
      Left = 38
      Top = 779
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
      object QRLabel19: TQRLabel
        Left = 28
        Top = 6
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          74.083333333333330000
          15.875000000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
      object QRExpr8: TQRExpr
        Left = 384
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1016.000000000000000000
          15.875000000000000000
          211.666666666667000000)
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
        Master = SubDetail_Statist
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlStatistika_obr.STEV_PRIJAV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 464
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1227.666666666670000000
          15.875000000000000000
          211.666666666667000000)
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
        Master = SubDetail_Statist
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlStatistika_obr.STEV_NOCITEV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetail_Storitve: TQRSubDetail
      Left = 38
      Top = 160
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
      Master = QuickReport
      DataSet = sqlStoritve_obr
      FooterBand = NetoPromet
      PrintBefore = False
      PrintIfEmpty = True
      object NazivStoritve: TQRDBText
        Left = 32
        Top = 1
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          2.645833333333333000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStoritve_obr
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
        Left = 257
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          679.979166666667000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritve_obr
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
        Left = 384
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1016.000000000000000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritve_obr
        DataField = 'CENA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Znesek: TQRDBText
        Left = 544
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritve_obr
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
    object Group_storitve: TQRGroup
      Left = 38
      Top = 142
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
      Expression = 'sqlStoritve_obr.DOMACI_TUJ + sqlStoritve_obr.VRSTA_STORITVE'
      FooterBand = NogaVrste
      Master = SubDetail_Storitve
      ReprintOnNewPage = False
      object OpisVrste: TQRLabel
        Left = 12
        Top = 1
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          2.645833333333333000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OpisVrste'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = OpisVrstePrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_Popusti: TQRSubDetail
      Left = 38
      Top = 272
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
      Master = QuickReport
      DataSet = sqlSint_popusti
      FooterBand = Noga_popust
      HeaderBand = Glava_popust
      PrintBefore = False
      PrintIfEmpty = True
      object NazivPopusta: TQRDBText
        Left = 32
        Top = 1
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          2.645833333333333000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlSint_popusti
        DataField = 'NAZIVPOPUSTA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object ZnestekPopust: TQRDBText
        Left = 544
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_popusti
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
    object SubDetail_Placila: TQRSubDetail
      Left = 38
      Top = 424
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
      Master = QuickReport
      DataSet = sqlSint_placila
      FooterBand = NogaPlacil
      HeaderBand = GlavaPlacil
      PrintBefore = False
      PrintIfEmpty = True
      object NazivPlacila: TQRDBText
        Left = 32
        Top = 0
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          0.000000000000000000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlSint_placila
        DataField = 'NAZIVPLACILA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object ZnesekPlac: TQRDBText
        Left = 544
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_placila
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
    object SubDetail_StornoRacuni: TQRSubDetail
      Left = 38
      Top = 570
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
      Master = QuickReport
      DataSet = sqlStornoRacuni
      FooterBand = NogaStornoRacuni
      HeaderBand = GlavaStornoRacuni
      PrintBefore = False
      PrintIfEmpty = False
      object Racun: TQRDBText
        Left = 24
        Top = 1
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          2.645833333333333000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStornoRacuni
        DataField = 'RACUN_ID'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object Zapored: TQRDBText
        Left = 72
        Top = 1
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          2.645833333333333000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStornoRacuni
        DataField = 'Opis_zapored'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object Gost: TQRDBText
        Left = 144
        Top = 1
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          381.000000000000000000
          2.645833333333333000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStornoRacuni
        DataField = 'NAZIV'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object Soba: TQRDBText
        Left = 424
        Top = 1
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          1121.833333333333000000
          2.645833333333333000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStornoRacuni
        DataField = 'StevilkaSobe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object QRDBText3: TQRDBText
        Left = 544
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          2.645833333333330000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStornoRacuni
        DataField = 'ZNESEK_RACUNA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object SubDetail_Prijave: TQRSubDetail
      Left = 38
      Top = 665
      Width = 718
      Height = 18
      AlignToBottom = False
      BeforePrint = SubDetail_PrijaveBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlSint_prijave
      FooterBand = NogaPrijav
      HeaderBand = GlavaPrijav
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText4: TQRDBText
        Left = 126
        Top = 1
        Width = 150
        Height = 17
        Size.Values = (
          44.979166666666670000
          333.375000000000000000
          2.645833333333333000
          396.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'NAZIV'
        OnPrint = PrijavljenPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SobaGosta: TQRDBText
        Left = 24
        Top = 1
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          2.645833333333333000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'PROSTOR_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Prijava: TQRDBText
        Left = 62
        Top = 1
        Width = 44
        Height = 17
        Size.Values = (
          44.979166666666670000
          164.041666666666700000
          2.645833333333333000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'PRIJAVA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Koristi: TQRDBText
        Left = 355
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          939.270833333333300000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'KORISTI'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Placa: TQRDBText
        Left = 424
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1121.833333333333000000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'PLACA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Popust: TQRDBText
        Left = 492
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1301.750000000000000000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'POPUST'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Dolg: TQRDBText
        Left = 559
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1479.020833333333000000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'DOLG'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Prijavljen: TQRDBText
        Left = 108
        Top = 1
        Width = 10
        Height = 17
        Size.Values = (
          44.979166666666670000
          285.750000000000000000
          2.645833333333333000
          26.458333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'PRIJAVLJEN'
        OnPrint = PrijavljenPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 279
        Top = 1
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          738.187500000000000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlSint_prijave
        DataField = 'DAT_ODH'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_Statist: TQRSubDetail
      Left = 38
      Top = 759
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
      Master = QuickReport
      DataSet = sqlStatistika_obr
      FooterBand = NogaStatist
      HeaderBand = GlavaStatist
      PrintBefore = False
      PrintIfEmpty = False
      object Drzava_id: TQRDBText
        Left = 32
        Top = 1
        Width = 51
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          2.645833333333333000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStatistika_obr
        DataField = 'DRZAVA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object StevPrijav: TQRDBText
        Left = 384
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1016.000000000000000000
          7.937500000000000000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStatistika_obr
        DataField = 'STEV_PRIJAV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object StevNocitev: TQRDBText
        Left = 464
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1227.666666666670000000
          7.937500000000000000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStatistika_obr
        DataField = 'STEV_NOCITEV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 96
        Top = 1
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          254.000000000000000000
          2.645833333333333000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStatistika_obr
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 168
        Top = 1
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          444.500000000000000000
          2.645833333333333000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStatistika_obr
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaStornoRacuni: TQRBand
      Left = 38
      Top = 535
      Width = 718
      Height = 35
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel10: TQRLabel
        Left = 12
        Top = 19
        Width = 166
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          50.270833333333330000
          439.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PREGLED STORNIRANIH RA'#268'UNOV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
    object NogaStornoRacuni: TQRBand
      Left = 38
      Top = 590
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
      object QRLabel22: TQRLabel
        Left = 24
        Top = 6
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          15.875000000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
      object QRExpr10: TQRExpr
        Left = 544
        Top = 3
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1439.333333333330000000
          7.937500000000000000
          211.666666666667000000)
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
        Master = SubDetail_StornoRacuni
        OnPrint = ZnesekPlacilPrint
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlStornoRacuni.ZNESEK_RACUNA)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
  end
  object sqlStoritve_obr: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_STORITVE.DOMACI_TUJ, SINT_STORITVE.VRSTA_STORITVE,'
      '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV,'
      
        '       Sum(SINT_STORITVE.KOLICINA) as KOLICINA, SINT_STORITVE.CE' +
        'NA, Sum(SINT_STORITVE.ZNESEK) as ZNESEK'
      'FROM SINT_STORITVE, STORITEV'
      
        'WHERE SINT_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) ' +
        'AND'
      '      SINT_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      '      SINT_STORITVE.OBRAT_ID =:Obrat AND'
      '      SINT_STORITVE.DATUM =:Datum'
      'GROUP BY SINT_STORITVE.DOMACI_TUJ, SINT_STORITVE.VRSTA_STORITVE,'
      
        '       SINT_STORITVE.STORITEV_ID, STORITEV.NAZIV,SINT_STORITVE.C' +
        'ENA'
      'ORDER BY SINT_STORITVE.DOMACI_TUJ,'
      '         SINT_STORITVE.VRSTA_STORITVE,'
      '         SINT_STORITVE.STORITEV_ID'
      '')
    Left = 196
    Top = 18
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        Value = 35815d
      end>
    object sqlStoritve_obrDOMACI_TUJ: TFloatField
      FieldName = 'DOMACI_TUJ'
    end
    object sqlStoritve_obrVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStoritve_obrSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritve_obrNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStoritve_obrKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStoritve_obrCENA: TFloatField
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritve_obrZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlStatistika_obr: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT SINT_GOSTI.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev'
      'FROM SINT_GOSTI, DRZAVA'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM = :Datum AND'
      '      SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+)'
      'GROUP BY SINT_GOSTI.DRZAVA_ID, DRZAVA.OZNAKA, DRZAVA.NAZIV'
      'ORDER BY SINT_GOSTI.DRZAVA_ID')
    Left = 286
    Top = 17
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        Value = 35796d
      end>
    object sqlStatistika_obrDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlStatistika_obrOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStatistika_obrNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlStatistika_obrSTEV_PRIJAV: TFloatField
      FieldName = 'STEV_PRIJAV'
    end
    object sqlStatistika_obrSTEV_NOCITEV: TFloatField
      FieldName = 'STEV_NOCITEV'
    end
  end
  object sqlStornoRacuni: TFDQuery
    OnCalcFields = sqlStornoRacuniCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, RACUNI.ZNESEK_RACUNA,'
      '       RACUNI.PRIJAVA_ID, GOST.NAZIV'
      'FROM RACUNI, GOST'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.STATUS = 3 AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo'
      ''
      '')
    Left = 378
    Top = 15
    ParamData = <
      item
        Name = 'Obrat'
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
    object sqlStornoRacuniRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlStornoRacuniRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlStornoRacuniZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStornoRacuniNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlStornoRacuniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlStornoRacuniOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Calculated = True
    end
    object sqlStornoRacuniStevilkaSobe: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StevilkaSobe'
      Calculated = True
    end
  end
  object sqlObracun: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select DATUM,DATUM_URA_OD,DATUM_URA_DO,ZACETNI_SALDO, KONCNI_SAL' +
        'DO'
      'from OBRACUN'
      'where OBRAT_ID = :Obrat'
      '  and DATUM = :Datum')
    Left = 80
    Top = 18
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlObracunDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlObracunDATUM_URA_OD: TDateTimeField
      FieldName = 'DATUM_URA_OD'
    end
    object sqlObracunDATUM_URA_DO: TDateTimeField
      FieldName = 'DATUM_URA_DO'
    end
    object sqlObracunZACETNI_SALDO: TFloatField
      FieldName = 'ZACETNI_SALDO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlObracunKONCNI_SALDO: TFloatField
      FieldName = 'KONCNI_SALDO'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlSint_placila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PLACILO.TIP_PLACILO as NazivPlacila, SINT_PLACILA.ZNESEK'
      'from SINT_PLACILA,PLACILO'
      'where SINT_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and SINT_PLACILA.OBRAT_ID = :Obrat'
      '  and SINT_PLACILA.DATUM = :Datum'
      'order by PLACILO.ZAVEZANEC,SINT_PLACILA.TIP_PLACILO_ID')
    Left = 460
    Top = 16
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlSint_placilaNAZIVPLACILA: TStringField
      FieldName = 'NAZIVPLACILA'
    end
    object sqlSint_placilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlSint_popusti: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select POPUST.NAZIV as NazivPopusta, SINT_POPUSTI.ZNESEK'
      'from SINT_POPUSTI,POPUST'
      'where SINT_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '  and SINT_POPUSTI.OBRAT_ID = :Obrat'
      '  and SINT_POPUSTI.DATUM = :Datum'
      'order by SINT_POPUSTI.POPUST_ID')
    Left = 544
    Top = 16
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlSint_popustiNAZIVPOPUSTA: TStringField
      FieldName = 'NAZIVPOPUSTA'
      Size = 30
    end
    object sqlSint_popustiZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object sqlSint_prijave: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select SINT_PRIJAVE.PROSTOR_ID, SINT_PRIJAVE.PRIJAVA_ID, SINT_PR' +
        'IJAVE.PRIJAVLJEN,'
      '       GOST.NAZIV, PRIJAVA.DAT_ODH,'
      
        '       SINT_PRIJAVE.KORISTI, SINT_PRIJAVE.PLACA, SINT_PRIJAVE.PO' +
        'PUST, SINT_PRIJAVE.DOLG'
      'from SINT_PRIJAVE,PRIJAVA,GOST '
      'where PRIJAVA.GOST_ID = GOST.GOST_ID'
      '  and SINT_PRIJAVE.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '  and SINT_PRIJAVE.OBRAT_ID = :Obrat'
      '  and SINT_PRIJAVE.DATUM = :Datum'
      'order by SINT_PRIJAVE.PROSTOR_ID,SINT_PRIJAVE.PRIJAVA_ID'
      '')
    Left = 620
    Top = 16
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
      end>
    object sqlSint_prijavePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
    end
    object sqlSint_prijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlSint_prijavePRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlSint_prijaveNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlSint_prijaveKORISTI: TFloatField
      FieldName = 'KORISTI'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSint_prijavePLACA: TFloatField
      FieldName = 'PLACA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSint_prijavePOPUST: TFloatField
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSint_prijaveDOLG: TFloatField
      FieldName = 'DOLG'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlSint_prijaveDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 344
    Top = 296
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 352
    Top = 304
  end
end
