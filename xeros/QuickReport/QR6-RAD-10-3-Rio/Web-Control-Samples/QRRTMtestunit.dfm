object RTMTestrep: TRTMTestrep
  Left = 0
  Top = 0
  Caption = 'RTMTestrep'
  ClientHeight = 724
  ClientWidth = 1270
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
    Left = 0
    Top = 0
    Width = 1123
    Height = 794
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
    Page.Orientation = poLandscape
    Page.PaperSize = Custom
    Page.Continuous = False
    Page.Values = (
      20.000000000000000000
      2100.000000000000000000
      20.000000000000000000
      2970.000000000000000000
      20.000000000000000000
      20.000000000000000000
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
      Left = 8
      Top = 8
      Width = 1108
      Height = 728
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        1926.166666666667000000
        2931.583333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRReportFrame1: TQRReportFrame
        Left = 9
        Top = 92
        Width = 923
        Height = 800
        Size.Values = (
          2116.666666666667000000
          23.812500000000000000
          243.416666666666700000
          2442.104166666667000000)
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
      object QRWebLabel1: TQRWebLabel
        Left = 9
        Top = 7
        Width = 357
        Height = 39
        Size.Values = (
          103.187500000000000000
          23.812500000000000000
          18.520833333333330000
          944.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'QuickReport 6 Dynamic Report Demonstration'
        Color = 15842896
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#50BEF1'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 12
      end
      object QRWebButton1: TQRWebButton
        Left = 394
        Top = 7
        Width = 132
        Height = 39
        Size.Values = (
          103.187500000000000000
          1042.458333333333000000
          18.520833333333330000
          349.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Create Demo Report'
        Color = 14737632
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#E0E0E0'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSkyBlue
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'QRReportFrame1'
        WebInputName = 'Inp1'
        ButtonAction = post
        Text = ''
        RequestURL = 'cgi-bin/QRRTMConsapp.exe'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object Inp1: TQRWebInput
        Left = 573
        Top = 7
        Width = 121
        Height = 39
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          103.187500000000000000
          1516.062500000000000000
          18.520833333333330000
          320.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        InitialValue = 'Comment ?'
      end
      object QRWebButton2: TQRWebButton
        Left = 713
        Top = 7
        Width = 159
        Height = 39
        Size.Values = (
          103.187500000000000000
          1886.479166666667000000
          18.520833333333330000
          420.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Create Customer Report'
        Color = 14737632
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#E0E0E0'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FlashColor = clSkyBlue
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'QRReportFrame1'
        WebInputName = 'Inp1'
        ButtonAction = post
        Text = ''
        RequestURL = 'cgi-bin/QRRTMConsDataApp.exe'
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object firstButton: TQRWebButton
        Left = 9
        Top = 53
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          23.812500000000000000
          140.229166666666700000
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
        DisplayControl = 'QRReportFrame1'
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
      object lastButton: TQRWebButton
        Left = 201
        Top = 53
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          531.812500000000000000
          140.229166666666700000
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
        DisplayControl = 'QRReportFrame1'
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
      object prevButton: TQRWebButton
        Left = 73
        Top = 53
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          193.145833333333300000
          140.229166666666700000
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
        DisplayControl = 'QRReportFrame1'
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
      object nextButton: TQRWebButton
        Left = 137
        Top = 53
        Width = 58
        Height = 33
        Size.Values = (
          87.312500000000000000
          362.479166666666700000
          140.229166666666700000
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
        DisplayControl = 'QRReportFrame1'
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
      object pagelabel: TQRWebLabel
        Left = 281
        Top = 53
        Width = 100
        Height = 33
        Size.Values = (
          87.312500000000000000
          743.479166666666700000
          140.229166666666700000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = '0'
        Color = clWhite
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
    end
  end
end
