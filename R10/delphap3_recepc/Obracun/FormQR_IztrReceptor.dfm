object QRIztrzekReceptor: TQRIztrzekReceptor
  Left = 181
  Top = 63
  Width = 813
  Height = 594
  HorzScrollBar.Range = 1200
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
    Top = -4
    Width = 794
    Height = 1123
    ShowingPreview = True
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
    object SkupajPlacila: TQRBand
      Left = 38
      Top = 215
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
      object QRLabel6: TQRLabel
        Left = 64
        Top = 16
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          42.333333333333330000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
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
      object QRShape2: TQRShape
        Left = 248
        Top = 4
        Width = 153
        Height = 4
        Size.Values = (
          10.583333333333300000
          656.166666666667000000
          10.583333333333300000
          404.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr1: TQRExpr
        Left = 275
        Top = 15
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          727.604166666667000000
          39.687500000000000000
          317.500000000000000000)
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
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SqlPlacila.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 534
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
        Text = 'Tiskano '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 121
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.145833333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 658
        Top = 4
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1740.958333333333000000
          10.583333333333330000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran: '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 256
        Top = 30
        Width = 123
        Height = 17
        Size.Values = (
          44.979166666666670000
          677.333333333333300000
          79.375000000000000000
          325.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IZTR'#381'EK RECEPTORJA'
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
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          190.500000000000000000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 64
        Top = 72
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          190.500000000000000000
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
      object QRLabel3: TQRLabel
        Left = 224
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          592.666666666666700000
          121.708333333333300000
          58.208333333333330000)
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
      object DatumUraOd: TQRLabel
        Left = 248
        Top = 46
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
          121.708333333333300000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumUraOd'
        Color = clWhite
        OnPrint = DatumUraOdPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 336
        Top = 46
        Width = 20
        Height = 17
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
          121.708333333333300000
          52.916666666666670000)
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
      object DatumUraDo: TQRLabel
        Left = 360
        Top = 46
        Width = 53
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          121.708333333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumUraDo'
        Color = clWhite
        OnPrint = DatumUraDoPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 8
        Top = 88
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          232.833333333333300000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Receptor '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_recept: TQRLabel
        Left = 64
        Top = 88
        Width = 59
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          232.833333333333300000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv_recept'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = Naziv_receptPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape4: TQRShape
        Left = 8
        Top = 109
        Width = 585
        Height = 4
        Size.Values = (
          10.583333333333300000
          21.166666666666700000
          288.395833333333000000
          1547.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object GlavaRacun: TQRBand
      Left = 38
      Top = 413
      Width = 718
      Height = 68
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        179.916666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel5: TQRLabel
        Left = 24
        Top = 41
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          108.479166666666700000
          74.083333333333330000)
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
      object QRLabel7: TQRLabel
        Left = 563
        Top = 41
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1489.604166666667000000
          108.479166666666700000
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
      object QRShape3: TQRShape
        Left = 0
        Top = 61
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          161.395833333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel8: TQRLabel
        Left = 93
        Top = 41
        Width = 42
        Height = 17
        Size.Values = (
          44.979166666666670000
          246.062500000000000000
          108.479166666666700000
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
      object QRLabel10: TQRLabel
        Left = 229
        Top = 41
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          605.895833333333300000
          108.479166666666700000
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
      object QRLabel11: TQRLabel
        Left = 459
        Top = 41
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          1214.437500000000000000
          108.479166666666700000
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
      object QRLabel12: TQRLabel
        Left = 256
        Top = 22
        Width = 105
        Height = 17
        Size.Values = (
          44.979166666666670000
          677.333333333333300000
          58.208333333333330000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'ZBIRNIK RA'#268'UNOV'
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
      object QRLabel14: TQRLabel
        Left = 157
        Top = 41
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          415.395833333333300000
          108.479166666666700000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Status'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaPlacila: TQRBand
      Left = 38
      Top = 159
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
      BandType = rbGroupHeader
      object QRLabel2: TQRLabel
        Left = 64
        Top = 5
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          169.333333333333300000
          13.229166666666670000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tip pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 360
        Top = 5
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          13.229166666666670000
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
        Left = 16
        Top = 25
        Width = 457
        Height = 4
        Size.Values = (
          10.583333333333300000
          42.333333333333300000
          66.145833333333300000
          1209.145833333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object SubDetail_Placila: TQRSubDetail
      Left = 38
      Top = 191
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
      Master = QuickReport
      DataSet = dmObracun.SqlPlacila
      FooterBand = SkupajPlacila
      HeaderBand = GlavaPlacila
      PrintBefore = False
      PrintIfEmpty = False
      object Naziv_placila: TQRDBText
        Left = 64
        Top = 4
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          169.333333333333300000
          10.583333333333330000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlPlacila
        DataField = 'TIP_PLACILO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Znesek_placila: TQRDBText
        Left = 275
        Top = 4
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          727.604166666667000000
          10.583333333333300000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.SqlPlacila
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
    object Glava_dev_plac: TQRBand
      Left = 38
      Top = 256
      Width = 718
      Height = 72
      AlignToBottom = False
      BeforePrint = Glava_dev_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel15: TQRLabel
        Left = 262
        Top = 19
        Width = 127
        Height = 16
        Size.Values = (
          42.333333333333330000
          693.208333333333300000
          50.270833333333330000
          336.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IZTR'#381'EK DEVIZNIH PLA'#268'IL'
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
      object QRLabel20: TQRLabel
        Left = 24
        Top = 43
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          113.770833333333300000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tip pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel21: TQRLabel
        Left = 88
        Top = 43
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          113.770833333333300000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Valuta'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel22: TQRLabel
        Left = 232
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          613.833333333333300000
          113.770833333333300000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Devizni znesek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 396
        Top = 43
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          1047.750000000000000000
          113.770833333333300000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tolarski znesek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 61
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          161.395833333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel24: TQRLabel
        Left = 136
        Top = 43
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          113.770833333333300000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Oznaka'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Group_dev_plac: TQRGroup
      Left = 38
      Top = 328
      Width = 718
      Height = 24
      AlignToBottom = False
      BeforePrint = Group_dev_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sqlDevizna_placila.TIP_PLACILO_ID'
      FooterBand = Skup_dev_plac_tip
      Master = SubDetail_dev_plac
      ReprintOnNewPage = False
      object QRDBText7: TQRDBText
        Left = 24
        Top = 3
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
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
    object SubDetail_dev_plac: TQRSubDetail
      Left = 38
      Top = 352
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
      Master = QuickReport
      DataSet = sqlDevizna_placila
      HeaderBand = Glava_dev_plac
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText3: TQRDBText
        Left = 339
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          896.937500000000000000
          7.937500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'ZNESEK_SIT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 179
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          473.604166666667000000
          7.937500000000000000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'ZNESEK_DEV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 88
        Top = 3
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          7.937500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'VALUTA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 136
        Top = 3
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          7.937500000000000000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 472
        Top = 3
        Width = 15
        Height = 17
        Size.Values = (
          44.979166666666670000
          1248.833333333333000000
          7.937500000000000000
          39.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SIT'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel17: TQRLabel
        Left = 326
        Top = 3
        Width = 13
        Height = 17
        Size.Values = (
          44.979166666666670000
          862.541666666666700000
          7.937500000000000000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '----'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Skup_dev_plac_tip: TQRBand
      Left = 38
      Top = 376
      Width = 718
      Height = 37
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        97.895833333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object SkupDevPlac_tip: TQRExpr
        Left = 339
        Top = 3
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          896.937500000000000000
          7.937500000000000000
          317.500000000000000000)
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
        Master = SubDetail_dev_plac
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlDevizna_placila.ZNESEK_SIT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel18: TQRLabel
        Left = 472
        Top = 3
        Width = 15
        Height = 17
        Size.Values = (
          44.979166666666670000
          1248.833333333333000000
          7.937500000000000000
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
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel25: TQRLabel
        Left = 24
        Top = 3
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          7.937500000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj -'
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
      object QRDBText2: TQRDBText
        Left = 64
        Top = 3
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          169.333333333333300000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlDevizna_placila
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
      object QRShape7: TQRShape
        Left = 16
        Top = 22
        Width = 473
        Height = 2
        Size.Values = (
          5.291666666666670000
          42.333333333333300000
          58.208333333333300000
          1251.479166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object SubDetail_Racuni: TQRSubDetail
      Left = 38
      Top = 481
      Width = 718
      Height = 33
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        87.312500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = dmObracun.SqlRacuni
      HeaderBand = GlavaRacun
      PrintBefore = False
      PrintIfEmpty = False
      object Racun: TQRDBText
        Left = 45
        Top = 12
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          119.062500000000000000
          31.750000000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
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
        Left = 93
        Top = 12
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          246.062500000000000000
          31.750000000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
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
      object Status: TQRDBText
        Left = 157
        Top = 12
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          415.395833333333300000
          31.750000000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
        DataField = 'Opis_status'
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
        Left = 229
        Top = 12
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          605.895833333333300000
          31.750000000000000000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
        DataField = 'ImeGosta'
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
        Left = 459
        Top = 12
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          1214.437500000000000000
          31.750000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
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
      object Znesek: TQRDBText
        Left = 515
        Top = 12
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1362.604166666667000000
          31.750000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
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
      object DokumID: TQRDBText
        Left = 0
        Top = 12
        Width = 44
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          31.750000000000000000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.SqlRacuni
        DataField = 'DOKUMENT_ID'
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
    end
    object SubDetail_PlacRacuna: TQRSubDetail
      Left = 38
      Top = 514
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
      Master = SubDetail_Racuni
      DataSet = tblPlacRac
      PrintBefore = False
      PrintIfEmpty = False
      object Racun_plac: TQRDBText
        Left = 72
        Top = 2
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          5.291666666666667000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tblPlacRac
        DataField = 'NAZIVPLACILA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Partner: TQRDBText
        Left = 176
        Top = 2
        Width = 84
        Height = 17
        Size.Values = (
          44.979166666666670000
          465.666666666666700000
          5.291666666666667000
          222.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tblPlacRac
        DataField = 'NAZIVPARTNERJA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object ZnesekPlac: TQRDBText
        Left = 515
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1362.604166666667000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tblPlacRac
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
  end
  object sqlDevizna_placila: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO,'
      '       RACUNI_PLACILA.VALUTA_ID, VALUTA.OZNAKA,'
      
        '       DECODE(RACUNI_PLACILA.VALUTA_ID,:VValuta,999,RACUNI_PLACI' +
        'LA.VALUTA_ID) as OZN_VAL,'
      '       sum(RACUNI_PLACILA.DEVIZNI_ZNESEK) as Znesek_dev,'
      '       sum(RACUNI_PLACILA.ZNESEK) as Znesek_sit'
      'FROM RACUNI_PLACILA, PLACILO, VALUTA'
      'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND'
      '      RACUNI_PLACILA.VALUTA_ID = VALUTA.VALUTA_ID AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.OSEBA_ID = :Oseba AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      'GROUP BY RACUNI_PLACILA.TIP_PLACILO_ID,'
      '         PLACILO.TIP_PLACILO,'
      '         RACUNI_PLACILA.VALUTA_ID,'
      '         VALUTA.OZNAKA'
      'ORDER BY RACUNI_PLACILA.TIP_PLACILO_ID,OZN_VAL')
    Left = 560
    Top = 46
    ParamData = <
      item
        Name = 'VValuta'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Oseba'
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
      end>
    object sqlDevizna_placilaTIP_PLACILO_ID: TFloatField
      FieldName = 'TIP_PLACILO_ID'
    end
    object sqlDevizna_placilaTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlDevizna_placilaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlDevizna_placilaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDevizna_placilaZNESEK_DEV: TFloatField
      FieldName = 'ZNESEK_DEV'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlDevizna_placilaZNESEK_SIT: TFloatField
      FieldName = 'ZNESEK_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlDevizna_placilaOZN_VAL: TFloatField
      FieldName = 'OZN_VAL'
    end
  end
  object tblPlacRac: TFDQuery
    MasterSource = dmObracun.dsSqlRacuni
    MasterFields = 'RACUN_ID;RACUN_ZAP'
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.RACUN_ZAP,'
      '       PLACILO.TIP_PLACILO as NazivPlacila,'
      '       PARTNER.NAZIV as NazivPartnerja,'
      '       RACUNI_PLACILA.ZNESEK'
      
        'from RACUNI_PLACILA left outer join PLACILO on RACUNI_PLACILA.TI' +
        'P_PLACILO_ID = PLACILO.TIP_PLACILO_ID '
      
        '                    left outer join PARTNER on RACUNI_PLACILA.PA' +
        'RTNER_ID = PARTNER.PARTNER_ID'
      'where RACUNI_PLACILA.RACUN_ID = :RACUN_ID AND'
      '      RACUNI_PLACILA.RACUN_ZAP = :RACUN_ZAP'
      '')
    Left = 354
    Top = 50
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        Size = 8
      end
      item
        Name = 'RACUN_ZAP'
        DataType = ftFloat
        Size = 8
      end>
    object tblPlacRacRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object tblPlacRacRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object tblPlacRacNAZIVPLACILA: TStringField
      FieldName = 'NAZIVPLACILA'
    end
    object tblPlacRacNAZIVPARTNERJA: TStringField
      FieldName = 'NAZIVPARTNERJA'
      Size = 80
    end
    object tblPlacRacZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 392
    Top = 280
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 400
    Top = 288
  end
end
