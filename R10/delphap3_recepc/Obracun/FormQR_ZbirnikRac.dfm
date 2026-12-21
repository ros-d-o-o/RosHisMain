object frmQR_ZbirnikRac: TfrmQR_ZbirnikRac
  Left = 276
  Top = 130
  Width = 796
  Height = 473
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 10
  VertScrollBar.Range = 2000
  Caption = 'frmQR_ZbirnikRac'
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
    Left = 232
    Top = 27
    Width = 57
    Height = 16
    Size.Values = (
      42.333333333333340000
      613.833333333333300000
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
    Left = 320
    Top = 27
    Width = 57
    Height = 16
    Size.Values = (
      42.333333333333340000
      846.666666666666700000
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
    Top = -10
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickReportBeforePrint
    DataSet = sqlRacun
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
      Top = 452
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
        Text = 'Tiskano '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object DetailRac: TQRBand
      Left = 38
      Top = 167
      Width = 718
      Height = 41
      AlignToBottom = False
      BeforePrint = DetailRacBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.479166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object Zapored: TQRDBText
        Left = 95
        Top = 6
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          251.354166666666700000
          15.875000000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacun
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
        Left = 213
        Top = 7
        Width = 180
        Height = 16
        Size.Values = (
          42.333333333333330000
          563.562500000000000000
          18.520833333333330000
          476.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
        Left = 554
        Top = 7
        Width = 80
        Height = 16
        Size.Values = (
          42.333333333333330000
          1465.791666666667000000
          18.520833333333330000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
        Left = 394
        Top = 6
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          15.875000000000000000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
        Left = 155
        Top = 6
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          410.104166666666700000
          15.875000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
        Left = 476
        Top = 24
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          1259.416666666667000000
          63.500000000000000000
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
        Left = 554
        Top = 24
        Width = 80
        Height = 16
        Size.Values = (
          42.333333333333330000
          1465.791666666667000000
          63.500000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Popusti'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = PopustiPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 442
        Top = 6
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          1169.458333333333000000
          15.875000000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacun
        DataField = 'DATUM_OD'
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
      object QRDBText2: TQRDBText
        Left = 498
        Top = 6
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          1317.625000000000000000
          15.875000000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlRacun
        DataField = 'DATUM_DO'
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
        Left = 636
        Top = 6
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1682.750000000000000000
          15.875000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
        DataField = 'DOLG_RACUNA'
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
        Top = 6
        Width = 44
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          15.875000000000000000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
      object Racun: TQRDBText
        Left = 45
        Top = 6
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          119.062500000000000000
          15.875000000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlRacun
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
    end
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 129
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        341.312500000000000000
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
        Width = 105
        Height = 17
        Size.Values = (
          44.979166666666670000
          677.333333333333300000
          79.375000000000000000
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
      object QRShape4: TQRShape
        Left = 0
        Top = 117
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          309.562500000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 24
        Top = 97
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          256.645833333333300000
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
        Left = 95
        Top = 97
        Width = 42
        Height = 17
        Size.Values = (
          44.979166666666670000
          251.354166666666700000
          256.645833333333300000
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
      object QRLabel14: TQRLabel
        Left = 155
        Top = 97
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          410.104166666666700000
          256.645833333333300000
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
      object QRLabel10: TQRLabel
        Left = 213
        Top = 97
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          563.562500000000000000
          256.645833333333300000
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
        Left = 394
        Top = 97
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          256.645833333333300000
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
        Left = 598
        Top = 97
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1582.208333333333000000
          256.645833333333300000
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
      object QRLabel21: TQRLabel
        Left = 664
        Top = 97
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          1756.833333333333000000
          256.645833333333300000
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
      object QRLabel22: TQRLabel
        Left = 442
        Top = 97
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          1169.458333333333000000
          256.645833333333300000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum od'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel23: TQRLabel
        Left = 498
        Top = 97
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          1317.625000000000000000
          256.645833333333300000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Datum do'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object NogaStoritev: TQRBand
      Left = 38
      Top = 242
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
      BandType = rbGroupFooter
      object Skupaj: TQRLabel
        Left = 476
        Top = 2
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          1259.416666666667000000
          5.291666666666667000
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
        Left = 554
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1465.791666666667000000
          5.291666666666667000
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
        Master = SubDetail_stor
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(VREDNOST)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaPlacil: TQRBand
      Left = 38
      Top = 298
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
      object QRLabel1: TQRLabel
        Left = 476
        Top = 2
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          1259.416666666667000000
          5.291666666666667000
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
      object QRShape1: TQRShape
        Left = 0
        Top = 18
        Width = 718
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          47.625000000000000000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object SkupPlac: TQRExpr
        Left = 554
        Top = 2
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1465.791666666667000000
          5.291666666666667000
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
        Master = SubDetail_plac
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'Sum(ZNESEK)'
        Mask = '##,###,##0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GlavaStor: TQRBand
      Left = 38
      Top = 208
      Width = 718
      Height = 17
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        44.979166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel4: TQRLabel
        Left = 24
        Top = 0
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          0.000000000000000000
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
      Top = 264
      Width = 718
      Height = 17
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        44.979166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRLabel6: TQRLabel
        Left = 24
        Top = 0
        Width = 38
        Height = 17
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          0.000000000000000000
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
      Top = 322
      Width = 718
      Height = 130
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        343.958333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel12: TQRLabel
        Left = 4
        Top = 11
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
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
        Left = 92
        Top = 11
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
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
        Left = 4
        Top = 59
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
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
        Left = 4
        Top = 27
        Width = 61
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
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
        Left = 92
        Top = 59
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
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
        Left = 92
        Top = 27
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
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
        Left = 92
        Top = 75
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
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
        Left = 4
        Top = 75
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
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
        Left = 4
        Top = 43
        Width = 79
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
          113.770833333333300000
          209.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj zn.racunov'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajZnes: TQRLabel
        Left = 92
        Top = 43
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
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
      object lblSkupajMIR: TQRLabel
        Left = 4
        Top = 107
        Width = 83
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
          283.104166666666700000
          219.604166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ra'#269'uni v mirovanju'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajMIR: TQRLabel
        Left = 92
        Top = 107
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          283.104166666666700000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj mirovanje'
        Color = clWhite
        OnPrint = SkupajMIRPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object lblSkupajSTOR: TQRLabel
        Left = 4
        Top = 91
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
          240.770833333333300000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stornirani ra'#269'uni'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SkupajSTOR: TQRLabel
        Left = 92
        Top = 91
        Width = 100
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          240.770833333333300000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Skupaj stornirani'
        Color = clWhite
        OnPrint = SkupajSTORPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SubDetail_stor: TQRSubDetail
      Left = 38
      Top = 225
      Width = 718
      Height = 17
      AlignToBottom = False
      BeforePrint = SubDetail_storBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        44.979166666666670000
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
        Left = 72
        Top = 0
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          0.000000000000000000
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
        Left = 410
        Top = 0
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1084.791666666667000000
          0.000000000000000000
          158.750000000000000000)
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
        Left = 472
        Top = 0
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1248.833333333333000000
          0.000000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStorRacun
        DataField = 'CENA_SIT'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Vrednost: TQRDBText
        Left = 554
        Top = 0
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1465.791666666667000000
          0.000000000000000000
          211.666666666666700000)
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
    end
    object SubDetail_plac: TQRSubDetail
      Left = 38
      Top = 281
      Width = 718
      Height = 17
      AlignToBottom = False
      BeforePrint = SubDetail_placBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        44.979166666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = tblPlacRac
      FooterBand = NogaPlacil
      HeaderBand = GlavaPlac
      PrintBefore = False
      PrintIfEmpty = True
      object Racun_plac: TQRDBText
        Left = 72
        Top = 0
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          0.000000000000000000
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
        Top = 0
        Width = 84
        Height = 17
        Size.Values = (
          44.979166666666670000
          465.666666666666700000
          0.000000000000000000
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
        Left = 554
        Top = 0
        Width = 80
        Height = 17
        Size.Values = (
          44.979166666666670000
          1465.791666666667000000
          0.000000000000000000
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
  object sqlRacun: TFDQuery
    OnCalcFields = sqlRacunCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT RACUNI.DOKUMENT_ID,RACUNI.RACUN_ID,RACUNI.RACUN_ZAP,RACUN' +
        'I.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '       RACUNI.PRIJAVA_ID,RACUNI.STATUS,RACUNI.GOST_ID,GOST.NAZIV' +
        ',RACUNI.NAZIV_GOST,'
      
        '       trunc(RACUNI.DATUM_OD) as DATUM_OD, trunc(RACUNI.DATUM_DO' +
        ') as DATUM_DO,'
      '       RACUNI.VR_PROC_POPUST_1,RACUNI.VR_PROC_POPUST_2,'
      '       RACUNI.VR_PROC_POPUST_3,RACUNI.VR_PROC_POPUST_4,'
      '       RACUNI.ZNESEK_POPUST_1,RACUNI.ZNESEK_POPUST_2,'
      '       RACUNI.ZNESEK_POPUST_3,RACUNI.ZNESEK_POPUST_4'
      'FROM RACUNI, GOST'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo'
      'order by LPAD(RACUNI.DOKUMENT_ID,9)')
    Left = 72
    Top = 8
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 35797d
      end>
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacunPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlRacunSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlRacunNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlRacunOpis_zapored: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_zapored'
      Size = 15
      Calculated = True
    end
    object sqlRacunOpis_status: TStringField
      FieldKind = fkCalculated
      FieldName = 'Opis_status'
      Size = 15
      Calculated = True
    end
    object sqlRacunStevilkaSobe: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'StevilkaSobe'
      Calculated = True
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlRacunDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
    end
    object sqlRacunDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
    end
    object sqlRacunImeGosta: TStringField
      FieldKind = fkCalculated
      FieldName = 'ImeGosta'
      Size = 30
      Calculated = True
    end
    object sqlRacunGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRacunNAZIV_GOST: TStringField
      FieldName = 'NAZIV_GOST'
      Size = 50
    end
    object sqlRacunDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
    end
  end
  object sqlStorRacun: TFDQuery
    MasterSource = dsSqlRacun
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP,'
      
        '       RACUN_STORITVE.VRSTA_STORITVE,RACUN_STORITVE.STORITEV_ID,' +
        'STORITEV.NAZIV,'
      '       RACUN_STORITVE.CENA_SIT,RACUN_STORITVE.KOLICINA,'
      
        '       RACUN_STORITVE.CENA_SIT*RACUN_STORITVE.KOLICINA as VREDNO' +
        'ST'
      'from RACUN_STORITVE,STORITEV'
      
        'where RACUN_STORITVE.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE AN' +
        'D'
      '      RACUN_STORITVE.STORITEV_ID = STORITEV.STORITEV_ID AND'
      '      RACUN_STORITVE.RACUN_ID = :RACUN_ID AND'
      '      RACUN_STORITVE.RACUN_ZAP = :RACUN_ZAP'
      '')
    Left = 224
    Top = 8
    ParamData = <
      item
        Name = 'RACUN_ID'
        DataType = ftFloat
      end
      item
        Name = 'RACUN_ZAP'
        DataType = ftFloat
      end>
    object sqlStorRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlStorRacunRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlStorRacunSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStorRacunNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStorRacunCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStorRacunKOLICINA: TFloatField
      FieldName = 'KOLICINA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStorRacunVREDNOST: TFloatField
      FieldName = 'VREDNOST'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsSqlRacun: TDataSource
    DataSet = sqlRacun
    Left = 136
    Top = 8
  end
  object sqlRacun_osn: TFDQuery
    OnCalcFields = sqlRacunCalcFields
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT RACUNI.DOKUMENT_ID,RACUNI.RACUN_ID,RACUNI.RACUN_ZAP,RACUN' +
        'I.ZNESEK_RACUNA,RACUNI.DOLG_RACUNA,'
      
        '       RACUNI.PRIJAVA_ID,RACUNI.STATUS,RACUNI.GOST_ID,GOST.NAZIV' +
        ',RACUNI.NAZIV_GOST,'
      
        '       trunc(RACUNI.DATUM_OD) as DATUM_OD, trunc(RACUNI.DATUM_DO' +
        ') as DATUM_DO,'
      '       RACUNI.VR_PROC_POPUST_1,RACUNI.VR_PROC_POPUST_2,'
      '       RACUNI.VR_PROC_POPUST_3,RACUNI.VR_PROC_POPUST_4,'
      '       RACUNI.ZNESEK_POPUST_1,RACUNI.ZNESEK_POPUST_2,'
      '       RACUNI.ZNESEK_POPUST_3,RACUNI.ZNESEK_POPUST_4'
      'FROM RACUNI, GOST'
      'WHERE RACUNI.GOST_ID  = GOST.GOST_ID(+)  AND'
      '      RACUNI.OBRAT_ID = :Obrat AND'
      '      RACUNI.DATUM_RACUNA >= :DatumOd AND'
      '      RACUNI.DATUM_RACUNA <= :DatumDo')
    Left = 72
    Top = 56
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        Value = 35797d
      end>
  end
  object tblPlacRac: TFDQuery
    MasterSource = dsSqlRacun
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
    Left = 334
    Top = 6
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
    Left = 384
    Top = 224
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 392
    Top = 232
  end
end
