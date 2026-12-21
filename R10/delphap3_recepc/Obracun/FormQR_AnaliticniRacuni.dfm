object frmQR_AnaliticniRacuni: TfrmQR_AnaliticniRacuni
  Left = 65
  Top = -2
  Width = 818
  Height = 752
  HorzScrollBar.Range = 1200
  VertScrollBar.Range = 2000
  Caption = 'frmQR_AnaliticniRacuni'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  TextHeight = 16
  object QRLabel18: TQRLabel
    Left = 226
    Top = 27
    Width = 57
    Height = 16
    Size.Values = (
      42.333333333333340000
      597.958333333333400000
      71.437500000000000000
      150.812500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'Skupaj pla'#269'ila'
    Color = clWhite
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QRLabel19: TQRLabel
    Left = 314
    Top = 27
    Width = 57
    Height = 16
    Size.Values = (
      42.333333333333340000
      830.791666666666700000
      71.437500000000000000
      150.812500000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    Caption = 'Skupaj placila'
    Color = clWhite
    OnPrint = SkupajPlacilaPrint
    Transparent = False
    ExportAs = exptText
    WrapStyle = BreakOnSpaces
    VerticalAlignment = tlTop
    FontSize = 8
  end
  object QuickReport: TQuickRep
    Left = 0
    Top = 0
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickReportBeforePrint
    DataSet = dmObracun.sqlAnalitRacuni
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
    object PageFooter: TQRBand
      Left = 38
      Top = 694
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
    object DetailRac: TQRBand
      Left = 38
      Top = 170
      Width = 718
      Height = 42
      AlignToBottom = False
      BeforePrint = DetailRacBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        111.125000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object Racun: TQRDBText
        Left = 24
        Top = 4
        Width = 51
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          10.583333333333330000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'RACUN_ID'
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
      object Zapored: TQRDBText
        Left = 72
        Top = 4
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          10.583333333333330000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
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
        Left = 208
        Top = 4
        Width = 44
        Height = 16
        Size.Values = (
          42.333333333333330000
          550.333333333333300000
          10.583333333333330000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'ImeGosta'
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
      object Znesek: TQRDBText
        Left = 544
        Top = 4
        Width = 100
        Height = 16
        Size.Values = (
          42.333333333333330000
          1439.333333333333000000
          10.583333333333330000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'ZNESEK_RACUNA'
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
      object Soba: TQRDBText
        Left = 456
        Top = 4
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          10.583333333333330000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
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
      object Status: TQRDBText
        Left = 136
        Top = 4
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          359.833333333333300000
          10.583333333333330000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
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
      object QRLabel2: TQRLabel
        Left = 312
        Top = 22
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          58.208333333333330000
          161.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj popusti'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Popusti: TQRLabel
        Left = 544
        Top = 22
        Width = 100
        Height = 15
        Size.Values = (
          39.687500000000000000
          1439.333333333333000000
          58.208333333333330000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Popusti'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        OnPrint = PopustiPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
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
        Width = 176
        Height = 17
        Size.Values = (
          44.979166666666670000
          677.333333333333300000
          79.375000000000000000
          465.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'ANALITI'#268'NI PREGLED RA'#268'UNOV'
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
        Top = 56
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          148.166666666666700000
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
        Top = 56
        Width = 60
        Height = 16
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          148.166666666666700000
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
      object QRShape4: TQRShape
        Left = 0
        Top = 101
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          267.229166666666700000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 0
        Top = 80
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          211.666666666666700000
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
      object QRLabel8: TQRLabel
        Left = 83
        Top = 80
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          219.604166666666700000
          211.666666666666700000
          79.375000000000000000)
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
      object QRLabel14: TQRLabel
        Left = 303
        Top = 80
        Width = 35
        Height = 17
        Size.Values = (
          44.979166666666670000
          801.687500000000000000
          211.666666666666700000
          92.604166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Rezerv.'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 130
        Top = 80
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          343.958333333333300000
          211.666666666666700000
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
        Left = 271
        Top = 80
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          717.020833333333300000
          211.666666666666700000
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
      object QRLabel7: TQRLabel
        Left = 502
        Top = 80
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          1328.208333333333000000
          211.666666666666700000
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
      object QRLabel3: TQRLabel
        Left = 354
        Top = 80
        Width = 34
        Height = 17
        Size.Values = (
          44.979166666666670000
          936.625000000000000000
          211.666666666666700000
          89.958333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupina'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 558
        Top = 80
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1476.375000000000000000
          211.666666666666700000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odhod'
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
      object QRLabel38: TQRLabel
        Left = 614
        Top = 80
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          1624.541666666667000000
          211.666666666666700000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum ra'#269'.'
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
      object QRLabel39: TQRLabel
        Left = 671
        Top = 80
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          1775.354166666667000000
          211.666666666666700000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Receptor'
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
    end
    object NogaStoritev: TQRBand
      Left = 38
      Top = 250
      Width = 718
      Height = 24
      AfterPrint = NogaStoritevAfterPrint
      AlignToBottom = False
      BeforePrint = NogaStoritevBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object Skupaj: TQRLabel
        Left = 312
        Top = 3
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          7.937500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj storitve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupStor: TQRExpr
        Left = 544
        Top = 3
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          1439.333333333333000000
          7.937500000000000000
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
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_stor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlStorRacun.VREDNOST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 378
        Top = 3
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          1000.125000000000000000
          7.937500000000000000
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
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_stor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlStorRacun.VREDNOST_VLT)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaPlacil: TQRBand
      Left = 38
      Top = 312
      Width = 718
      Height = 26
      AfterPrint = NogaPlacilAfterPrint
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel1: TQRLabel
        Left = 312
        Top = 3
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          7.937500000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupPlac: TQRExpr
        Left = 544
        Top = 3
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          1439.333333333333000000
          7.937500000000000000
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
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_plac
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlPlacRac.ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GlavaStor: TQRBand
      Left = 38
      Top = 212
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
      BandType = rbGroupHeader
      object QRLabel4: TQRLabel
        Left = 16
        Top = 3
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          7.937500000000000000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'STORITVE'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaPlac: TQRBand
      Left = 38
      Top = 274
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
      BandType = rbGroupHeader
      object QRLabel6: TQRLabel
        Left = 16
        Top = 3
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          7.937500000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PLA'#268'ILA'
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
      Top = 594
      Width = 718
      Height = 100
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        264.583333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel12: TQRLabel
        Left = 36
        Top = 11
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          29.104166666666670000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj storitve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajStoritve: TQRLabel
        Left = 128
        Top = 11
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          29.104166666666670000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj storitve'
        Color = clWhite
        OnPrint = SkupajStoritvePrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 36
        Top = 59
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          156.104166666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj pla'#269'ila'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel17: TQRLabel
        Left = 36
        Top = 27
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          71.437500000000000000
          161.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj popusti'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajPlacila: TQRLabel
        Left = 128
        Top = 59
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          156.104166666666700000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj placila'
        Color = clWhite
        OnPrint = SkupajPlacilaPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajPopusti: TQRLabel
        Left = 128
        Top = 27
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          71.437500000000000000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj popusti'
        Color = clWhite
        OnPrint = SkupajPopustiPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Razlika: TQRLabel
        Left = 128
        Top = 75
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          198.437500000000000000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Razlika'
        Color = clWhite
        OnPrint = RazlikaPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 36
        Top = 75
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          198.437500000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Razlika'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 36
        Top = 43
        Width = 79
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          113.770833333333300000
          209.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj zn.ra'#269'unov'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajZnes: TQRLabel
        Left = 128
        Top = 43
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          113.770833333333300000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        OnPrint = SkupajZnesPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaPrijav: TQRBand
      Left = 38
      Top = 402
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
      object QRLabel21: TQRLabel
        Left = 16
        Top = 3
        Width = 82
        Height = 17
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          7.937500000000000000
          216.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SEZNAM GOSTOV'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 36
        Top = 18
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          47.625000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Prijava'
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
      object QRLabel24: TQRLabel
        Left = 92
        Top = 18
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          47.625000000000000000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ime gosta'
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
      object QRLabel25: TQRLabel
        Left = 368
        Top = 18
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          973.666666666666700000
          47.625000000000000000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Soba'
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
      object QRLabel26: TQRLabel
        Left = 436
        Top = 18
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          1153.583333333333000000
          47.625000000000000000
          71.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Prihod'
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
      object QRLabel27: TQRLabel
        Left = 496
        Top = 18
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          47.625000000000000000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odhod'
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
      object QRLabel31: TQRLabel
        Left = 588
        Top = 18
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          1555.750000000000000000
          47.625000000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Rojen'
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
    end
    object GroupRacun: TQRGroup
      Left = 38
      Top = 145
      Width = 718
      Height = 25
      AlignToBottom = False
      BeforePrint = GroupRacunBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sqlAnalitRacuni.RACUN_ID'
      FooterBand = NogaRacuna
      Master = QuickReport
      ReprintOnNewPage = False
      object QRDBText2: TQRDBText
        Left = 0
        Top = 4
        Width = 51
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'RACUN_ID'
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
      object QRDBText3: TQRDBText
        Left = 130
        Top = 4
        Width = 140
        Height = 16
        Size.Values = (
          42.333333333333330000
          343.958333333333300000
          10.583333333333330000
          370.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'ImeGosta'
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
      object QRDBText4: TQRDBText
        Left = 271
        Top = 4
        Width = 30
        Height = 17
        Size.Values = (
          44.979166666666670000
          717.020833333333300000
          10.583333333333330000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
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
      object QRDBText5: TQRDBText
        Left = 354
        Top = 4
        Width = 146
        Height = 16
        Size.Values = (
          42.333333333333330000
          936.625000000000000000
          10.583333333333330000
          386.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'NAZIV'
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
      object QRDBText6: TQRDBText
        Left = 303
        Top = 4
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          801.687500000000000000
          10.583333333333330000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'REZERVACIJA_ID'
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
      object QRDBText7: TQRDBText
        Left = 502
        Top = 4
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          1328.208333333333000000
          10.583333333333330000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'DAT_PRI'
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
      object QRDBText8: TQRDBText
        Left = 558
        Top = 4
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          1476.375000000000000000
          10.583333333333330000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'DAT_ODH'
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
      object QRDBText13: TQRDBText
        Left = 83
        Top = 4
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          219.604166666666700000
          10.583333333333330000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'PRIJAVA_ID'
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
      object QRDBText18: TQRDBText
        Left = 50
        Top = 4
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          132.291666666666700000
          10.583333333333330000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'Opis_status'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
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
      object QRDBText24: TQRDBText
        Left = 614
        Top = 4
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          1624.541666666667000000
          10.583333333333330000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'DATUM_RACUNA'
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
      object QRDBText25: TQRDBText
        Left = 671
        Top = 4
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          1775.354166666667000000
          10.583333333333330000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmObracun.sqlAnalitRacuni
        DataField = 'RECEPTOR'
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
    object NogaRacuna: TQRBand
      Left = 38
      Top = 481
      Width = 718
      Height = 113
      AfterPrint = NogaRacunaAfterPrint
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        298.979166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape1: TQRShape
        Left = 0
        Top = 104
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          275.166666666666700000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel28: TQRLabel
        Left = 36
        Top = 3
        Width = 63
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          7.937500000000000000
          166.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Storitve ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object StoritveRac: TQRLabel
        Left = 128
        Top = 3
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          7.937500000000000000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj storitve'
        Color = clWhite
        OnPrint = StoritveRacPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel30: TQRLabel
        Left = 36
        Top = 19
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          50.270833333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Popusti ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object PopustiRac: TQRLabel
        Left = 128
        Top = 19
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          50.270833333333330000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj popusti'
        Color = clWhite
        OnPrint = PopustiRacPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel32: TQRLabel
        Left = 36
        Top = 35
        Width = 63
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          92.604166666666670000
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
      object ZnesekRac: TQRLabel
        Left = 128
        Top = 35
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          92.604166666666670000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj znesek'
        Color = clWhite
        OnPrint = ZnesekRacPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel34: TQRLabel
        Left = 36
        Top = 51
        Width = 59
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          134.937500000000000000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pla'#269'ila ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object PlacilaRac: TQRLabel
        Left = 128
        Top = 51
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          134.937500000000000000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj placila'
        Color = clWhite
        OnPrint = PlacilaRacPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel36: TQRLabel
        Left = 36
        Top = 67
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          177.270833333333300000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Znesek provizija'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object ProvizijaRac: TQRLabel
        Left = 128
        Top = 67
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          177.270833333333300000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Provizija'
        Color = clWhite
        OnPrint = ProvizijaRacPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel29: TQRLabel
        Left = 36
        Top = 83
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          219.604166666666700000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Neto pla'#269'ilo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object NetoPlacio: TQRLabel
        Left = 128
        Top = 83
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          338.666666666666700000
          219.604166666666700000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Neto'
        Color = clWhite
        OnPrint = NetoPlacioPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NogaPrijav: TQRBand
      Left = 38
      Top = 455
      Width = 718
      Height = 26
      AfterPrint = NogaPrijavAfterPrint
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel22: TQRLabel
        Left = 312
        Top = 3
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          7.937500000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilo gostov'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupGostov: TQRExpr
        Left = 544
        Top = 3
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          1439.333333333333000000
          7.937500000000000000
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
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_prij
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'COUNT'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetail_stor: TQRSubDetail
      Left = 38
      Top = 232
      Width = 718
      Height = 18
      AlignToBottom = False
      BeforePrint = SubDetail_storBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlStorRacun
      FooterBand = NogaStoritev
      HeaderBand = GlavaStor
      PrintBefore = False
      PrintIfEmpty = False
      object Storitev: TQRDBText
        Left = 36
        Top = 1
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          2.645833333333333000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlStorRacun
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
        Left = 292
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          772.583333333333300000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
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
        Left = 502
        Top = 1
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1328.208333333333000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
        DataField = 'Cena_sit'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Vrednost: TQRDBText
        Left = 574
        Top = 1
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1518.708333333333000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
        DataField = 'VREDNOST'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 334
        Top = 1
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          883.708333333333300000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
        DataField = 'Cena_vlt'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 408
        Top = 1
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1079.500000000000000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
        DataField = 'VREDNOST_VLT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 480
        Top = 1
        Width = 23
        Height = 17
        Size.Values = (
          44.979166666666670000
          1270.000000000000000000
          2.645833333333333000
          60.854166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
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
    object SubDetail_plac: TQRSubDetail
      Left = 38
      Top = 294
      Width = 718
      Height = 18
      AlignToBottom = False
      BeforePrint = SubDetail_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlPlacRac
      FooterBand = NogaPlacil
      HeaderBand = GlavaPlac
      PrintBefore = False
      PrintIfEmpty = False
      object Racun_plac: TQRDBText
        Left = 36
        Top = 1
        Width = 76
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          2.645833333333333000
          201.083333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacRac
        DataField = 'TIP_PLACILO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Partner: TQRDBText
        Left = 113
        Top = 1
        Width = 196
        Height = 17
        Size.Values = (
          44.979166666666670000
          298.979166666666700000
          2.645833333333333000
          518.583333333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacRac
        DataField = 'NAZIV'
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
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          1439.333333333333000000
          2.645833333333333000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacRac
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
        Left = 312
        Top = 1
        Width = 229
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000100000
          2.645833333333333000
          605.895833333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPlacRac
        DataField = 'NazivDelovNalog'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_tarife: TQRSubDetail
      Left = 38
      Top = 358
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
      DataSet = sqlRacuni_tarife
      FooterBand = NogaTarife
      HeaderBand = GlavaTarife
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText19: TQRDBText
        Left = 36
        Top = 1
        Width = 166
        Height = 18
        Size.Values = (
          47.625000000000000000
          95.250000000000000000
          2.645833333333333000
          439.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_tarife
        DataField = 'NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 212
        Top = 1
        Width = 44
        Height = 18
        Size.Values = (
          47.625000000000000000
          560.916666666666700000
          2.645833333333333000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_tarife
        DataField = 'DAVEK_PROC'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 259
        Top = 1
        Width = 9
        Height = 19
        Size.Values = (
          50.270833333333330000
          685.270833333333300000
          2.645833333333333000
          23.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '%'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 408
        Top = 1
        Width = 70
        Height = 18
        Size.Values = (
          47.625000000000000000
          1079.500000000000000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_tarife
        DataField = 'Neto'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 502
        Top = 1
        Width = 70
        Height = 18
        Size.Values = (
          47.625000000000000000
          1328.208333333333000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_tarife
        DataField = 'Davek'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText23: TQRDBText
        Left = 574
        Top = 1
        Width = 70
        Height = 18
        Size.Values = (
          47.625000000000000000
          1518.708333333333000000
          2.645833333333333000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacuni_tarife
        DataField = 'BRUTO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_prij: TQRSubDetail
      Left = 38
      Top = 437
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
      DataSet = sqlPrijaveRac
      FooterBand = NogaPrijav
      HeaderBand = GlavaPrijav
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText1: TQRDBText
        Left = 36
        Top = 1
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          95.250000000000000000
          2.645833333333333000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'PRIJAVA_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 92
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'ImeGosta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 436
        Top = 1
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          1153.583333333333000000
          2.645833333333333000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'Prihod'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 496
        Top = 1
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          2.645833333333333000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'Odhod'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 368
        Top = 1
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          973.666666666666700000
          2.645833333333333000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'Soba'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 588
        Top = 1
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          1555.750000000000000000
          2.645833333333333000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlPrijaveRac
        DataField = 'Rojen'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object GlavaTarife: TQRBand
      Left = 38
      Top = 338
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
      BandType = rbGroupHeader
      object QRLabel35: TQRLabel
        Left = 16
        Top = 3
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          7.937500000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DAVEK'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NogaTarife: TQRBand
      Left = 38
      Top = 376
      Width = 718
      Height = 26
      AfterPrint = NogaTarifeAfterPrint
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel37: TQRLabel
        Left = 312
        Top = 3
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          7.937500000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj davek'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 408
        Top = 3
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1079.500000000000000000
          7.937500000000000000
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
        Master = SubDetail_tarife
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_tarife.Neto)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 502
        Top = 3
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1328.208333333333000000
          7.937500000000000000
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
        Master = SubDetail_tarife
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_tarife.Davek)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 574
        Top = 3
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1518.708333333333000000
          7.937500000000000000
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
        Master = SubDetail_tarife
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(sqlRacuni_tarife.BRUTO)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
  end
  object sqlStorRacun: TFDQuery
    OnCalcFields = sqlStorRacunCalcFields
    MasterSource = dmObracun.dsAnalitRacuni
    MasterFields = 'STATUS;RACUN_ID'
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,VALUTA.OZNAKA,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ' +
        'Vrednost_VLT'
      ' from RACUN_STORITVE,VALUTA,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.VALUTA_ID=VALUTA.VALUTA_ID and'
      '       ((RACUN_STORITVE.STATUS = :STATUS) OR'
      
        '        (decode(RACUN_STORITVE.STATUS,1,2,RACUN_STORITVE.STATUS)' +
        ' = :STATUS)) and'
      '       RACUN_STORITVE.RACUN_ID= :RACUN_ID  and'
      '       RACUN_STORITVE.VRSTA_STORITVE=3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,VALUTA.OZNAKA,'
      
        '          STORITEV.NAZIV,RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.' +
        'CENA_VLT)'
      'union'
      
        '(select RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID' +
        ',STORITEV.NAZIV,VALUTA.OZNAKA,'
      '        sum(RACUN_STORITVE.KOLICINA) as Kolicina,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as ' +
        'Vrednost,'
      
        '        sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_VLT) as ' +
        'Vrednost_VLT'
      ' from RACUN_STORITVE,VALUTA,STORITEV'
      
        ' where RACUN_STORITVE.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+) ' +
        'and'
      '       RACUN_STORITVE.STORITEV_ID=STORITEV.STORITEV_ID(+) and'
      '       RACUN_STORITVE.VALUTA_ID=VALUTA.VALUTA_ID and'
      '       ((RACUN_STORITVE.STATUS = :STATUS) OR'
      
        '        (decode(RACUN_STORITVE.STATUS,1,2,RACUN_STORITVE.STATUS)' +
        ' = :STATUS)) and'
      '       RACUN_STORITVE.RACUN_ID= :RACUN_ID and'
      '       RACUN_STORITVE.VRSTA_STORITVE<>3'
      
        ' group by RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_' +
        'ID,VALUTA.OZNAKA,'
      '          STORITEV.NAZIV)'
      '')
    Left = 224
    Top = 8
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object sqlStorRacunVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStorRacunSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStorRacunNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStorRacunKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStorRacunCena_sit: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_sit'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStorRacunVREDNOST: TFloatField
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStorRacunOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStorRacunVREDNOST_VLT: TFloatField
      FieldName = 'VREDNOST_VLT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStorRacunCena_vlt: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena_vlt'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object sqlPlacRac: TFDQuery
    OnCalcFields = sqlPlacRacCalcFields
    MasterSource = dmObracun.dsAnalitRacuni
    MasterFields = 'STATUS;RACUN_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select RACUNI_PLACILA.RACUN_ID,RACUNI_PLACILA.ZNESEK,RACUNI_PLAC' +
        'ILA.NETO_ZNESEK,'
      
        '       RACUNI_PLACILA.PARTNER_ID,PARTNER.NAZIV,PLACILO.TIP_PLACI' +
        'LO,RACUNI_PLACILA.STAT_NALOG'
      'from RACUNI_PLACILA,PARTNER,PLACILO'
      'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      
        '      RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID(+) ' +
        'and'
      '      ( (RACUNI_PLACILA.STATUS = :STATUS) OR'
      
        '        (decode(RACUNI_PLACILA.STATUS,1,2,RACUNI_PLACILA.STATUS)' +
        ' = :STATUS)) and'
      '      RACUNI_PLACILA.RACUN_ID = :RACUN_ID')
    Left = 292
    Top = 8
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object sqlPlacRacRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlPlacRacZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacRacNETO_ZNESEK: TFloatField
      FieldName = 'NETO_ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPlacRacPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlPlacRacNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 80
    end
    object sqlPlacRacTIP_PLACILO: TStringField
      FieldName = 'TIP_PLACILO'
    end
    object sqlPlacRacSTAT_NALOG: TFloatField
      FieldName = 'STAT_NALOG'
    end
    object sqlPlacRacNazivDelovNalog: TStringField
      DisplayWidth = 40
      FieldKind = fkCalculated
      FieldName = 'NazivDelovNalog'
      Size = 40
      Calculated = True
    end
  end
  object sqlPrijaveRac: TFDQuery
    OnCalcFields = sqlPrijaveRacCalcFields
    MasterSource = dmObracun.dsAnalitRacuni
    MasterFields = 'RACUN_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct RACUNI.PRIJAVA_ID'
      'from RACUNI'
      'where RACUNI.STATUS <> 3 AND'
      '      RACUNI.PRIJAVA_ID <> 0 AND'
      '      RACUNI.RACUN_ID = :RACUN_ID'
      'union all'
      'select RACUN_PRIJAVE.PRIJAVA_ID'
      'from RACUN_PRIJAVE'
      'where RACUN_PRIJAVE.STATUS <> 3 AND'
      '      RACUN_PRIJAVE.RACUN_ID = :RACUN_ID'
      '')
    Left = 362
    Top = 10
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object sqlPrijaveRacPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijaveRacImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Calculated = True
    end
    object sqlPrijaveRacSoba: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Soba'
      Calculated = True
    end
    object sqlPrijaveRacRojen: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'Rojen'
      Calculated = True
    end
    object sqlPrijaveRacPrihod: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'Prihod'
      Calculated = True
    end
    object sqlPrijaveRacOdhod: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'Odhod'
      Calculated = True
    end
  end
  object sqlRacuni_tarife: TFDQuery
    OnCalcFields = sqlRacuni_tarifeCalcFields
    MasterSource = dmObracun.dsAnalitRacuni
    MasterFields = 'STATUS;RACUN_ID'
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DAVE' +
        'K_PROC,'
      
        '       sum((RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT)-RAC' +
        'UN_STORITVE.VREDNOST_POPUSTA) as BRUTO'
      'from RACUN_STORITVE,TARIFA'
      'where RACUN_STORITVE.TARIFA_ID=TARIFA.TARIFA_ID(+) and'
      '       ((RACUN_STORITVE.STATUS = :STATUS) OR'
      
        '        (decode(RACUN_STORITVE.STATUS,1,2,RACUN_STORITVE.STATUS)' +
        ' = :STATUS)) and'
      '       RACUN_STORITVE.RACUN_ID= :RACUN_ID'
      
        'group by RACUN_STORITVE.TARIFA_ID,TARIFA.NAZIV,RACUN_STORITVE.DA' +
        'VEK_PROC'
      '')
    Left = 456
    Top = 11
    ParamData = <
      item
        Name = 'STATUS'
        DataType = ftFloat
        ParamType = ptInput
      end
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
    object sqlRacuni_tarifeTARIFA_ID: TFloatField
      FieldName = 'TARIFA_ID'
    end
    object sqlRacuni_tarifeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlRacuni_tarifeDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
    end
    object sqlRacuni_tarifeBRUTO: TFloatField
      FieldName = 'BRUTO'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacuni_tarifeNeto: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Neto'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlRacuni_tarifeDavek: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Davek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 392
    Top = 360
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 400
    Top = 368
  end
end
