object QRIztrzek: TQRIztrzek
  Left = 107
  Top = 26
  Width = 826
  Height = 915
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 425
  VertScrollBar.Range = 2000
  Caption = 'Iztr'#382'ek recepcije'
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
    Top = -425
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
      Height = 107
      Frame.Width = 0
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
        Left = 650
        Top = 4
        Width = 68
        Height = 17
        Size.Values = (
          44.979166666666670000
          1719.791666666667000000
          10.583333333333330000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 262
        Top = 20
        Width = 128
        Height = 17
        Size.Values = (
          44.979166666666670000
          693.208333333333300000
          52.916666666666670000
          338.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IZTR'#381'EK RECEPCIJE'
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
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          190.500000000000000000
          89.958333333333330000)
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
        Top = 73
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          193.145833333333300000
          187.854166666666700000)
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
        Width = 24
        Height = 17
        Size.Values = (
          44.979166666666670000
          592.666666666666700000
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
      object DatumUraOd: TQRLabel
        Left = 248
        Top = 46
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          656.166666666666700000
          121.708333333333300000
          164.041666666666700000)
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
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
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
      object DatumUraDo: TQRLabel
        Left = 360
        Top = 46
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          121.708333333333300000
          161.395833333333300000)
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
      object QRShape6: TQRShape
        Left = 0
        Top = 93
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          246.062500000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 978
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
    object SkupajPlacila: TQRBand
      Left = 38
      Top = 239
      Width = 718
      Height = 80
      AlignToBottom = False
      BeforePrint = SkupajPlacilaBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        211.666666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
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
      object QRLabel6: TQRLabel
        Left = 15
        Top = 8
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          39.687500000000000000
          21.166666666666670000
          100.541666666666700000)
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
      object QRExpr1: TQRExpr
        Left = 275
        Top = 8
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666700000
          727.604166666667000000
          21.166666666666700000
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
        Expression = 'SUM(IF(SqlIztrzek.TIP = 1, 0, SqlIztrzek.ZNESEK))'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 12
        Top = 38
        Width = 197
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          100.541666666666700000
          521.229166666666700000)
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
        Top = 38
        Width = 28
        Height = 16
        Size.Values = (
          42.333333333333330000
          476.250000000000000000
          100.541666666666700000
          74.083333333333330000)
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
      object QRLabel39: TQRLabel
        Left = 227
        Top = 38
        Width = 65
        Height = 16
        Size.Values = (
          42.333333333333330000
          600.604166666666700000
          100.541666666666700000
          171.979166666666700000)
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
        Top = 38
        Width = 30
        Height = 16
        Size.Values = (
          42.333333333333330000
          748.770833333333300000
          100.541666666666700000
          79.375000000000000000)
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
      object QRLabel42: TQRLabel
        Left = 12
        Top = 54
        Width = 181
        Height = 16
        Size.Values = (
          42.333333333333330000
          31.750000000000000000
          142.875000000000000000
          478.895833333333300000)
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
        Top = 54
        Width = 28
        Height = 16
        Size.Values = (
          42.333333333333330000
          476.250000000000000000
          142.875000000000000000
          74.083333333333330000)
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
        Top = 54
        Width = 65
        Height = 16
        Size.Values = (
          42.333333333333330000
          600.604166666666700000
          142.875000000000000000
          171.979166666666700000)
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
        Top = 54
        Width = 30
        Height = 16
        Size.Values = (
          42.333333333333330000
          748.770833333333300000
          142.875000000000000000
          79.375000000000000000)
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
    object GlavaPacila: TQRBand
      Left = 38
      Top = 145
      Width = 718
      Height = 26
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel2: TQRLabel
        Left = 24
        Top = 3
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          7.937500000000000000
          127.000000000000000000)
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
        Top = 3
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          7.937500000000000000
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
      object QRShape1: TQRShape
        Left = 0
        Top = 21
        Width = 441
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          55.562500000000000000
          1166.812500000000000000)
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
      DataSet = dmObracun.SqlIztrzek
      FooterBand = SkupajPlacila
      HeaderBand = GlavaPacila
      PrintBefore = False
      PrintIfEmpty = False
      object NazivPlacila: TQRDBText
        Left = 24
        Top = 3
        Width = 64
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          7.937500000000000000
          169.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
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
          44.979166666666670000
          727.604166666666700000
          10.583333333333330000
          317.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText19: TQRDBText
        Left = 402
        Top = 4
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          1063.625000000000000000
          10.583333333333330000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'OZNAKA'
        OnPrint = QRDBText19Print
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupajSpiska: TQRBand
      Left = 38
      Top = 754
      Width = 718
      Height = 62
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        164.041666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape5: TQRShape
        Left = 508
        Top = 4
        Width = 209
        Height = 5
        Size.Values = (
          13.229166666666700000
          1344.083333333330000000
          10.583333333333300000
          552.979166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 24
        Top = 12
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          31.750000000000000000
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
      object QRShape4: TQRShape
        Left = 0
        Top = 38
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          100.541666666667000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr2: TQRExpr
        Left = 616
        Top = 11
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666700000
          1629.833333333330000000
          29.104166666666700000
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
        Master = SubDetail_SeznemPlacil
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_placila.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetail_dev_plac: TQRSubDetail
      Left = 38
      Top = 415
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
    object Glava_dev_plac: TQRBand
      Left = 38
      Top = 319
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
        Width = 139
        Height = 16
        Size.Values = (
          42.333333333333330000
          693.208333333333300000
          50.270833333333330000
          367.770833333333300000)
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
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          113.770833333333300000
          127.000000000000000000)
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
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          113.770833333333300000
          84.666666666666670000)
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
        Width = 74
        Height = 17
        Size.Values = (
          44.979166666666670000
          613.833333333333300000
          113.770833333333300000
          195.791666666666700000)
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
        Width = 76
        Height = 17
        Size.Values = (
          44.979166666666670000
          1047.750000000000000000
          113.770833333333300000
          201.083333333333300000)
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
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          113.770833333333300000
          100.541666666666700000)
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
      Top = 391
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
        Width = 72
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          7.937500000000000000
          190.500000000000000000)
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
    object Skup_dev_plac_tip: TQRBand
      Left = 38
      Top = 439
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
        Height = 16
        Size.Values = (
          42.333333333333330000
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
        Height = 16
        Size.Values = (
          42.333333333333330000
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
    object SubDetail_NeplacRac: TQRSubDetail
      Left = 38
      Top = 548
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
      DataSet = sqlNeplacRac
      FooterBand = SkupajNeplaRac
      HeaderBand = NaslovNeplacRac
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText12: TQRDBText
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
        DataSet = sqlNeplacRac
        DataField = 'RACUN_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 113
        Top = 1
        Width = 130
        Height = 17
        Size.Values = (
          44.979166666666700000
          298.979166666667000000
          2.645833333333330000
          343.958333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'ImeGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 249
        Top = 1
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          658.812500000000000000
          2.645833333333333000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'SobaGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 636
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1682.750000000000000000
          5.291666666666670000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'DOLG'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 380
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666700000
          1005.416666666670000000
          5.291666666666670000
          211.666666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
        DataField = 'STARI'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 514
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1359.958333333333000000
          5.291666666666667000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlNeplacRac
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
    object NaslovNeplacRac: TQRBand
      Left = 38
      Top = 476
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel12: TQRLabel
        Left = 262
        Top = 19
        Width = 152
        Height = 16
        Size.Values = (
          42.333333333333330000
          693.208333333333300000
          50.270833333333330000
          402.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SPISEK NEPLA'#268'ANIH RA'#268'UNOV'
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
      object QRLabel28: TQRLabel
        Left = 24
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          113.770833333333300000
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
      object QRLabel29: TQRLabel
        Left = 113
        Top = 45
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          298.979166666666700000
          119.062500000000000000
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
      object QRLabel30: TQRLabel
        Left = 249
        Top = 45
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          658.812500000000000000
          119.062500000000000000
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
      object QRLabel31: TQRLabel
        Left = 666
        Top = 43
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1762.125000000000000000
          113.770833333333300000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Dolg ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape9: TQRShape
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
      object QRLabel34: TQRLabel
        Left = 420
        Top = 45
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1111.250000000000000000
          119.062500000000000000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stari dolg'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel35: TQRLabel
        Left = 560
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1481.666666666667000000
          113.770833333333300000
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
    end
    object SkupajNeplaRac: TQRBand
      Left = 38
      Top = 568
      Width = 718
      Height = 70
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        185.208333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel32: TQRLabel
        Left = 24
        Top = 12
        Width = 160
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          31.750000000000000000
          423.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupni znesek nepla'#269'anih ra'#269'unov'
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
      object QRShape10: TQRShape
        Left = 508
        Top = 4
        Width = 209
        Height = 5
        Size.Values = (
          13.229166666666700000
          1344.083333333330000000
          10.583333333333300000
          552.979166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr3: TQRExpr
        Left = 394
        Top = 11
        Width = 100
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          29.104166666666670000
          264.583333333333300000)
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
        Font.Style = []
        Color = clWhite
        Master = SubDetail_NeplacRac
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlNeplacRac.STARI)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape11: TQRShape
        Left = 0
        Top = 38
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          100.541666666667000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr4: TQRExpr
        Left = 496
        Top = 11
        Width = 100
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          29.104166666666670000
          264.583333333333300000)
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
        Font.Style = []
        Color = clWhite
        Master = SubDetail_NeplacRac
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlNeplacRac.DOLG)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 198
        Top = 12
        Width = 97
        Height = 16
        Size.Values = (
          42.333333333333330000
          523.875000000000000000
          31.750000000000000000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel33Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NaslovSpiska: TQRBand
      Left = 38
      Top = 638
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRShape3: TQRShape
        Left = 0
        Top = 61
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          161.395833333333000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 262
        Top = 19
        Width = 73
        Height = 16
        Size.Values = (
          42.333333333333330000
          693.208333333333300000
          50.270833333333330000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SPISEK PLA'#268'IL'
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
      object QRLabel8: TQRLabel
        Left = 0
        Top = 43
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          113.770833333333300000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilka'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 684
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1809.750000000000000000
          113.770833333333300000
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
      object QRLabel11: TQRLabel
        Left = 92
        Top = 43
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          113.770833333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Partner'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 552
        Top = 43
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          1460.500000000000000000
          113.770833333333300000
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
      object QRLabel19: TQRLabel
        Left = 287
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          759.354166666666700000
          113.770833333333300000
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
      object QRLabel26: TQRLabel
        Left = 388
        Top = 43
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          1026.583333333333000000
          113.770833333333300000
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
      object QRLabel27: TQRLabel
        Left = 519
        Top = 43
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          1373.187500000000000000
          113.770833333333300000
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
      object QRLabel37: TQRLabel
        Left = 246
        Top = 43
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          650.875000000000000000
          113.770833333333300000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Dokum.'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_Seznem: TQRSubDetail
      Left = 38
      Top = 710
      Width = 718
      Height = 24
      AlignToBottom = False
      BeforePrint = SubDetail_SeznemBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = dmObracun.tblTip_placil
      HeaderBand = NaslovSpiska
      PrintBefore = False
      PrintIfEmpty = False
      object NazivPlac_seznam: TQRDBText
        Left = 0
        Top = 2
        Width = 62
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          5.291666666666667000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.tblTip_placil
        DataField = 'TIP_PLACILO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = NazivPlac_seznamPrint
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
    object SubDetail_SeznemPlacil: TQRSubDetail
      Left = 38
      Top = 734
      Width = 718
      Height = 20
      AlignToBottom = False
      BeforePrint = SubDetail_SeznemPlacilBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = SubDetail_Seznem
      DataSet = sqlRacuni_placila
      FooterBand = SkupajSpiska
      PrintBefore = False
      PrintIfEmpty = False
      object StevilkaPlac: TQRDBText
        Left = 0
        Top = 1
        Width = 90
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          2.645833333333333000
          238.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'STEVILKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Partner: TQRDBText
        Left = 92
        Top = 1
        Width = 153
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          2.645833333333333000
          404.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object B_Znesek: TQRDBText
        Left = 636
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1682.750000000000000000
          2.645833333333333000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 552
        Top = 1
        Width = 63
        Height = 17
        Size.Values = (
          44.979166666666670000
          1460.500000000000000000
          2.645833333333333000
          166.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DATUM_PLAC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 287
        Top = 1
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          759.354166666666700000
          2.645833333333333000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'RACUN_ID'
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
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          891.645833333333300000
          2.645833333333333000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'Opis_zapored'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 388
        Top = 1
        Width = 130
        Height = 17
        Size.Values = (
          44.979166666666670000
          1026.583333333333000000
          2.645833333333333000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'ImeGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 519
        Top = 1
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          1373.187500000000000000
          2.645833333333333000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'SobaGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object DokumID: TQRDBText
        Left = 246
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          650.875000000000000000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_placila
        DataField = 'DOKUMENT_ID'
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
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 171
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
      Expression = 'SqlIztrzek.ZAVEZANEC'
      FooterBand = SkupajZavezanec
      Master = SubDetail_Placila
      ReprintOnNewPage = False
      object QRDBText18: TQRDBText
        Left = 15
        Top = 2
        Width = 66
        Height = 16
        Size.Values = (
          42.333333333333330000
          39.687500000000000000
          5.291666666666667000
          174.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.SqlIztrzek
        DataField = 'ZAVEZANEC'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRDBText18Print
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
    object SkupajZavezanec: TQRBand
      Left = 38
      Top = 215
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
      object QRExpr5: TQRExpr
        Left = 275
        Top = 4
        Width = 120
        Height = 17
        Size.Values = (
          44.979166666666670000
          727.604166666666700000
          10.583333333333330000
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
        Expression = 'SUM(SqlIztrzek.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel36: TQRLabel
        Left = 24
        Top = 4
        Width = 13
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          10.583333333333330000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '***'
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
    object SubDetail_Napitnina: TQRSubDetail
      Left = 38
      Top = 888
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
      DataSet = sqlRacuni_naptnina
      FooterBand = Skupaj_Napitnina
      HeaderBand = Nalov_Napinina
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText20: TQRDBText
        Left = 0
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'DOKUMENT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 152
        Top = 1
        Width = 113
        Height = 17
        Size.Values = (
          44.979166666666670000
          402.166666666666700000
          2.645833333333333000
          298.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'IME_GOSTA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 270
        Top = 1
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          714.375000000000000000
          2.645833333333333000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'SOBA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText23: TQRDBText
        Left = 547
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1447.270833333333000000
          2.645833333333333000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'NAPITNINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText24: TQRDBText
        Left = 304
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          804.333333333333300000
          2.645833333333333000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'OSEBA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText25: TQRDBText
        Left = 480
        Top = 1
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1270.000000000000000000
          2.645833333333333000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText26: TQRDBText
        Left = 45
        Top = 1
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          119.062500000000000000
          2.645833333333333000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'RACUN'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText27: TQRDBText
        Left = 601
        Top = 1
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          1590.145833333333000000
          2.645833333333333000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'TIP'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText28: TQRDBText
        Left = 385
        Top = 1
        Width = 79
        Height = 17
        Size.Values = (
          44.979166666666670000
          1018.645833333333000000
          2.645833333333333000
          209.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'DATUM_RACUNA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText29: TQRDBText
        Left = 635
        Top = 1
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1680.104166666667000000
          2.645833333333333000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
        DataField = 'DATUM_NAPITNINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText30: TQRDBText
        Left = 106
        Top = 1
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          2.645833333333333000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacuni_naptnina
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
    object Nalov_Napinina: TQRBand
      Left = 38
      Top = 816
      Width = 718
      Height = 72
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel40: TQRLabel
        Left = 262
        Top = 19
        Width = 83
        Height = 16
        Size.Values = (
          42.333333333333330000
          693.208333333333300000
          50.270833333333330000
          219.604166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SPISEK NAPITNIN'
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
      object QRLabel41: TQRLabel
        Left = 1
        Top = 43
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          2.645833333333333000
          113.770833333333300000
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
      object QRLabel43: TQRLabel
        Left = 152
        Top = 43
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          402.166666666666700000
          113.770833333333300000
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
      object QRLabel45: TQRLabel
        Left = 270
        Top = 43
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          714.375000000000000000
          113.770833333333300000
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
      object QRLabel46: TQRLabel
        Left = 562
        Top = 43
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1486.958333333333000000
          113.770833333333300000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Napitnina'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape12: TQRShape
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
      object QRLabel47: TQRLabel
        Left = 304
        Top = 43
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          804.333333333333300000
          113.770833333333300000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Oseba'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel48: TQRLabel
        Left = 503
        Top = 43
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1330.854166666667000000
          113.770833333333300000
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
      object QRLabel50: TQRLabel
        Left = 385
        Top = 43
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          1018.645833333333000000
          113.770833333333300000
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
    end
    object Skupaj_Napitnina: TQRBand
      Left = 38
      Top = 908
      Width = 718
      Height = 70
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        185.208333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel49: TQRLabel
        Left = 24
        Top = 12
        Width = 32
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          31.750000000000000000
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
      object QRShape13: TQRShape
        Left = 508
        Top = 4
        Width = 209
        Height = 5
        Size.Values = (
          13.229166666666700000
          1344.083333333330000000
          10.583333333333300000
          552.979166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr6: TQRExpr
        Left = 480
        Top = 15
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1270.000000000000000000
          39.687500000000000000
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
        Master = SubDetail_Napitnina
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlRacuni_naptnina.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape14: TQRShape
        Left = 0
        Top = 38
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333300000
          0.000000000000000000
          100.541666666667000000
          1899.708333333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr7: TQRExpr
        Left = 547
        Top = 15
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1447.270833333333000000
          39.687500000000000000
          132.291666666666700000)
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
        Master = SubDetail_Napitnina
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(sqlRacuni_naptnina.NAPITNINA)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
  end
  object sqlRacuni_placila: TFDQuery
    OnCalcFields = sqlRacuni_placilaCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP,'
      
        '       RACUNI_PLACILA.STEVILKA, PARTNER.NAZIV, RACUNI_PLACILA.DA' +
        'TUM_PLAC,'
      '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.NETO_ZNESEK'
      'FROM RACUNI_PLACILA, PARTNER'
      'WHERE RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      RACUNI_PLACILA.OBRAT_ID = :Obrat AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = :TipPlacilo AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      '')
    Left = 456
    Top = 8
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'TipPlacilo'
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
    object sqlRacuni_placilaRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacuni_placilaRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacuni_placilaSTEVILKA: TStringField
      FieldName = 'STEVILKA'
      Size = 30
    end
    object sqlRacuni_placilaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlRacuni_placilaDATUM_PLAC: TDateTimeField
      FieldName = 'DATUM_PLAC'
    end
    object sqlRacuni_placilaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_placilaNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_placilaSobaGosta2: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object sqlRacuni_placilaImeGosta2: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object sqlRacuni_placilaOpis_zapored2: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Calculated = True
    end
    object sqlRacuni_placilaDOKUMENT_ID: TStringField
      FieldKind = fkCalculated
      FieldName = 'DOKUMENT_ID'
      Calculated = True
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
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      'GROUP BY RACUNI_PLACILA.TIP_PLACILO_ID,'
      '         PLACILO.TIP_PLACILO,'
      '         RACUNI_PLACILA.VALUTA_ID,'
      '         VALUTA.OZNAKA'
      'ORDER BY RACUNI_PLACILA.TIP_PLACILO_ID,OZN_VAL')
    Left = 558
    Top = 6
    ParamData = <
      item
        Name = 'VValuta'
      end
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
  object sqlNeplacRac: TFDQuery
    OnCalcFields = sqlNeplacRacCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from'
      '(select RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      #9'   sum(RACUNI.STARI_DOLG) as Stari,'
      #9'   sum(RACUNI.ZNESEK_RACUNA) as Znesek,'
      '       sum(RACUNI.DOLG_RACUNA) as Dolg'
      'from RACUNI'
      'where RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :OdDat'
      '  and RACUNI.DATUM_RACUNA <= :DoDat'
      '  and RACUNI.STATUS in (1,2)'
      'group by RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID) R'
      'where Znesek-Stari <> Znesek-Dolg')
    Left = 664
    Top = 6
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
      end>
    object sqlNeplacRacRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlNeplacRacPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlNeplacRacGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlNeplacRacSTARI: TFloatField
      FieldName = 'STARI'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacDOLG: TFloatField
      FieldName = 'DOLG'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNeplacRacSobaGosta: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'SobaGosta'
      Calculated = True
    end
    object sqlNeplacRacImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 184
    Top = 592
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 296
    Top = 600
  end
  object sqlRacuni_naptnina: TFDQuery
    OnCalcFields = sqlRacuni_placilaCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select substr(RACUNI.DOKUMENT_ID,1,7) as DOKUMENT,'
      
        '       RACUNI.RACUN_ID  || '#39'/'#39' || substr(decode(RACUNI.RACUN_ZAP' +
        ',0,'#39'Kon'#269'ni'#39',to_char(RACUNI.RACUN_ZAP) || '#39'Vmesni'#39'),1,10) as RACU' +
        'N,'
      
        '       substr(decode(RACUNI.GOST_ID,0,RACUNI.NAZIV_GOST,decode(n' +
        'vl(RACUNI.NAZIV_GOST,'#39#39'),'#39#39',GOST.NAZIV,RACUNI.NAZIV_GOST||'#39' / '#39'|' +
        '|GOST.NAZIV)),1,35) as IME_GOSTA,'
      '       RACUNI.PROSTOR_ID as SOBA,'
      '       substr(PARTNER.NAZIV,1,30) as SKUPINA,'
      '       RACUNI.DATUM_RACUNA,'
      '       Round(RACUNI.ZNESEK_RACUNA,2) as ZNESEK,'
      '       Round(RACUNI.N_ZNESEK,2) as NAPITNINA,'
      
        '       decode(RACUNI.N_PLACILO,'#39'G'#39','#39'Gotovina'#39','#39'K'#39','#39'Karica'#39','#39'C'#39','#39 +
        #268'ek'#39','#39'T'#39','#39'Transakcijski ra'#269'un'#39','#39'O'#39','#39'Ostalo'#39','#39#39') as TIP,'
      '       racuni.N_DATUMURA DATUM_NAPITNINA,'
      
        '       decode(RACUNI.HOTEL_PROST,0,'#39'Hotelski'#39',1,'#39'Prosti'#39',2,'#39'Zuna' +
        'nji'#39','#39#39') as VRSTA,'
      
        '       decode(RACUNI.STATUS,0,'#39'Odprt'#39',1,'#39'Izpisan'#39',2,'#39'Zakju'#269'en'#39',3' +
        ','#39'Storno'#39',4,'#39'Mirovanje'#39','#39#39') as STATUS,'
      '       OSEBJE.NAZIV OSEBA,'
      '       RACUNI.DATUM_OD, RACUNI.DATUM_DO'
      'from RACUNI, GOST, PARTNER, OSEBJE'
      'where RACUNI.GOST_ID = GOST.GOST_ID(+)'
      '  and RACUNI.PARTNER_ID = PARTNER.PARTNER_ID(+)'
      '  and RACUNI.OSEBA_ID = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI.N_ZNESEK <> 0'
      '  and RACUNI.STATUS <> 0'
      '  and RACUNI.OBRAT_ID = :Obrat'
      '  and RACUNI.DATUM_RACUNA >= :DatumOd'
      '  and RACUNI.DATUM_RACUNA <= :DatumDo'
      '')
    Left = 656
    Top = 376
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
    object sqlRacuni_naptninaDOKUMENT: TStringField
      FieldName = 'DOKUMENT'
      Origin = 'DOKUMENT'
      Size = 7
    end
    object sqlRacuni_naptninaRACUN: TStringField
      FieldName = 'RACUN'
      Origin = 'RACUN'
      Size = 51
    end
    object sqlRacuni_naptninaIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Origin = 'IME_GOSTA'
      Size = 35
    end
    object sqlRacuni_naptninaSOBA: TFloatField
      FieldName = 'SOBA'
      Origin = 'SOBA'
    end
    object sqlRacuni_naptninaSKUPINA: TStringField
      FieldName = 'SKUPINA'
      Origin = 'SKUPINA'
      Size = 30
    end
    object sqlRacuni_naptninaDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
      Origin = 'DATUM_RACUNA'
    end
    object sqlRacuni_naptninaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      Origin = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_naptninaNAPITNINA: TFloatField
      FieldName = 'NAPITNINA'
      Origin = 'NAPITNINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_naptninaTIP: TStringField
      FieldName = 'TIP'
      Origin = 'TIP'
      Size = 19
    end
    object sqlRacuni_naptninaDATUM_NAPITNINA: TDateTimeField
      FieldName = 'DATUM_NAPITNINA'
      Origin = 'DATUM_NAPITNINA'
    end
    object sqlRacuni_naptninaVRSTA: TStringField
      FieldName = 'VRSTA'
      Origin = 'VRSTA'
      Size = 8
    end
    object sqlRacuni_naptninaSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Size = 9
    end
    object sqlRacuni_naptninaOSEBA: TStringField
      FieldName = 'OSEBA'
      Origin = 'OSEBA'
      Size = 50
    end
    object sqlRacuni_naptninaDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
    end
    object sqlRacuni_naptninaDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
    end
  end
  object sqlRacuni_placila_osn: TFDQuery
    OnCalcFields = sqlRacuni_placilaCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP,'
      
        '       RACUNI_PLACILA.STEVILKA, PARTNER.NAZIV, RACUNI_PLACILA.DA' +
        'TUM_PLAC,'
      '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.NETO_ZNESEK'
      'FROM RACUNI_PLACILA, PARTNER'
      'WHERE RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) AND'
      '      RACUNI_PLACILA.OBRAT_ID :VezaniObrazi_replace AND'
      '      RACUNI_PLACILA.TIP_PLACILO_ID = :TipPlacilo AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      '')
    Left = 480
    Top = 64
    ParamData = <
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'TipPlacilo'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlDevizna_placila_osn: TFDQuery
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
      '      RACUNI_PLACILA.OBRAT_ID :VezaniObrazi_replace AND'
      '      RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND'
      '      RACUNI_PLACILA.DATUM_PLAC <= :DatumDo AND'
      '      RACUNI_PLACILA.STATUS <> 0 AND'
      '      RACUNI_PLACILA.STATUS <> 3'
      'GROUP BY RACUNI_PLACILA.TIP_PLACILO_ID,'
      '         PLACILO.TIP_PLACILO,'
      '         RACUNI_PLACILA.VALUTA_ID,'
      '         VALUTA.OZNAKA'
      'ORDER BY RACUNI_PLACILA.TIP_PLACILO_ID,OZN_VAL')
    Left = 558
    Top = 54
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlNeplacRac_osn: TFDQuery
    OnCalcFields = sqlNeplacRacCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from'
      '(select RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID,'
      #9'   sum(RACUNI.STARI_DOLG) as Stari,'
      #9'   sum(RACUNI.ZNESEK_RACUNA) as Znesek,'
      '       sum(RACUNI.DOLG_RACUNA) as Dolg'
      'from RACUNI'
      'where RACUNI.OBRAT_ID :VezaniObrazi_replace'
      '  and RACUNI.DATUM_RACUNA >= :OdDat'
      '  and RACUNI.DATUM_RACUNA <= :DoDat'
      '  and RACUNI.STATUS in (1,2)'
      'group by RACUNI.RACUN_ID,RACUNI.PRIJAVA_ID,RACUNI.GOST_ID) R'
      'where Znesek-Stari <> Znesek-Dolg')
    Left = 656
    Top = 62
    ParamData = <
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'OdDat'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'DoDat'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
end
