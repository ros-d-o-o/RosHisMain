object WebTabrep: TWebTabrep
  Left = 0
  Top = 0
  Caption = 'WebTabrep'
  ClientHeight = 715
  ClientWidth = 1053
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 2
    Top = 5
    Width = 967
    Height = 1123
    ShowingPreview = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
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
    PreviewInitialState = wsNormal
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
    object TitleBand1: TQRBand
      Left = 38
      Top = 38
      Width = 891
      Height = 607
      AlignToBottom = False
      TransparentBand = True
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        1606.020833333333000000
        2357.437500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRWebLabel1: TQRWebLabel
        Left = 39
        Top = 12
        Width = 835
        Height = 43
        Size.Values = (
          113.770833333333300000
          103.187500000000000000
          31.750000000000000000
          2209.270833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Tabbed Page Example'
        Color = 16053492
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#F4F4F4'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSilver
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 14
      end
      object tabb1: TQRWebButton
        Left = 60
        Top = 76
        Width = 116
        Height = 36
        Size.Values = (
          95.250000000000000000
          158.750000000000000000
          201.083333333333300000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Week 1'
        Color = 6250335
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#5F5F5F'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clWhite
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'tabframe'
        URLUpImage = 'tabup1.png'
        URLOverImage = 'tabdown1.png'
        ButtonAction = get
        Text = 'Week 1'
        RequestURL = 'weekly-stat-1.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object tabb2: TQRWebButton
        Left = 176
        Top = 76
        Width = 116
        Height = 36
        Size.Values = (
          95.250000000000000000
          465.666666666666700000
          201.083333333333300000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Week 2'
        Color = 6250335
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#5F5F5F'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'tabframe'
        URLUpImage = 'tabup1.png'
        URLOverImage = 'tabdown1.png'
        ButtonAction = get
        Text = 'Week 2'
        RequestURL = 'weekly-stat-2.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object tabb3: TQRWebButton
        Left = 292
        Top = 76
        Width = 116
        Height = 36
        Size.Values = (
          95.250000000000000000
          772.583333333333300000
          201.083333333333300000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Week 3'
        Color = 6250335
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#5F5F5F'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'tabframe'
        URLUpImage = 'tabup1.png'
        URLOverImage = 'tabdown1.png'
        ButtonAction = get
        Text = 'Week 3'
        RequestURL = 'weekly-stat-3.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object tabb4: TQRWebButton
        Left = 408
        Top = 76
        Width = 116
        Height = 36
        Size.Values = (
          95.250000000000000000
          1079.500000000000000000
          201.083333333333300000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Week 4'
        Color = 6250335
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#5F5F5F'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'tabframe'
        URLUpImage = 'tabup1.png'
        URLOverImage = 'tabdown1.png'
        ButtonAction = get
        Text = 'Week 4'
        RequestURL = 'weekly-stat-4.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object tabframe: TQRReportFrame
        Left = 39
        Top = 112
        Width = 835
        Height = 486
        Size.Values = (
          1285.875000000000000000
          103.187500000000000000
          296.333333333333300000
          2209.270833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        MinimumWidth = 0
        MinimumHeight = 0
        AutoLoad = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clGray
        BorderWidth = b_thin
        BorderPixelWidth = 2
        FrameMode = asNormal
        Color = clWhite
      end
      object QRWebTabs1: TQRWebTabs
        Left = 608
        Top = 44
        Width = 73
        Height = 62
        Size.Values = (
          164.041666666666700000
          1608.666666666667000000
          116.416666666666700000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        SelectedColor = '#FFFFFF'
        SelectedFontColor = '#B00300'
        InitialTab = 0
        TabButtons = 'tabb1,tabb2,tabb3,tabb4'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
    end
  end
end
