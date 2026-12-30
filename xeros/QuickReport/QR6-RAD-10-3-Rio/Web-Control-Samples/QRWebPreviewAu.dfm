object WebPreviewfrmA: TWebPreviewfrmA
  Left = 0
  Top = 0
  VertScrollBar.ButtonSize = 5
  VertScrollBar.Color = clActiveCaption
  VertScrollBar.ParentColor = False
  VertScrollBar.Size = 400
  VertScrollBar.ThumbSize = 10
  Caption = 'WebPreviewfrmA'
  ClientHeight = 826
  ClientWidth = 1206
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
    Top = 8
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
      20.000000000000000000
      4200.000000000000000000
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
      Left = 15
      Top = 0
      Width = 1108
      Height = 900
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        2381.250000000000000000
        2931.583333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object repFrame: TQRReportFrame
        Left = 226
        Top = 112
        Width = 819
        Height = 800
        Size.Values = (
          2116.666666666667000000
          597.958333333333300000
          296.333333333333300000
          2166.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        RoundedCorners = True
        UseShadow = False
        CornerRadius = 8
        MinimumWidth = 600
        MinimumHeight = 0
        RequestURL = 'custxcountry-cont.html'
        AutoLoad = True
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSkyBlue
        BorderWidth = b_thin
        BorderPixelWidth = 2
        FrameMode = asNormal
        Color = clWhite
      end
      object indexFrame: TQRReportFrame
        Left = 3
        Top = 112
        Width = 200
        Height = 800
        Size.Values = (
          2116.666666666667000000
          7.937500000000000000
          296.333333333333300000
          529.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        RoundedCorners = True
        UseShadow = False
        CornerRadius = 8
        MinimumWidth = 180
        MinimumHeight = 200
        ContentFrame = 'repFrame'
        AutoLoad = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSkyBlue
        BorderWidth = b_thin
        BorderPixelWidth = 2
        FrameMode = asNormal
        Color = clWhite
      end
      object indexCountry: TQRWebButton
        Left = 112
        Top = 51
        Width = 103
        Height = 37
        Size.Values = (
          97.895833333333330000
          296.333333333333300000
          134.937500000000000000
          272.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        Caption = 'Country Index'
        Color = 14399612
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#7CB8DB'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSkyBlue
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = True
        UseShadow = False
        CornerRadius = 8
        ClickScript.Strings = (
          '// added from clickScript property'
          'makeIndex("repFrame", "indexFrame", "QRExpr1", true);')
        FlashColor = clAqua
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'indexFrame'
        WebStatusLabel = 'msglabel'
        WebStatusMessage = 'Index by Country'
        ButtonAction = Null
        Text = ''
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object splitH: TQRWebSplitter
        Left = 211
        Top = 108
        Width = 8
        Height = 812
        Size.Values = (
          2148.416666666667000000
          558.270833333333300000
          285.750000000000000000
          21.166666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = 16757845
        Pen.Color = 16757845
        Shape = qrsRectangle
        VertAdjust = 0
        PositionMax = 0
        PositionMin = 0
        WebCursor = e_resize
        BorderStyle = b_solid
        BorderColor = clMoneyGreen
        BorderWidth = b_thin
        BorderPixelWidth = 1
        ActionMode = drag
        LeftFrame = 'indexFrame'
        RightFrame = 'repFrame'
        Text = ''
        QRWebColor = '#55B4FF'
        FlashColor = clSkyBlue
        WebStatusLabel = 'msglabel'
        InitialState = isOpen
        Direction = LeftRight
        Alignment = taLeftJustify
      end
      object msglabel: TQRWebLabel
        Left = 244
        Top = 51
        Width = 150
        Height = 37
        Size.Values = (
          97.895833333333330000
          645.583333333333300000
          134.937500000000000000
          396.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = ''
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#FFFFFF'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSkyBlue
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = True
        UseShadow = False
        CornerRadius = 8
        FontSize = 11
      end
      object custIndButton: TQRWebButton
        Left = 3
        Top = 51
        Width = 103
        Height = 37
        Size.Values = (
          97.895833333333330000
          7.937500000000000000
          134.937500000000000000
          272.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Customer Index'
        Color = 14399612
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlCenter
        QRWebColor = '#7CB8DB'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_solid
        BorderColor = clSkyBlue
        BorderWidth = b_thin
        BorderPixelWidth = 1
        RoundedCorners = True
        UseShadow = False
        CornerRadius = 8
        ClickScript.Strings = (
          '// added from clickScript property'
          'makeIndex("repFrame", "indexFrame", "QRDBText1", true);')
        FlashColor = clAqua
        DrawType = standard
        UseHTMLButton = False
        DisplayControl = 'indexFrame'
        WebStatusLabel = 'msglabel'
        WebStatusMessage = 'Index by Customer'
        ButtonAction = Null
        Text = ''
        ReportWindowLeft = 0
        ReportWindowTop = 0
        ReportWindowWidth = 0
        ReportWindowHeight = 0
        FontSize = 10
      end
      object QRWebLabel1: TQRWebLabel
        Left = 3
        Top = 94
        Width = 1042
        Height = 17
        Size.Values = (
          44.979166666666670000
          7.937500000000000000
          248.708333333333300000
          2756.958333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = ''
        Color = 16757845
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#55B4FF'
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
      object QRWebIndex1: TQRWebIndex
        Left = 1005
        Top = 26
        Width = 92
        Height = 39
        Size.Values = (
          103.187500000000000000
          2659.062500000000000000
          68.791666666666670000
          243.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ContentFrame = 'repFrame'
        IndexFrame = 'indexFrame'
        IndexButton = 'indexCountry'
        IndexControl = 'QRExpr1'
      end
      object QRWebIndex2: TQRWebIndex
        Left = 1005
        Top = 49
        Width = 92
        Height = 39
        Size.Values = (
          103.187500000000000000
          2659.062500000000000000
          129.645833333333300000
          243.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ContentFrame = 'repFrame'
        IndexFrame = 'indexFrame'
        IndexButton = 'custIndButton'
        IndexControl = 'QRDBText1'
      end
      object QRWebLabel2: TQRWebLabel
        Left = 243
        Top = 4
        Width = 523
        Height = 33
        Size.Values = (
          87.312500000000000000
          642.937500000000000000
          10.583333333333330000
          1383.770833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'QuickReport 6 Index Demonstration'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -21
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
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 16
      end
      object QRWebLabel3: TQRWebLabel
        Left = 422
        Top = 45
        Width = 623
        Height = 25
        Size.Values = (
          66.145833333333330000
          1116.541666666667000000
          119.062500000000000000
          1648.354166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 
          'This report has no pagination by design and was created on contn' +
          'uous paper.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#FFFFFF'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 11
      end
      object QRWebLabel4: TQRWebLabel
        Left = 422
        Top = 68
        Width = 623
        Height = 25
        Size.Values = (
          66.145833333333330000
          1116.541666666667000000
          179.916666666666700000
          1648.354166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'The index gives quick access to the countries and customers.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        QRWebColor = '#FFFFFF'
        CaptionIsHtml = False
        WebCursor = default
        BorderStyle = b_none
        BorderColor = clBlack
        BorderWidth = b_thin
        BorderPixelWidth = 0
        RoundedCorners = False
        UseShadow = False
        CornerRadius = 0
        FontSize = 11
      end
    end
  end
end
