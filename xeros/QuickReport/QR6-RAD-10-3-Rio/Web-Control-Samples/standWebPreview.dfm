object standPrevFrm: TstandPrevFrm
  Left = 0
  Top = 0
  Caption = 'standPrevFrm'
  ClientHeight = 608
  ClientWidth = 1149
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
    Left = -1
    Top = 0
    Width = 1123
    Height = 1587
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
    Page.PaperSize = A3
    Page.Continuous = False
    Page.Values = (
      0.000000000000000000
      4200.000000000000000000
      0.000000000000000000
      2970.000000000000000000
      80.000000000000000000
      0.000000000000000000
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
      Left = 30
      Top = 0
      Width = 1093
      Height = 556
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        1471.083333333333000000
        2891.895833333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object repFrame1: TQRReportFrame
        Left = 3
        Top = 233
        Width = 786
        Height = 611
        Size.Values = (
          1616.604166666667000000
          7.937500000000000000
          616.479166666666700000
          2079.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        MinimumWidth = 0
        MinimumHeight = 0
        AutoLoad = False
        WebCursor = default
        BorderStyle = b_groove
        BorderColor = clGray
        BorderWidth = b_thin
        BorderPixelWidth = 0
        FrameMode = asNormal
        Color = clWhite
      end
      object QRWebButton1: TQRWebButton
        Left = 9
        Top = 119
        Width = 147
        Height = 31
        Size.Values = (
          82.020833333333330000
          23.812500000000000000
          314.854166666666700000
          388.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Report B'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        QRWebFlashColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 6
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'load the sample customer report'
        ButtonAction = get
        Text = 'Customers'
        RequestURL = 'custxcountry.html'
        ReportWindowLeft = 100
        ReportWindowTop = 100
        ReportWindowWidth = 600
        ReportWindowHeight = 600
        FontSize = 10
      end
      object nextButton: TQRWebButton
        Left = 535
        Top = 119
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          1415.520833333333000000
          314.854166666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = '&#x25B7;'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'go to next page'
        ButtonAction = next
        Text = '>'
        RequestURL = 'custxcountry.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object prevButton: TQRWebButton
        Left = 471
        Top = 119
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          1246.187500000000000000
          314.854166666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = '&#x25C1;'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'go to previous page'
        ButtonAction = prev
        Text = '<'
        RequestURL = 'custxcountry.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object lastButton: TQRWebButton
        Left = 599
        Top = 119
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          1584.854166666667000000
          314.854166666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = '&#x25B7;&#x25B7;'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'Get Last Page'
        ButtonAction = last
        Text = '>>'
        RequestURL = 'custxcountry.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object firstButton: TQRWebButton
        Left = 407
        Top = 119
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          1076.854166666667000000
          314.854166666666700000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = '&#x25C1;&#x25C1;'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'Get First Page'
        ButtonAction = first
        Text = '<<'
        RequestURL = 'custxcountry.html'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object QRWebButton7: TQRWebButton
        Left = 162
        Top = 119
        Width = 131
        Height = 31
        Size.Values = (
          82.020833333333330000
          428.625000000000000000
          314.854166666666700000
          346.604166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Report C'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        QRWebFlashColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebPageLabel = 'pagelabel'
        WebStatusMessage = 'Load sample usage report '
        ButtonAction = get
        Text = 'Usage Rep'
        RequestURL = 'bandusage.html'
        ReportWindowLeft = 100
        ReportWindowTop = 100
        ReportWindowWidth = 1000
        ReportWindowHeight = 850
        FontSize = 10
      end
      object ZoomButton: TQRWebButton
        Left = 299
        Top = 119
        Width = 64
        Height = 31
        Size.Values = (
          82.020833333333330000
          791.104166666666700000
          314.854166666666700000
          169.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = '&#x2315; Zoom'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'repFrame1'
        WebStatusLabel = 'msgLabel'
        WebInputName = 'zoomInput'
        WebStatusMessage = 'Zoom the report '
        ButtonAction = zoom
        Text = 'Zoom'
        ReportWindowLeft = 100
        ReportWindowTop = 100
        ReportWindowWidth = 700
        ReportWindowHeight = 800
        FontSize = 10
      end
      object splitterA: TQRWebSplitter
        Left = 2
        Top = 76
        Width = 788
        Height = 8
        Size.Values = (
          21.166666666666670000
          5.291666666666667000
          201.083333333333300000
          2084.916666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = 15527148
        Pen.Color = 15527148
        Shape = qrsRectangle
        VertAdjust = 0
        PositionMax = 0
        PositionMin = 0
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        ActionMode = marker
        Text = ''
        QRWebColor = '#ECECEC'
        FlashColor = clNavy
        InitialState = isClosed
        Direction = UpDown
        Alignment = taLeftJustify
      end
      object Bannerlabel: TQRWebLabel
        Left = 8
        Top = 88
        Width = 787
        Height = 25
        Size.Values = (
          66.145833333333330000
          21.166666666666670000
          232.833333333333300000
          2082.270833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'QuickReport Demonstration Web Report Viewer'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#FFFFFF'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clNavy
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 14
      end
      object msgLabel: TQRWebLabel
        Left = 8
        Top = 156
        Width = 408
        Height = 25
        Size.Values = (
          66.145833333333330000
          21.166666666666670000
          412.750000000000000000
          1079.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = ''
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 10
      end
      object pagelabel: TQRWebLabel
        Left = 427
        Top = 156
        Width = 368
        Height = 25
        Size.Values = (
          66.145833333333330000
          1129.770833333333000000
          412.750000000000000000
          973.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = ''
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 10
      end
      object zoomInput: TQRWebInput
        Left = 365
        Top = 119
        Width = 32
        Height = 31
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          82.020833333333330000
          965.729166666666700000
          314.854166666666700000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        WebCursor = text
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        InitialValue = '100'
      end
      object spl0: TQRWebSplitter
        Left = 2
        Top = 220
        Width = 788
        Height = 8
        Size.Values = (
          21.166666666666670000
          5.291666666666667000
          582.083333333333300000
          2084.916666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = 15527148
        Pen.Color = 15527148
        Shape = qrsRectangle
        VertAdjust = 0
        PositionMax = 0
        PositionMin = 0
        WebCursor = n_resize
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        ActionMode = toSplitter
        TopSplitterName = 'splitterA'
        Text = ''
        QRWebColor = '#ECECEC'
        FlashColor = clSilver
        WebStatusMessage = 'Open/Close Search'
        WebStatusLabel = 'msgLabel'
        InitialState = isOpen
        Direction = UpDown
        Alignment = taLeftJustify
      end
      object searchInput: TQRWebInput
        Left = 3
        Top = 186
        Width = 168
        Height = 31
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          82.020833333333330000
          7.937500000000000000
          492.125000000000000000
          444.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        WebCursor = text
        BorderStyle = b_solid
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
      end
      object searchMsg: TQRWebLabel
        Left = 255
        Top = 187
        Width = 183
        Height = 30
        Size.Values = (
          79.375000000000000000
          674.687500000000000000
          494.770833333333300000
          484.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = ''
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#FFFFFF'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSilver
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 10
      end
      object wwordCB: TQRWebCheckBox
        Left = 535
        Top = 192
        Width = 130
        Height = 24
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          63.500000000000000000
          1415.520833333333000000
          508.000000000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        CheckmarkType = cmCross
        CheckmarkDistance = 3
        Checked = False
        Transparent = False
        Ctl3D = True
        FixBottomPosition = False
        StretchHeightWithBand = False
        CheckBoxStyle = cbText
        LeftMargin = 0
        TopMargin = 0
        Text = 'Whole words    &#x2610; '
        CheckedText = 'Whole words    &#x2611; '
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      object QRWebFinder1: TQRWebFinder
        Left = 845
        Top = 192
        Width = 87
        Height = 37
        ParentCustomHint = False
        Size.Values = (
          97.895833333333330000
          2235.729166666667000000
          508.000000000000000000
          230.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        CheckBoxStyle = cbText
        NoTextErrorMsg = 'Search text is required'
        SearchButton = 'srchButton'
        NextButton = 'srchNext'
        SearchWordCheck = 'wwordCB'
        SearchInput = 'searchInput'
        SearchLabel = 'searchMsg'
      end
      object srchButton: TQRWebButton
        Left = 180
        Top = 186
        Width = 72
        Height = 32
        Size.Values = (
          84.666666666666670000
          476.250000000000000000
          492.125000000000000000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Search'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        WebStatusLabel = 'msgLabel'
        WebStatusMessage = 'Search for text in the report'
        ButtonAction = Null
        Text = ''
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object srchNext: TQRWebButton
        Left = 445
        Top = 186
        Width = 81
        Height = 32
        Size.Values = (
          84.666666666666670000
          1177.395833333333000000
          492.125000000000000000
          214.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Next Hit'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        WebStatusLabel = 'msgLabel'
        WebStatusMessage = 'Jump to next target location'
        ButtonAction = Null
        Text = ''
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object QRWebImage1: TQRWebImage
        Left = 322
        Top = 11
        Width = 207
        Height = 59
        Size.Values = (
          156.104166666666700000
          851.958333333333300000
          29.104166666666670000
          547.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        AutoSize = True
        Picture.Data = {
          07544269746D617006900000424D06900000000000003600000028000000CF00
          00003B0000000100180000000000D08F00000000000000000000000000000000
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFFFFFFFDFD
          FDFFFFFFFFFEFFFFFEFFFFFEFFFFFCFEFFFFFFFFFFFFFEFEFEFAFCFCFBFFFFFB
          FFFFFBFFFFFBFFFFFFFFFEFFFFFCFFFFFCFFFFFEFFFFFFFDFFFFFDFDFDFCFEFC
          FDFFFEFDFFFEFFFFFEFDFDFDFDFFFFFBFCFFFBFEFFFBFCFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFCFCFCFFFFFFFFFFFFFEFCFCFFFEFEFFFEFFFFFEFFFFFEFF
          FFFDFFFFFDFFFFFEFFFFFEFFFFFEFFFFFDFEFFFDFEFFFDFEFCFEFFFCFEFFFDFF
          FFFDFFFFFDFFFFFFFEFFFFFFFFFFFFFEFFFFFFFFFFFFFFFFFEFFFFFCFFFFFCFF
          FFFCFFFFFCFFFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
          FEFFFFFFFFFFFFFDFFFFFCFEFEFDFFFFF6FEFFF6FEFFFBFFFFFBFFFFFDFFFFFE
          FFFDFFFFFEFFFFFCFFFEFFFFFEFFFFFEFFFFFEFEFFFDFDFFFFFCFFFFFCFFFEFB
          FCFEFFFBFCFFFDFEFFFDFFFFFDFFFFFCFEFEFDFFFEFDFFFEFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFEFCFCFFFFFFFDFFFFFAFCFCFAFCFCFCFEFEFDFFFF
          FFFFF9FFFFFCFFFEFBFFFEFDFFFEFFFFFEFFFEFDFFFEFDFFFEFCFCFFFEFFFFFE
          FFFFFEFFFEFFFDFEFFFDFFFFFFFBFCFFFFFFFEFFFFFFFFFFFFFDFFFFFBFEFFFA
          FEFFFAFEFFFAFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFFFFFFFF
          FFFDFFFFFAFFFEFDFFFEFFFFFEFEFFFDF8FDFEFBFFFFFDFFFFFDFCFFFFFEFFFF
          FEFFFFFEFFFDFFFFFFFFF9FFFFFCFDFDFDFFFEFBFFFFFCFBFFF9FDFFFFFBFCFF
          FFFEF9FFFFFCFFFFFEFFFFFFFFFFFFFFFFFEFFFFFEFFFFFCFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFEFFFFFEFFFAFCFCFAFCFCFDFFFEFCFEFCFFFDFDFFFFFE
          F9FEFCFBFFFEFEFFFDFFFDFDFFFFFCFFFFFCFDFDF9FEFFFDE0D6CDD5CAC7D5CA
          C7DDD6D6FEFFF6FFFFF9FFFEFFFFFAFFFDFFFFFDFEFFFAFEFFFAFEFFF9FCFFFF
          FEFFFFFEFFFFFEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFEFFFEFFFAFC
          FCFDFFFFFFFFFEFFFEFDFFFFFCFFFCF8FFFDFFF2E5E7D7C2B9C09F8DAC82659F
          72499A693999673394683CAA7A52A3734B915E34926834926834A3734BB27E5F
          BA9F92D7C2B9F6EAE6FFFEFDFFFEFFFBFEFFFAFEFFFBFEFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFEFFFFFEFFFDFFFFFDFFFFFCFEFCFFFFFEF3EDECB8ABA9
          AA7A52996C459562359E66389C65359C66339968349665318E603CB78869B27E
          5F9662389D683599662E9E66389C623FA1682E9E6331936643A5876CCDBCADF6
          F0E7FFFFFCFBFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FDFEFFFAFEFFFDFFFEFFFEFFFFFEFFF8FCFDFFFFFEFFFFFCFFFEFFFFFEFDFEFF
          FDFFFEFBF0E0DABA9581915E349D683299673399673399673399673399673399
          67339967339967339D6835BF9588A480669A69309C64319E6638966531966834
          9A69309A6930A1682E9A6631966238936643BA9581F7DFD4FFFDFEFFFEFFFBFF
          FFF4FFFDFFFFFCFEFFF6FFFFFEF9FCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB92A00FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFDFDFFFFFEFFFFFEFDFFFEFF
          FEFFFFFCFFFBFFFFFFFFFCFFFEFFF0E0DAB496838C63379866319D6835966238
          996733996733996733996733996733996733996733996733986432C7A193AF88
          7299662E9C66339863349968349766329562359965359C66339D65319D683596
          65398C633790653FBA9476F1E5DAFBFCFFFFFEFFFFFFFCFFFFFEFFFDFFFFFEFF
          FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFDFDFDFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FAFFFEFFFFFEFFFEFDFFFFFCFCFEFCFFFDFFFFFDFFF4FCFFFFFEFDB89F8C9065
          3F9668349D68329964309964309F6C3199673399673399673399673399673399
          6733996733996733986432CBAB9FC09F8D9967339D68359A6939996430966536
          9665399665369968349964309D652E9D68329D683299662E996834936643CAB3
          A3FCFAFCFFFCFFFFFBFCFCFDFBFFFFFEFFFFFFFEFEFEFFFFFFFEFEFEFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFFFEFBFFFAFFFFFFFDFCFFFA
          FEFFFFFFFCF0E0DAAA7A5294683C9365319A69309D6832A16A38996834926834
          9967339967339967339967339967339967339967339967339A6939D7C2B9C3A9
          9A9965359964309563309D683296653694682D93632D9668319D68359C66339D
          65319E6331A16933976632A16933956235A3826EFCEDECFFFEFFFFFFFEFCFDFB
          FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FDFFFFF8FEFBFDFFFEFEFDFFFDFCFFFFFEFDEBD9C2946B45A1682E9D68329967
          389665369866319A693093632D96653699673399673399673399673399673399
          6733996733996733956235EADCD5CDBCAD9A69399C66339A693999622A996738
          9A69309668319668319365319665369A69399C66339C64319766329A69399D65
          2E9D68328A6949E0D6CDFDFEFFF9FEFCFEFEFEFDFDFDFDFDFDFFFFFFFFFFFFFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFFFFFFDFDFFFEFFFAFEFFFFFDFDCA
          B3A3946B4599662E9166399665369D68329D68329968349766329C6633A1682E
          996733996733996733996733996733996733996733996733936235FFFFFFD9C9
          BE96653999683493632DA1693396653698633499673899673896653696653696
          6834976632996B3392683499643099662EA1682EA16933946B45E4D6C9FFFEFF
          FFFFFFFFFFFFFDFDFDFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFFFDFFFDFFFAF9FFFFFFFCD6C2AD946B45945D2A9D68329665399165349165
          349968349D65319E63319D683297663299673399673399673399673399673399
          673399673399673398663CFCFEFCF1E5DA966238996733996B339D652E966536
          9967389562359863349965359967339766329665319668349A6533966831A16A
          389C66339866319D6832996C45E8D6CCFAFAFAFFFFFFFFFFFFFDFDFDFFFFFFFE
          FEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733CF
          B8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCF8FCFDF6FEFFE8D6CC996C4599
          662EA169339863349A6930A169339D6531986432976632996738996738996535
          996733996733996733996733996733996733996733996733AD855CF7FDFDFFFE
          F998663C976632996B339D652E9665369968349866319A6930A169339D65319D
          68359E6638996535A1682E9A653397663D9665369D68359E6638966238A06C44
          E6E3E3FAFAFAFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE499
          6733996733996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFDFFFFFDFDFDFDFFFFFCFEFE
          FDFFFEFBFEFFFEECE6A3734B94682D9967389D62399F6C319968349968349967
          339967339967339766329766329766329965359A65339665319D683596683499
          6834996738996733AF8872FCFEFCFFFEFFA2795699673894682D9D62399C6633
          9967339967339967339967339967339967339967339967339967339967339967
          33996733996733996733996733996733AA7A52FFFFFFFFFDFFFEFEFAF9FFFFFF
          FEFFFFFDFFFBFFFAFFFEFEFFFFFCF8FEFBFAFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733CF
          B8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFCFCFCFFFFFFFDFFFFFDFFFFFDFFFFFDFDFDFFFDFEB4968394683C96683199
          673898633499662E996733996733996733996733996733996733976632976632
          9968349968349766329968349766329665319766329A6533C7A193FCFEFCFFFB
          FCA9826A93632D9968349A63399C663399673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          916639BDA090FFFDFFFFFFFEFDFFFEFEFDFFFFFFFFFDFFFEFFFFFFFCFBFBFBFF
          FEFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE499
          6733996733996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFCFCFCFFFFFF
          FFFFFFE3CBC18E603C9668349563309968349665319A66319967339967339967
          339967339967339967339967339967339665319967339864329864329D683599
          64309D68329D6832D9BDB7FDFFFEFFFFFFC3A38B9A6930A16933966238986631
          9967339967339967339967339967339967339967339967339967339967339967
          33996733996733996733996733996733916639986541EADCD5FDFFFEFFFDFDFA
          FEFFFCFEFCFFFFFFFFFFFFFFFFFFFBFFFFFDFDFDFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733CF
          B8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFCFCFCFFFF
          FFFFFFFFFDFDFDFFFFFFFFFFFFFFFFFFFFFCF8A9826A9863349D68359A653399
          67339668349C6633996733996733996733996733996733996733996733996733
          9866319967339967389863349D68359D6531996733996430E4DBDCFAFAFAFDFE
          FFCFB5AA99682A9E633196653999683499673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          9668349D632EB3937EFFFFFEFFFCFAFDFFFFF9FEFCFFFFFFFFFFFFF8FDFEFCFE
          FEFFFEFDFFFFFFFFFFFFEBE1D6BB9A77996733996733A77B4ED6C2ADF1EBE499
          6733996733996733F1EBE4FFFFFFFFFFFFFFFFFFF1EBE4C2A485996733996733
          996733CFB8A0F1EBE4C2A485996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFF8F5F1CFB8A0A0714199
          6733996733996733C9AE92E4D6C9FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFFFFFFFFFFFFFF1EBE4A07141996733996733E4D6C9FFFF
          FFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE4D6C9C2A485996733996733996733AD855CD6C2ADFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA77B4E996733996733CFB8A0EBE1D6BB9A77996733996733AD85
          5CDDCCBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFB8A0B4906999
          6733996733996733C2A485E4D6C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E
          996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE4BB9A
          77996733996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFDFFFFFFFFFFFFFFFFFDFDFDFDFDFDFFFFFFFFFFFFFEFCFC
          E3CBC192633FA1682E98632DA16A389365319668319C66339967339967339967
          339967339967339967339967339967339A69309766329967389965359D68329D
          68329A6533916639FFFDFFFFFFFFFBFFFFE6D5D294682DA16532996738966831
          9967339967339967339967339967339967339967339967339967339967339967
          3399673399673399673399673399673398632D9B692D92633FF0E0DAFEFFFDFF
          FFF9FAFEFFFEFFFDFEFEFEFAFEFFFDFFFFFFFFFEFFFFFFEBE1D6996733996733
          996733996733996733996733B49069996733996733996733F1EBE4FFFFFFFFFF
          FFF1EBE4A07141996733996733996733996733996733A07141AD855C99673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          FFFFFFEBE1D6A07141996733996733996733996733996733996733996733CFB8
          A0FFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFC2
          A485996733996733C2A485FFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6C2AD9967339967339967339967339967
          33996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733B4
          9069996733996733996733996733996733996733CFB8A0FFFFFFFFFFFFFFFFFF
          FFFFFFF1EBE4AD855C996733996733996733996733996733996733996733C9AE
          92FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFB49069996733996733996733996733C2A485FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFDFDFDFDFFFFFEFE
          FEFFFFFFFFFFFFFEFCFCFEFCFCFFFFFFB59175966238A1682E9C64319C663396
          68319668319C6535996733996733996733996733996733996733996733996733
          9D65319563309665369766329D68329D6832966238A27956FFFFFFFFFEFEF8FD
          FEFEFAF6946B45A1653299653592683499673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          A16933996B33986031BE9B8DFFFFFCFAFFF5FAFEFFFFFFFEFFFFFFFDFFFFFEFD
          FFFFFFFFF8F5F1A77B4E99673399673399673399673399673399673399673399
          6733996733996733F1EBE4FFFFFFFFFFFFC9AE92996733996733996733996733
          996733996733996733996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFF8F5F1A77B4E99673399673399673399
          6733996733996733996733996733996733E4D6C9FFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFFFFFFFE4D6C9996733996733996733F1EBE4FFFFFFFFFF
          FFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4D6C999
          6733996733996733996733996733996733996733996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFA77B4E9967339967339967339967339967339967339967339967
          33996733996733DDCCBCFFFFFFFFFFFFF8F5F1A77B4E99673399673399673399
          6733996733996733996733996733996733C9AE92FFFFFFFFFFFFFFFFFFA77B4E
          996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9967339967
          33996733996733996733C9AE92FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFDFFFFFDFFFFFCFCFCFFFFFFFFFFFFFEFCFCFFFEFFFFFCFE
          A06C449668349D6832A16A3893632D996B339A66319B63369866319766329967
          339967339967339967339967339967339D683299683496683496683199682A9A
          66318E603CBE957EFFFFFCFFFFFFFAF9FFFFFFFCA480669D65319E6331926834
          9967339967339967339967339967339967339967339967339967339967339967
          339967339967339967339967339967339967339968349D6835996D53FEFAF6F9
          FEFCFAFFFEFFFEFFFCFEFCFFFFFFFFFDFFFDFEFFCFB8A0996733996733996733
          C9AE92FFFFFFFFFFFFCFB8A0996733996733996733996733F1EBE4FFFFFFFFFF
          FFB49069996733996733A07141E4D6C9FFFFFFEBE1D6AD855C99673399673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          CFB8A0996733996733996733CFB8A0FFFFFFFFFFFFD6C2AD9967339967339967
          33BB9A77FFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFB4906999
          6733996733C9AE92FFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFB49069996733996733A07141DDCCBCFFFFFFFFFF
          FFC9AE92996733996733A07141F8F5F1FFFFFFFFFFFFA77B4E99673399673399
          6733BB9A77F8F5F1FFFFFFDDCCBCA07141996733996733AD855CFFFFFFFFFFFF
          CFB8A0996733996733996733BB9A77F8F5F1FFFFFFEBE1D6AD855C9967339967
          33996733F1EBE4FFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFF1EBE4996733996733996733E4D6C9FFFFFFF1EBE4FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFCFEFEFDFFFFFFFF
          FFFFFFFFFEFCFCFFFFFFFFFCFFD5CAC7A165329668349563309E633199683494
          682D9C66339B6336976632976632976632996733996733996733996834996834
          9C64319968349365319668319B692D99673392633FDAB5A3FFFFF9FFFFFEFAF9
          FFFFFFFCBDA090A16A389E633192683499673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          9268349C643196653697663DE8D6CCF4FFFFFBFFF9FFFDFFFFFFFEFFFDFDFFFE
          FFF9FCFFBB9A77996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFCFB8A099
          6733996733996733F1EBE4FFFFFFFFFFFFA77B4E996733996733C2A485FFFFFF
          FFFFFFFFFFFFF1EBE4996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFAD855C996733996733BB9A77FFFFFFFF
          FFFFFFFFFFFFFFFFBB9A77BB9A77CFB8A0FFFFFFFFFFFFFFFFFFA77B4E996733
          996733BB9A77FFFFFFD6C2AD996733996733A07141F8F5F1FFFFFFFFFFFFFFFF
          FFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFF8F5F199673399
          6733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA77B4E996733996733A77B4EFFFFFFFFFFFFFFFFFFFFFFFFCFB8
          A0996733996733996733F8F5F1FFFFFFAD855C996733996733B49069FFFFFFFF
          FFFFFFFFFFFFFFFFF8F5F1A07141996733996733C9AE92FFFFFFFFFFFFA77B4E
          996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE49967339967
          33996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFAFEFFFFFFFCFEFDFFFFFFFFFCFEFCFFFEFFC3A38B
          996733996733996733976632976632996733996733996733A1682E9A65339665
          399665399D68359D683299662E99662E9D62399668319A69309A69309C6535A1
          6532996738F0E0DAF9FFFFFFFAFFFFFFF9FDFFFFD9C9BE926834A16933956235
          916639996834986631A169339C653599673896683494682D9967339967339967
          33996733996733996733996733996733996834966238966831986432D4AA9CFD
          FFFFF8FCFDFFFEFFFFFFFCFFFEFFF9FCFFFFFFFCA77B4E996733996733CFB8A0
          FFFFFFFFFFFFFFFFFFFFFFFFEBE1D6996733996733996733F1EBE4FFFFFFFFFF
          FFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFA0714199673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          A07141996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFA77B4E996733996733996733C2A485A77B4E99673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFF
          FFFFFFFFFFFFFFFFFFEBE1D6996733996733996733F1EBE4FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733CF
          B8A0FFFFFFFFFFFFFFFFFFFFFFFFEBE1D6996733996733996733E4D6C9FFFFFF
          996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBB9A779967
          33996733B49069FFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFBFFFFFFFF
          FCFDFCFFFFFFFFFDFFFEFEFDFFB48C7199673399673399673399673399673399
          6733996733996733996535986432996834996B3393632D9668319A69399C6535
          9668349866319C6535966834946A30A1682E9F7249FEFDFFFDFFFFFFFDFFFDFF
          FEF6FEFFFFFDFF976F4999622A9E66389362359D68359A6631996B339365319A
          65339C66339C6633996733996733996733996733996733996733996733996733
          9766329B63369668319C6633BA9581FFFFFFFCFEFFFFFDFFFFFFFCFEFCFCFEFD
          FFFFFFFCA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFF1EBE499
          6733996733996733F1EBE4FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFF996733996733996733D6C2ADFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733
          996733996733996733996733996733A77B4EFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFE4D6C999673399
          6733996733996733996733996733996733996733996733996733996733CFB8A0
          FFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFF1EB
          E4996733996733996733E4D6C9FFFFFF996733996733996733D6C2ADFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFC2A485996733996733B49069FFFFFFFFFFFFA77B4E
          996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE49967339967
          33996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFDFDFBFFFFFFFFFCFEFDFFFFFFFFFDFFFEFFFDFFA48066
          9766329967339967339967339967339967339967339766329166399A69399968
          2A9A69309C6633996738956330926834A1682E99682A996B3395623599683493
          6531B99B86FEFDFFFFFEFFFFFCFAFCFEFEF6FEFFFFFCFFAF88729967339D6835
          9F6C319A66319A65339E66389E66389860319968349766329967339967339967
          339967339967339967339967339967339967339C65359668319C6633A9826AFF
          FEFFFDFFFFFFFEFFFDFFFEFFFFFFFBFCFFFFFFFCA77B4E996733996733CFB8A0
          FFFFFFFFFFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFF
          FFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFA77B4E99673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          A07141996733996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFA77B4E996733996733996733996733996733996733D6
          C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFF1EBE49967339967339967339967339967339967339967
          33996733996733996733996733D6C2ADFFFFFFFFFFFFA77B4E996733996733CF
          B8A0FFFFFFFFFFFFFFFFFFFFFFFFEBE1D6996733996733996733E4D6C9FFFFFF
          996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBB9A779967
          33996733B49069FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFBFFFFFFFF
          FCFFFEFFFFFFFFFCFEFCFFFDFFA4806697663299673399673399673399673399
          67339967339766329668349968349964309D68359860319E66389A653399662E
          996738A165329D632E9A6339976632976632E6C0BBFFFAFFFBFCFFFFFFFFFEFE
          FEFCFEFCFFFCFFDAB5A39A6939966238A169339563309665369A69399A653396
          68349967389E6638996733996733996733996733996733996733996733996733
          9968349C65359A69309C6431A9826AFFFFFCFFFFFEFFFEFFFAFFFEFFFFFFFDFE
          FFFFFEF9B49069996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFD6C2AD99
          6733996733996733F1EBE4FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFAD855C996733996733C2A485FFFFFFFF
          FFFFFFFFFFFFFFFFA07141C9AE92D6C2ADFFFFFFFFFFFFFFFFFFA77B4E996733
          996733A77B4E996733996733996733E4D6C9FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFA77B4E996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0714199
          6733996733EBE1D6FFFFFFFFFFFFFFFFFFFFFFFFA07141996733996733EBE1D6
          FFFFFFFFFFFFA77B4E996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFCFB8
          A0996733996733996733F8F5F1FFFFFFAD855C996733996733B49069FFFFFFFF
          FFFFFFFFFFFFFFFFF8F5F1A07141996733996733C9AE92FFFFFFFFFFFFA77B4E
          996733996733B49069FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE49967339967
          33996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFBFFFFFFFFFCFFFEFFFFFFFFFCFEFCFFFEFFA9826A
          99673399673399673397663297663299673399673399673399662E9D68359B63
          369E6638956330996834A16532A965368F6231936643AC8265BE9B8DA2795694
          6A30AA7C5DAC82659864329B692D9A6930946A30A47A5BA47354916534B78869
          B69B81A47A5B9F653E8F6231926834A16A38A165329563309967339967339967
          339967339967339967339967339967339866319C6535996B339D652EA9826AFF
          FFFCFFFFFEFFFEFFFBFFFFFFFFFFFBFCFFFFFFFCCFB8A0996733996733996733
          C2A485FFFFFFFFFFFFDDCCBCA07141996733996733996733F1EBE4FFFFFFFFFF
          FFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFA77B4E99673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          CFB8A0996733996733996733CFB8A0FFFFFFFFFFFFC9AE929967339967339967
          33D6C2ADFFFFFFFFFFFFA77B4E996733996733D6C2ADBB9A77996733996733A0
          7141EBE1D6FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733996733D6C2AD
          FFFFFFFFFFFFFFFFFFFFFFFFBB9A77996733996733AD855CEBE1D6FFFFFFF8F5
          F1BB9A77996733996733A07141FFFFFFFFFFFFFFFFFFA77B4E99673399673399
          6733C2A485FFFFFFFFFFFFDDCCBC996733996733996733AD855CFFFFFFFFFFFF
          D6C2AD996733996733996733BB9A77F8F5F1FFFFFFEBE1D6AD855C9967339967
          33996733F1EBE4FFFFFFFFFFFFA77B4E996733996733996733D6C2ADFFFFFFFF
          FFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFEFCFCFAFEFFFFFF
          FCFEFDFFFFFEFEFDFFFEFFFEFFA4806699673399673399673397663297663299
          67339967339967339A65339967389965359E6638A16933986031936643A48066
          C7B5B3F7DFD4C3A38B996C45A1693399682A9165349665399A69399864329D65
          2E9B692D99673897663D936531986541A3734BCFB8A0EADCDDD1ACA4A3734B99
          682A9B692D9E6638996733996733996733996733996733996733996733996733
          9866319E66389668319C6633A57A65FFFFFEFDFFFFFFFDFFFAFFFEFFFFFFFCFE
          FFFFFFFCF8F5F1A0714199673399673399673399673399673399673399673399
          6733996733996733F1EBE4FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFF8F5F1A77B4E99673399673399673399
          6733996733996733996733996733A77B4EF8F5F1FFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFAD855C996733996733A77B4EF1EBE4FFFFFFFFFFFFFFFF
          FFA77B4E996733996733996733996733996733996733D6C2ADFFFFFFEBE1D699
          6733996733996733996733996733996733996733996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFA77B4E9967339967339967339967339967339967339967339967
          33996733996733DDCCBCFFFFFFFFFFFFFFFFFFAD855C99673399673399673399
          6733996733996733996733996733996733C9AE92FFFFFFFFFFFFFFFFFFA77B4E
          996733996733996733996733996733996733D6C2ADC2A4859967339967339967
          33996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFBFFFFFFFFFCFEFDFFFFFFFFFDFFFEFFFCFEA9826A
          9967339967339967339967339967339967339967339967339967339668349A69
          398F62319A5F3DAC8265DDCCBCFEFFF6E5D5CD9E775D94683C94682D9D68359E
          663894682D99682A93632D9F653EA16532A16933986432966834966831986031
          8C63379C623FAF8872FEF1E7FBFFF9C8B6A7A473549E63319967339967339967
          339967339967339967339967339967339967339E66389668319A6533AF8872FF
          FFFFFDFFFFFFFEFFFDFFFEFAFAFAFFFEFFFEFAF6FFFFFFE4D6C9996733996733
          996733996733996733996733AD855CA77B4E996733996733F1EBE4FFFFFFFFFF
          FFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFA77B4E99673399
          6733CFB8A0FFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          FFFFFFEBE1D6A07141996733996733996733996733996733996733996733E4D6
          C9FFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFF8F5F1AD855C99
          6733996733A77B4EF8F5F1FFFFFFFFFFFFA77B4E996733996733AD855C996733
          996733996733B49069FFFFFFFFFFFFD6C2AD9967339967339967339967339967
          33996733996733C2A485FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733AD
          855C996733996733996733996733996733996733CFB8A0FFFFFFFFFFFFFFFFFF
          FFFFFFF1EBE4AD855C996733996733996733996733996733996733996733C2A4
          85FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733996733AD855C99673399673399
          6733B49069C2A485996733996733996733996733996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFF8FCFDFFFF
          FCFFFEFFFFFFFFFDFFFEFFFEFFB5917597663299673399673399673399673399
          6733996733986631946A309D68329D632E976F49D6C2ADFFFFF9FFFEFEDDD6D6
          A071419E63319D68359B692DA063388E603C946A30A165329F6C319A5F3D9E66
          3895623599673894682D99662EA16532996733A169339C6535A57A65F6EAE6F6
          FEFFFFFFFFBA9F92996733996733996733996733996733996733996733996733
          9766329A6339966834996430C7A193FDFFFFF8FDFEFFFEFFFDFFFEFFFEFFFEFD
          FFFFFFFCFFFFFFFFFFFFF1EBE4C2A485996733996733996733C9AE92F8F5F1A7
          7B4E996733996733F1EBE4FFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFF
          FFFFFFFFFFFFFFFFFFA77B4E996733996733CFB8A0FFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFF8F5F1CFB8A0A0714199
          6733996733996733C9AE92F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFFFFFFFF1EBE4A77B4E996733996733AD855CFFFFFFFFFF
          FFA77B4E996733996733EBE1D6B49069996733996733C2A485FFFFFFFFFFFFFF
          FFFFEBE1D6C2A485996733996733996733B49069DDCCBCFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFA77B4E996733996733E4D6C9D6C2ADAD855C996733996733AD85
          5CDDCCBCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFB8A0AD855C99
          6733996733996733C2A485E4D6C9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E
          996733996733EBE1D6B49069996733996733C2A485C2A4859967339967339967
          33996733996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFDFFFFFFFFFDFFFFFDFFFEFFFFFEFFFFFCFFFEFBB8ABA9
          9D68329968349165349668349968349A65339A65339A65339668319E66389B7B
          66E6E3E3FFFAFFFFFEF2FEF1E7A3734B99673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          9268349E6331966831976632B48C71FFFEF9FDFEFFFDFFFED5CAC7A06C44A168
          2E996834A165329D653193653196683496683498663C9B692D946A30D9BDB7FF
          F9FFFBFFFFFFFEFDFAFFFEFDFFFFFCFEFFFBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFF1EBE4996733996733996733F1EBE4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFEFFFEFEFEFDFF
          FFFDFFFEFFFFFEFFFFFCFFFFFCDDD6D698663C98632D99673396653699683499
          64309965359C6633996738A27956FEF1E7F9FEFCFFFDFFFEFEFABA9F92966238
          9967339967339967339967339967339967339967339967339967339967339967
          33996733996733996733996733996733966536A16A3898663196653192633FE8
          D6CCFDFEFFFDFFFEFFFCF8F5D9C8976F499668349B63369D683599683493632D
          9967339A693999662E936235F1E5DAFDFCFFFEFCFCFFFFFEFFFFFEFFFDFDFFFD
          FFFAFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1EBE49967339967
          33996733F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFEFEFDFFFFFDFFFFFDFFFEFEFFFDFFFFFCFFFEF9
          9B7357A169339F6C319965359665319C663397663297663293694CF0E0DAFDFF
          FEFAFFFEFFFDFDF6FEFF9B735799653599673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          99673899662E9C66339D6835976632B99B86FEFDFFFFFFFEFFFFFCFFFCFFD9C9
          BE8C63379A693996653693632D9D6832996430966831A16933A47A5BFFFFFCF9
          FCFFFFFDFFFFFFFCFFFDFDFFFCFAFFFEFFFFFCFEFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFB49069996733996733CFB8A0FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFA77B4E996733996733D6C2ADFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFD6C2ADA07141996733F1EBE4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFDFDFFFFFFFFFF
          FFFCFEFEFBFFFEFDFFFEFEFFFDFEFFFDBA9F929D68359F632896653699683499
          662E9A69398F6231C8B6A7FBFFFFFBFCFFFFFDFEFFFFFCF9FFFF915E34946A30
          9967339967339967339967339967339967339967339967339967339967339967
          339967339967339967339967339967339B633694682D9B63369C65359D652EAC
          8265FFFCFFFCFEFCFDFDF9F3F9FFFDFFFEAE96789662389863349563309D6832
          A16A3899682A9A6339CBAB9FFBFFFAF9FFFFFFFEFFFFFFFCFFFFFEFFFDFDFFFF
          FFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB490
          69996733996733CFB8A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA77B4E996733
          996733D6C2ADFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F5
          F1C2A485F1EBE4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFEFCFCFFFFFFFDFDFDFDFFFFFCFEFEFDFFFFFCFEFCFDFFFE
          F1E5DA8E603CA1693399653599683499662E8F6231A27956FFFFFCFAFEFFFFFE
          FFFFFEFFFFFEF9F7FFF8A16A3898663199673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          9E66389A69309C65359E6638A1682EAC8265FEFDFFFFFFFEFEFFFDFFFFFFF8FC
          FDF1E5DA98663C9E63319968349A6533976632A1693393694CFEECE6FDFFFFFB
          FFFEFBFFFFFFFCFAF9FEFCFBFFFEFCFEFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFCFC
          FCFFFFFFFFFFFFFAFCFCFDFFFFFEFEFEFCFDFBB3937E9662389C64319866319F
          6C31936235C19C82F9FCFFFFFEFFFFFFFCFBFFFFFAFFFEF7FFF8A3734BA16532
          9967339967339967339967339967339967339967339967339967339967339967
          3399673399673399673399673399673399673899662E9C66339D6835976632B9
          9B86FDFCFFFFFFFEFDFFFEFFFFF9FDFFFFFFFFFCA279569D632E966834996535
          966834915E34BDA090FFFEFFFFFFFEFDFDF9F9FFFFFFFFFEFBFFFFFBFFFFFBFF
          FFFAFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFEFCFCFFFFFFFFFFFF
          FFFFFCF6EAE6996D539C64319D683299662E966539C9A898FCFEFFFFFCFDFFFF
          FEF5FDFCFDFEFFF6FDF6BDA090A16A3899673399673399673399673399673399
          6733996733996733996733996733996733996733996733996733996733996733
          936235A1693395633096653192633FE3D1C6FBFCFFFDFFFEFCFDFBFFFEFFF8FD
          FEFFFEFBB48C719A63399766329864329965359B7357F6F0E7FDFFFFFFFCFAFF
          FFFEF3F8FBFFFFFFFFFEFFF6F9F9FBFFFFFBFFFEFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFDFFFFFDFDFDFFFF
          FFFFFDFDFFFFFFFFFFFFFFFEFFFFFDFFFBFFFAFDFCFFC9A898A169339D68329A
          6930966539E3CBC1FAFFFEFFFDFFFAFEFFFBFFFEFFF9FFFFFFFFF8EEF49F7249
          9967339967339967339967339967339967339967339967339967339967339967
          339967339967339967339967339967339668349E63319A6930996834B48C71FE
          FAF6FDFEFFFDFFFEFFFFFFFBFCFFF8FDFEFFFFF9C09F8D97663D99662EA16A38
          9B6336D6C2ADFDFDFDFBFFFFFFFFFCFFFDFDFDFEFFF8FCFDFFFCFFFFFEFFFBFF
          FFFAFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFF9F6FEFFFFFDFFAF88729D65319A693090653FCAA38DFDFFFEFFFFFEFDFF
          FEFEFFF6FFFFFCF6FCFFFFFCFDE6D9D2A06C449A63399562359D683598632D9D
          68359C66339665319B692D9A6930966831966834966834966834966834966531
          946A30A1682E9E6638A57A65FCEDECFAF9FFFAFEFFFEFFF6FFFDFFFFFFFEF4FF
          FFFFFFFCB48C71A063389E633194682DA29593FFFFFCFFFFFEFCFEFCFDFFFFFD
          FFFFFEFDFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFDFCFFFAFEFFFEF1E7A47A5B9E
          6331996738B59175FBFEFFF9FCFFFFFFF9FBFFFFF8FDFEFFFFF9FFFEFFFFFCFE
          ECD6C49B73579A6339A1682E9B692D94682D9665369C623F9665369766329965
          359766329964309D65319D652EA16933A96536915E349D836BF6F0E7FDFFFEFB
          FFFFFFFFFFFFFEFDFFFCFDFBFCFFFAFEFFFEFFF68F765699662EA169339E775D
          FFFFFCFFFFFCFCFBFBFFFFFEFCFEFEFDFFFFFCFCFCFFFEFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFEFCFAFCFAFEFFF4FCFFFEF1E7AA7C5D9A6339996C45EDEFF7FFFFF9FEFC
          FCFFFFFEFBFFFFF6FCFFFFFFFCFEFDFFFAFFFEF8F5F1B89F8C93694C96653998
          64329C66339C66339665399562359E66389D68359D6835996738956235966539
          996D53CFB5AAFFFFFEF9FFFFFDFFFEFFFCF8FFFFFFF6FCFFFFFEFFF6F9FFF6FE
          FFD5C9B79268349F6C31A47A5BFCEDECFFFFFEFCFBFBFFFFFEFDFFFEFAFCFCFD
          FFFFFFFCFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFAFEFDFFFAFEFFF6F9F9FFFFFCFE
          F1E79B7B66966238B89F8CFFFFFCFFFEFFFAFCFCFEFFFDFFFFFEFBFFFFFEFEFE
          F4FFFFF6F9F9FFFFFFFCEDECC3A99AAC826594683C9365319D68359563309D68
          359C6633936235996C45B48C71DAB5A3FFFFFCFAFCFCFBFEFFFFFEFFFFFCFEFF
          FEFFFCFAFCF9FFFFFBFFF9FDFEFFFFFEFFA9826A9E6331A27956F2ECE7FDFFFF
          FCFEFCFFFFFEFDFFFEF9FEFCFDFFFFFDFDFDFFFFFFFFFEFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFBFFFFF6F9F9FFFFFEFDFFFFFBFFFFFEECE6A4806697663DEBD8CBFFFC
          FFF9FCFFFFFFFEFFFFF9FDFDFDFBFFFFFFFFFEFFFDFEFFFDFEFDFFFEF9FEFCFB
          FFF9FFFEF2E3CBC1DDCCBCD9C9BEDDCCBCD9C9BEEADCD5FCFAFCFFFCFFF6F9FF
          F5FDFCFBFFFFFDFEFFFDFCFFFDFDFDFFFFFFFFFEFFFDFCFFFAFFF5FFFFFED4AA
          9C9A5F3DB3937EF3EDECFBFFFFFDFFFFFDFFFFFCFEFEFAFCFCFDFFFFFDFFFFFD
          FDFDFFFFFFFCFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFFFFFCFBFFF9FFFFFFFBFCFFFF
          FEFFFFFEFDFEFEFEC3A38B8A6949E5D5CDFFFEFFFBFEFFF6F9FFFFFFF9FEFFFD
          FFFCFEFFFDFFFFFFFFF7FDFDF4FFFFF4FFFFFAFEFFFFFAFFFFFFFFFFFFFEFFFF
          FCFFFFFCFFFEF9FFFFFCFEFEFEFDFFFFFFFFF9FFFEFFFFFAFFFFFEFFFEFEFAFE
          FEFAF9FEFCFBFEFFFFFFF9CFB5AA93694CC9A898FFFDFFFBFEFFFCFEFFFFFDFD
          FDFFFFFDFFFFFDFFFFFDFDFDFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFFFEFAF6FFFFFCFDFFFFFCFEFFFFFCFDFFFFFFFAFEFFFFFDFDEADCD5A587
          6CE6D9D2FCFEFEFFFEFFF9FCFFFFFFF9FCFEFFFBFFFFF8FDFEFEFDFFFFFAFFFF
          FEFFFCFDFBFCFEFCFBFFFFFAFEFFF8FDFEFCFEFFFFFFFFFFFFFEFFFFFEFDFDF9
          FFFFFCFFFDFDFFFEFEFDFCFFFFFFFEFFFFFCFDFDF9FFFFFCC7B5B39B7B66F1E5
          DAFAFEFFFFFFFFFFFFFEFEFDFFFFFFFFFEFDFFFCFCFCFFFCFEFFFFFFFFFFFFFF
          FFFFF6F9F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FEFCFFFDFFFFFAFFFFFEFEFBFFFFFB
          FFFFFDFFFFFFFFFCFFFCFFFFFAFFFFFEFFC8B6A7C8B6A7FEFFFDFDFFFFF6FEFF
          F9FEFCFEFEFAFFFEFEFFFFFEFFFFFFF9FEFCFFFFFFFFFEFFFFFFFCFFFFFCFEFF
          FDFDFFFFFCFEFFFCFEFEFDFFFFFFFFFFFBFCFFFDFFFEFBFFF9F8FEFBF6FEFFFF
          FCFFFCEDECC3A99AE3CBC1FFFEFDFCFBFBFBFFFFF4FFFDFEFFF6FFFFF9FDFEFF
          FFFEFFFFFEFFFFFEFFFFFEFFFCFBFBFFFFFFFFFFFFFDFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFFFFFFFEFE
          FEFFFFFFFFFDFDDDD6D6E4DBDCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFEFEFFFFFFF3EDECDDD6D6DDD6D6FFFEFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFAFCFCFFFFFFFFFFFFFEFCFCFFFFFFFFFBFCFFFCFEF3EDEC
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFFFFFFFFFDFDF4F2F2FF
          FCFDFFFDFEFFFDFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFCFCFEFE
          FEFFFFFFFFFFFFFEFCFCFFFEFFFFFBFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FDFFFFFAFCFCFCFCFCFFFFFFFAFAFAFFFFFFFFFFFFFFFEFEFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFFFFFFFEFCFCFFFFFFFFFDFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFDFFFFFDFFFFFFFFFFFDFDFDFE
          FEFEFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFBFFFFFFFFFF
          FFFCFBFBFFFFFFFFFFFFFFFFFFFEFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FAFCFCFDFFFFFDFFFFFCFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFEFEFEFCFBFBFEFEFEFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFCFCFCFFFFFFFFFFFFFD
          FDFDFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFF
          FFFFFFFFFEFEFEFFFFFFFFFFFFFCFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFEFFFFFFFFFFFFFFFFFFFDFDFDFEFEFEFFFFFFFEFEFEFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFEFEFDFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFFFFFFFFFEFEFFFDFDFFFFFFFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000}
      end
      object pageBut: TQRWebButton
        Left = 663
        Top = 118
        Width = 57
        Height = 33
        Size.Values = (
          87.312500000000000000
          1754.187500000000000000
          312.208333333333300000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Page &#x25B7;'
        Color = 15527148
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#ECECEC'
        CaptionIsHtml = True
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSilver
        DrawType = standard
        UseHTMLButton = False
        WebStatusLabel = 'msgLabel'
        WebStatusMessage = 'Jump to page'
        ButtonAction = Null
        Text = ''
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object pageInp: TQRWebInput
        Left = 726
        Top = 119
        Width = 53
        Height = 32
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          84.666666666666670000
          1920.875000000000000000
          314.854166666666700000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
      end
      object QRWebPageSelect1: TQRWebPageSelect
        Left = 845
        Top = 119
        Width = 109
        Height = 33
        Size.Values = (
          87.312500000000000000
          2235.729166666667000000
          314.854166666666700000
          288.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        TargetFrame = 'repFrame1'
        PageButton = 'pageBut'
        PageInput = 'pageInp'
        WebPageLabel = 'pagelabel'
      end
    end
  end
end
