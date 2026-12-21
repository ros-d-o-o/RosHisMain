object frmHIToseba_nalepka: TfrmHIToseba_nalepka
  Left = 0
  Top = 0
  Caption = 'HIT Oseba - Nalepka'
  ClientHeight = 388
  ClientWidth = 505
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object qrNalepka: TQuickRep
    Left = 6
    Top = 0
    Width = 321
    Height = 321
    ShowingPreview = False
    BeforePrint = qrNalepkaBeforePrint
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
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
    Page.Orientation = poLandscape
    Page.PaperSize = Custom
    Page.Continuous = False
    Page.Values = (
      10.000000000000000000
      849.312499999999900000
      10.000000000000000000
      849.312499999999900000
      10.000000000000000000
      10.000000000000000000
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
    object PageHeaderBand1: TQRBand
      Left = 4
      Top = 4
      Width = 313
      Height = 280
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        740.833333333333300000
        828.145833333333300000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object Lnaziv: TQRLabel
        Left = 2
        Top = 9
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          23.812500000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Lnaziv'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object Lime: TQRLabel
        Left = 2
        Top = 27
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          71.437500000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Lnaziv'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object Soba: TQRLabel
        Left = 2
        Top = 53
        Width = 51
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          140.229166666666700000
          134.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = #352'T.SOBE:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Storitev: TQRLabel
        Left = 2
        Top = 73
        Width = 59
        Height = 18
        Size.Values = (
          47.625000000000000000
          5.291666666666667000
          193.145833333333300000
          156.104166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'STORITEV:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Veljavnost: TQRLabel
        Left = 2
        Top = 93
        Width = 67
        Height = 18
        Size.Values = (
          47.625000000000000000
          5.291666666666667000
          246.062500000000000000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 'VELJAVNOST:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object lSoba: TQRLabel
        Left = 69
        Top = 51
        Width = 64
        Height = 17
        Size.Values = (
          44.979166666666670000
          182.562500000000000000
          134.937500000000000000
          169.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = #352'T.SOBE:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object lStoritev: TQRLabel
        Left = 69
        Top = 71
        Width = 74
        Height = 17
        Size.Values = (
          44.979166666666670000
          182.562500000000000000
          187.854166666666700000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'STORITEV:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object lVeljavnost: TQRLabel
        Left = 69
        Top = 91
        Width = 216
        Height = 17
        Size.Values = (
          44.979166666666670000
          182.562500000000000000
          240.770833333333300000
          571.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = '01.05.2004 - 31.05.2004'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel1: TQRLabel
        Left = 242
        Top = 74
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          640.291666666666800000
          195.791666666666700000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = ' '
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 149
        Top = 130
        Width = 136
        Height = 17
        Size.Values = (
          44.979166666666670000
          394.229166666666700000
          343.958333333333300000
          359.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'On-line hotel reservations '
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRLabel3: TQRLabel
        Left = 149
        Top = 147
        Width = 139
        Height = 17
        Size.Values = (
          44.979166666666670000
          394.229166666666700000
          388.937500000000000000
          367.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '(discount from 5% to 30%)'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRLabel4: TQRLabel
        Left = 218
        Top = 51
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          576.791666666666700000
          134.937500000000000000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'www.hit.si'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Barkoda: TpsQrBarcode
        Left = -11
        Top = 116
        Width = 161
        Height = 71
        Size.Values = (
          187.854166666666700000
          -29.104166666666670000
          306.916666666666700000
          425.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        CaptionHuman.Visible = True
        CaptionHuman.Font.Charset = DEFAULT_CHARSET
        CaptionHuman.Font.Color = clWindowText
        CaptionHuman.Font.Height = -13
        CaptionHuman.Font.Name = 'Arial'
        CaptionHuman.Font.Style = []
        CaptionHuman.AutoSize = True
        CaptionHuman.Alignment = taLeftJustify
        CaptionHuman.AutoCaption = False
        CaptionHuman.MaxHeight = 25
        CaptionHuman.ParentFont = False
        CaptionHuman.LineSpacing = 0
        CaptionHuman.BgColor = clNone
        CaptionBottom.Visible = True
        CaptionBottom.Font.Charset = DEFAULT_CHARSET
        CaptionBottom.Font.Color = clWindowText
        CaptionBottom.Font.Height = -13
        CaptionBottom.Font.Name = 'Arial'
        CaptionBottom.Font.Style = []
        CaptionBottom.AutoSize = True
        CaptionBottom.Alignment = taLeftJustify
        CaptionBottom.AutoCaption = False
        CaptionBottom.MaxHeight = 25
        CaptionBottom.ParentFont = False
        CaptionBottom.LineSpacing = 0
        CaptionBottom.BgColor = clNone
        CaptionUpper.Visible = True
        CaptionUpper.Font.Charset = DEFAULT_CHARSET
        CaptionUpper.Font.Color = clWindowText
        CaptionUpper.Font.Height = -13
        CaptionUpper.Font.Name = 'Arial'
        CaptionUpper.Font.Style = []
        CaptionUpper.AutoSize = True
        CaptionUpper.Alignment = taLeftJustify
        CaptionUpper.AutoCaption = False
        CaptionUpper.MaxHeight = 25
        CaptionUpper.ParentFont = False
        CaptionUpper.LineSpacing = 0
        CaptionUpper.BgColor = clNone
        LinesColor = clBlack
        BarcodeSymbology = bc25Interleaved
        Barcode = '00000000032465'
        Options = [boTransparent, boStartStopLines, boAddOnUp, boEnableEditor, boAutoSize, boAutoHint, boAutoCheckDigit, boEditorAfterCreate]
        BackgroundColor = clWhite
        Angle = 0
        ErrorInfo.Mode = emDrawErrorString
      end
      object QRLabel5: TQRLabel
        Left = 177
        Top = 163
        Width = 19
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          468.312500000000000000
          431.270833333333300000
          50.270833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '???'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRLabel6: TQRLabel
        Left = 207
        Top = 163
        Width = 19
        Height = 17
        Enabled = False
        Size.Values = (
          44.979166666666670000
          547.687500000000000000
          431.270833333333300000
          50.270833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '???'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 7
      end
    end
  end
end
