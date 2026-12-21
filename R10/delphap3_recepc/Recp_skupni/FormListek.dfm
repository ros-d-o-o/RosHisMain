object frmListek: TfrmListek
  Left = 0
  Top = 0
  Caption = 'frmListek'
  ClientHeight = 672
  ClientWidth = 811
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
  object qrListek: TQuickRep
    Left = 0
    Top = 0
    Width = 642
    Height = 661
    ShowingPreview = False
    BeforePrint = qrListekBeforePrint
    DataSet = sqlListek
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
      1749.000000000000000000
      10.000000000000000000
      1698.600000000000000000
      0.000000000000000000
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
    object QRBand1: TQRBand
      Left = 0
      Top = 4
      Width = 638
      Height = 361
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        955.145833333333300000
        1688.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object LNaslov: TQRLabel
        Left = 6
        Top = 52
        Width = 129
        Height = 16
        Size.Values = (
          42.333333333333330000
          15.875000000000000000
          137.583333333333300000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Hotel&Casino Perla'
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
        Left = 6
        Top = 67
        Width = 21
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          177.270833333333300000
          55.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'No:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object LAI: TQRLabel
        Left = 28
        Top = 67
        Width = 21
        Height = 17
        Size.Values = (
          44.979166666666670000
          74.083333333333330000
          177.270833333333300000
          55.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'No:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 6
        Top = 97
        Width = 18
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          256.645833333333300000
          47.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'In:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 104
        Top = 97
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          275.166666666666700000
          256.645833333333300000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'Out:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 6
        Top = 112
        Width = 88
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          296.333333333333300000
          232.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'Coupon valido:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 6
        Top = 127
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          336.020833333333300000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Caption = 'Coupon:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Opomba2: TQRLabel
        Left = 6
        Top = 164
        Width = 447
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          433.916666666666700000
          1182.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 
          'Valido con iscrizione al club fedelta Privilege direttamente al ' +
          'casino.'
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
      object QRDBText1: TQRDBText
        Left = 150
        Top = 52
        Width = 110
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          137.583333333333300000
          291.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'NAZIV_PAKETA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 28
        Top = 97
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          74.083333333333330000
          256.645833333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'DAT_OD'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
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
        Left = 135
        Top = 97
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          357.187500000000000000
          256.645833333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'DAT_DO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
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
        Left = 104
        Top = 112
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          275.166666666666700000
          296.333333333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'DAT_DO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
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
      object QRDBText5: TQRDBText
        Left = 65
        Top = 127
        Width = 125
        Height = 17
        Size.Values = (
          44.979166666666670000
          171.979166666666700000
          336.020833333333300000
          330.729166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'NAZIV_STORITVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 6
        Top = 142
        Width = 447
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          375.708333333333300000
          1182.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = sqlListek
        DataField = 'OPIS_STORITVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 6
        Top = 82
        Width = 82
        Height = 16
        Size.Values = (
          42.333333333333330000
          15.875000000000000000
          216.958333333333300000
          216.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlListek
        DataField = 'IME_GOSTA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object Barkoda: TpsQrBarcode
        Left = 6
        Top = 200
        Width = 200
        Height = 60
        Size.Values = (
          158.750000000000000000
          15.875000000000000000
          529.166666666666700000
          529.166666666666700000)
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
        BarcodeSymbology = bcCode39Standard
        Barcode = 'PSOFT'
        Options = [boTransparent, boAddOnUp, boEnableEditor, boAutoSize, boAutoHint, boAutoCheckDigit, boEditorAfterCreate]
        BackgroundColor = clWhite
        Angle = 0
        ErrorInfo.Mode = emDrawErrorString
      end
      object Barkoda2: TpsQrBarcode
        Left = 281
        Top = 200
        Width = 200
        Height = 60
        Size.Values = (
          158.750000000000000000
          743.479166666666700000
          529.166666666666700000
          529.166666666666700000)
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
        BarcodeSymbology = bcCode39Standard
        Barcode = 'PSOFT'
        Options = [boTransparent, boAddOnUp, boEnableEditor, boAutoSize, boAutoHint, boAutoCheckDigit, boEditorAfterCreate]
        BackgroundColor = clWhite
        Angle = 0
        ErrorInfo.Mode = emDrawErrorString
      end
      object Barkoda_G: TpsQrBarcode
        Left = 221
        Top = 67
        Width = 161
        Height = 58
        Size.Values = (
          153.458333333333300000
          584.729166666666700000
          177.270833333333300000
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
      object QRLabel6: TQRLabel
        Left = 505
        Top = 223
        Width = 78
        Height = 17
        Size.Values = (
          44.979166666666670000
          1336.145833333333000000
          590.020833333333300000
          206.375000000000000000)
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
      object Opomba3: TQRLabel
        Left = 6
        Top = 180
        Width = 447
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          476.250000000000000000
          1182.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 'Opomba3'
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
    end
  end
  object sqlListek: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select * from ('
      'select ROWNUM as ID,'
      '       GOST.GOST_ID, GOST.NAZIV as IME_GOSTA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2'
      'from ('
      'select PR.PRIJAVA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2'
      'from PREMESTITEV PR, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      'union all'
      'select PR.PRIJAVA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, D.DATUM VELJ' +
        'A,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, DA' +
        'TUM D'
      'where D.DATUM between Trunc(PR.DAT_ZAC) and PR.DAT_KON-1'
      '  and SO.LISTEK = 1'
      '  and CS.VRSTA_STORITVE = SO.VRSTA_STORITVE'
      '  and CS.STORITEV_ID = SO.STORITEV_ID'
      '  and CS.VRSTA_STORITVE in (2,3)'
      '  and PR.CENIK_AI = CS.CENIK_AI'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      'union all'
      'select PR.PRIJAVA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PRD.DAT_ZAC ' +
        'VELJA,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, PR' +
        'EMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC)+1 and PR.DAT_KON'
      '  and PRD.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and SO.LISTEK = 1'
      '  and CS.VRSTA_STORITVE = SO.VRSTA_STORITVE'
      '  and CS.STORITEV_ID = SO.STORITEV_ID'
      '  and CS.VRSTA_STORITVE > 3'
      '  and PR.CENIK_AI = CS.CENIK_AI'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      
        ') L left outer join STORITEV_NAZIVI SNB on L.BIV_VS = SNB.VRSTA_' +
        'STORITVE'
      
        '                                       and L.BIV_ID = SNB.STORIT' +
        'EV_ID'
      
        '                                       and SNB.JEZIKOVNA_SKUPINA' +
        ' = :JS'
      
        '    left outer join STORITEV_NAZIVI SNS on L.STOR_VS = SNS.VRSTA' +
        '_STORITVE'
      
        '                                       and L.STOR_ID = SNS.STORI' +
        'TEV_ID'
      
        '                                       and SNS.JEZIKOVNA_SKUPINA' +
        ' = :JS'
      '    left outer join PRIJAVA on L.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '    left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      ')'
      'where ID = :ID')
    Left = 348
    Top = 19
    ParamData = <
      item
        Name = 'Status'
        ParamType = ptInput
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = '373469'
      end
      item
        Name = 'JS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlListekID: TFloatField
      FieldName = 'ID'
    end
    object sqlListekGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlListekIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlListekBIV_VS: TFloatField
      FieldName = 'BIV_VS'
    end
    object sqlListekBIV_ID: TFloatField
      FieldName = 'BIV_ID'
    end
    object sqlListekNAZIV_PAKETA: TStringField
      FieldName = 'NAZIV_PAKETA'
      Size = 50
    end
    object sqlListekDAT_OD: TDateTimeField
      FieldName = 'DAT_OD'
    end
    object sqlListekDAT_DO: TDateTimeField
      FieldName = 'DAT_DO'
    end
    object sqlListekVELJA: TDateTimeField
      FieldName = 'VELJA'
    end
    object sqlListekSTOR_VS: TFloatField
      FieldName = 'STOR_VS'
    end
    object sqlListekSTOR_ID: TFloatField
      FieldName = 'STOR_ID'
    end
    object sqlListekNAZIV_STORITVE: TStringField
      FieldName = 'NAZIV_STORITVE'
      Size = 50
    end
    object sqlListekOPIS_STORITVE: TStringField
      FieldName = 'OPIS_STORITVE'
      Size = 255
    end
    object sqlListekBC_1: TStringField
      FieldName = 'BC_1'
    end
    object sqlListekBC_2: TStringField
      FieldName = 'BC_2'
    end
  end
  object sqlListek_All: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select ROWNUM as ID,'
      '       GOST.GOST_ID, GOST.NAZIV as IME_GOSTA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2'
      'from ('
      'select PR.PRIJAVA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2'
      'from PREMESTITEV PR, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      'union all'
      'select PR.PRIJAVA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, D.DATUM VELJ' +
        'A,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, DA' +
        'TUM D'
      'where D.DATUM between Trunc(PR.DAT_ZAC) and PR.DAT_KON-1'
      '  and SO.LISTEK = 1'
      '  and CS.VRSTA_STORITVE = SO.VRSTA_STORITVE'
      '  and CS.STORITEV_ID = SO.STORITEV_ID'
      '  and CS.VRSTA_STORITVE in (2,3)'
      '  and PR.CENIK_AI = CS.CENIK_AI'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      'union all'
      'select PR.PRIJAVA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PRD.DAT_ZAC ' +
        'VELJA,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, PR' +
        'EMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC)+1 and PR.DAT_KON'
      '  and PRD.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and SO.LISTEK = 1'
      '  and CS.VRSTA_STORITVE = SO.VRSTA_STORITVE'
      '  and CS.STORITEV_ID = SO.STORITEV_ID'
      '  and CS.VRSTA_STORITVE > 3'
      '  and PR.CENIK_AI = CS.CENIK_AI'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and PR.PRIJAVA_ID = :P_ID'
      
        ') L left outer join STORITEV_NAZIVI SNB on L.BIV_VS = SNB.VRSTA_' +
        'STORITVE'
      
        '                                       and L.BIV_ID = SNB.STORIT' +
        'EV_ID'
      
        '                                       and SNB.JEZIKOVNA_SKUPINA' +
        ' = :JS'
      
        '    left outer join STORITEV_NAZIVI SNS on L.STOR_VS = SNS.VRSTA' +
        '_STORITVE'
      
        '                                       and L.STOR_ID = SNS.STORI' +
        'TEV_ID'
      
        '                                       and SNS.JEZIKOVNA_SKUPINA' +
        ' = :JS'
      '    left outer join PRIJAVA on L.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '    left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID')
    Left = 356
    Top = 97
    ParamData = <
      item
        Name = 'Status'
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
        Value = '373469'
      end
      item
        Name = 'Status'
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
      end
      item
        Name = 'Status'
      end
      item
        Name = 'P_ID'
        DataType = ftInteger
      end
      item
        Name = 'JS'
        DataType = ftInteger
      end
      item
        Name = 'JS'
        DataType = ftInteger
      end>
    object sqlListek_AllID: TFloatField
      FieldName = 'ID'
    end
    object sqlListek_AllGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object StringField1: TStringField
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object FloatField1: TFloatField
      FieldName = 'BIV_VS'
    end
    object FloatField2: TFloatField
      FieldName = 'BIV_ID'
    end
    object StringField2: TStringField
      FieldName = 'NAZIV_PAKETA'
      Size = 50
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DAT_OD'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DAT_DO'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'VELJA'
    end
    object FloatField3: TFloatField
      FieldName = 'STOR_VS'
    end
    object FloatField4: TFloatField
      FieldName = 'STOR_ID'
    end
    object StringField3: TStringField
      FieldName = 'NAZIV_STORITVE'
      Size = 50
    end
    object StringField4: TStringField
      FieldName = 'OPIS_STORITVE'
      Size = 255
    end
    object StringField5: TStringField
      FieldName = 'BC_1'
    end
    object StringField6: TStringField
      FieldName = 'BC_2'
    end
  end
end
