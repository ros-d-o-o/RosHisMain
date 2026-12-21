object QRZasedTipi: TQRZasedTipi
  Left = 8
  Top = 8
  Width = 1007
  Height = 333
  HorzScrollBar.Position = 16
  HorzScrollBar.Range = 1200
  VertScrollBar.Range = 2000
  Caption = 'QuickReport List'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 14
  object QuickReport: TQuickRep
    Left = -16
    Top = 0
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = sqlZasedTipi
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
    Page.Orientation = poLandscape
    Page.PaperSize = A4
    Page.Values = (
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      2970.000000000000000000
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
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrintIfEmpty = False
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PrevInitialZoom = qrZoomToFit
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 121
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Width = 0
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.145833333333300000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 976
        Top = 4
        Width = 71
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2582.333333333333000000
          10.583333333333330000
          187.854166666666700000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran: '
        Transparent = False
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 276
        Top = 26
        Width = 242
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          730.250000000000000000
          68.791666666666670000
          640.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'ZASEDENOST PO TIPIH PROSTOROV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 492
        Top = 26
        Width = 43
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1301.750000000000000000
          68.791666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'od dne : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Datum_od: TQRLabel
        Left = 532
        Top = 26
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1407.583333333333000000
          68.791666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum_od'
        Color = clWhite
        OnPrint = Datum_odPrint
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 64
        Width = 37
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          169.333333333333300000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Obrat : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 48
        Top = 64
        Width = 71
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          169.333333333333300000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
        WordWrap = True
        FontSize = 8
      end
      object lblTip1: TQRLabel
        Left = 68
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          179.916666666666700000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 1'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 3
        Top = 100
        Width = 31
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          7.937500000000000000
          264.583333333333300000
          82.020833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 612
        Top = 26
        Width = 43
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1619.250000000000000000
          68.791666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'do dne : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Datum_do: TQRLabel
        Left = 652
        Top = 26
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1725.083333333333000000
          68.791666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum_do'
        Color = clWhite
        OnPrint = Datum_doPrint
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip2: TQRLabel
        Left = 175
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          463.020833333333300000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 2'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip3: TQRLabel
        Left = 282
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          746.125000000000000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 3'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip4: TQRLabel
        Left = 389
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1029.229166666667000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 4'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip5: TQRLabel
        Left = 496
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 5'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip6: TQRLabel
        Left = 602
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 6'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip7: TQRLabel
        Left = 709
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1875.895833333333000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 7'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblTip8: TQRLabel
        Left = 816
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2159.000000000000000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 8'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 923
        Top = 84
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2442.104166666667000000
          222.250000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Skupaj'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel28: TQRLabel
        Left = 68
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          179.916666666666700000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 175
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          463.020833333333300000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 282
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          746.125000000000000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel25: TQRLabel
        Left = 389
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1029.229166666667000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel26: TQRLabel
        Left = 496
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel29: TQRLabel
        Left = 602
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel30: TQRLabel
        Left = 709
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1875.895833333333000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel31: TQRLabel
        Left = 816
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2159.000000000000000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 923
        Top = 100
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2442.104166666667000000
          264.583333333333300000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      Z     R     P'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 38
      Top = 159
      Width = 1047
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object TIP1: TQRDBText
        Left = 68
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          179.916666666666700000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP1'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP2: TQRDBText
        Left = 175
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          463.020833333333300000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP2'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP3: TQRDBText
        Left = 282
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          746.125000000000000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP3'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP4: TQRDBText
        Left = 389
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1029.229166666667000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP4'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP5: TQRDBText
        Left = 496
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1312.333333333333000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP5'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Datum: TQRDBText
        Left = 3
        Top = 3
        Width = 37
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          7.937500000000000000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'DATUM'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object SKUP: TQRDBText
        Left = 923
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          2442.104166666667000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'SKUPAJ'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP6: TQRDBText
        Left = 602
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1592.791666666667000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP6'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP7: TQRDBText
        Left = 709
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1875.895833333333000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP7'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object TIP8: TQRDBText
        Left = 816
        Top = 0
        Width = 80
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          2159.000000000000000000
          0.000000000000000000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'TIP8'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 245
      Width = 1047
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 951
        Top = 4
        Width = 96
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2516.187500000000000000
          10.583333333333330000
          254.000000000000000000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano '
        Transparent = False
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 183
      Width = 1047
      Height = 62
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        164.041666666666700000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel8: TQRLabel
        Left = 3
        Top = 8
        Width = 57
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          7.937500000000000000
          21.166666666666670000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Kapaciteta'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap1: TQRLabel
        Left = 68
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          179.916666666666700000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 1'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap2: TQRLabel
        Left = 175
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          463.020833333333300000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 2'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap3: TQRLabel
        Left = 282
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          746.125000000000000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 3'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap4: TQRLabel
        Left = 389
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1029.229166666667000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 4'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap5: TQRLabel
        Left = 496
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1312.333333333333000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 5'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap6: TQRLabel
        Left = 602
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 6'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap7: TQRLabel
        Left = 709
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1875.895833333333000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 7'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKap8: TQRLabel
        Left = 816
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2159.000000000000000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Tip 8'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object lblKapSum: TQRLabel
        Left = 923
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2442.104166666667000000
          21.166666666666670000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Skupaj'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel32: TQRLabel
        Left = 3
        Top = 38
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          7.937500000000000000
          100.541666666666700000
          211.666666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Z --- zasedeno'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel34: TQRLabel
        Left = 87
        Top = 38
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          230.187500000000000000
          100.541666666666700000
          211.666666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'R --- rezervirano'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel35: TQRLabel
        Left = 175
        Top = 38
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          463.020833333333300000
          100.541666666666700000
          211.666666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'P --- prosto'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
  end
  object sqlZasedTipi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '  DATUM'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,1, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP1'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,2, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP2'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,3, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP3'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,4, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP4'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,5, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP5'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,6, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP6'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,7, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP7'
      
        '  ,MAX(DECODE(TIP_PROSTOR_ID,8, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS TIP8'
      
        '  ,(TO_CHAR(SUM(ZASED),'#39'999'#39')||'#39' /'#39'||TO_CHAR(SUM(REZERV),'#39'999'#39')|' +
        '|'#39' /'#39'||TO_CHAR(SUM(PROSTO),'#39'999'#39')) AS SKUPAJ'
      'FROM'
      '('
      'SELECT INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / INVERTI.KAPACITETA_L)) AS Zased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / INVERTI.KAPACITETA_L))) AS Rezerv,'
      '       (INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / INVERTI.KAPACITETA_L)) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / INVERTI.KAPACITETA_L)))) AS Prosto'
      'FROM INVERTI'
      'WHERE  PROSTOR_ID = 0 AND'
      '       DATUM >=:D_od AND DATUM <=:D_do AND OBRAT_ID = :obr'
      ')'
      'GROUP BY DATUM'
      '')
    Left = 606
    Top = 14
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftInteger
        Name = 'obr'
        ParamType = ptUnknown
        Value = 1102011
      end>
    object sqlZasedTipiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZasedTipiTIP1: TStringField
      FieldName = 'TIP1'
      Size = 16
    end
    object sqlZasedTipiTIP2: TStringField
      FieldName = 'TIP2'
      Size = 16
    end
    object sqlZasedTipiTIP3: TStringField
      FieldName = 'TIP3'
      Size = 16
    end
    object sqlZasedTipiTIP4: TStringField
      FieldName = 'TIP4'
      Size = 16
    end
    object sqlZasedTipiTIP5: TStringField
      FieldName = 'TIP5'
      Size = 16
    end
    object sqlZasedTipiTIP6: TStringField
      FieldName = 'TIP6'
      Size = 16
    end
    object sqlZasedTipiTIP7: TStringField
      FieldName = 'TIP7'
      Size = 16
    end
    object sqlZasedTipiTIP8: TStringField
      FieldName = 'TIP8'
      Size = 16
    end
    object sqlZasedTipiSKUPAJ: TStringField
      FieldName = 'SKUPAJ'
      Size = 16
    end
  end
  object sql_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'FROM'
      '('
      'SELECT INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) AS Z' +
        'ased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) AS' +
        ' Rezerv,'
      '       (INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZ' +
        'ISC))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))) ' +
        'AS Prosto'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE  TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr'
      ') INV'
      'GROUP BY DATUM'
      'ORDER BY DATUM'
      '')
    Left = 686
    Top = 14
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftInteger
        Name = 'obr'
        ParamType = ptUnknown
        Value = 1102011
      end>
  end
  object sql_osnZ: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from'
      '('
      'select INV.DATUM, INV.TIP_PROSTOR_ID,'
      
        '       SUM(ZASED) ZASED, /*SUM(POTRJENO) POTRJENO,*/ SUM(REZERV)' +
        ' REZERV, SUM(PROSTO - nvl(ZAK.KOLIKO,0)) PROSTO'
      'FROM'
      '('
      'SELECT INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID,'
      
        '       (INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASEDE' +
        'NO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) AS Z' +
        'ased,'
      
        '       ((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERTI' +
        '.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZI' +
        'SC))) +'
      
        '        (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTRJ' +
        'ENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))) AS' +
        ' Rezerv,'
      '       (INVERTI.KAPACITETA -'
      
        '        ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZASE' +
        'DENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) +'
      
        '         (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVERT' +
        'I.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZ' +
        'ISC))) +'
      
        '         (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.POTR' +
        'JENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))) ' +
        'AS Prosto'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE  TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr'
      ') INV,'
      '('
      
        '          select DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S' +
        ')),1,sum(KOLIKO_S),0) KOLIKO from ('
      '            select * from ('
      
        '            select OBRAT_ID, DATUM, PARTNER_ID, TIP_PROSTOR_ID, ' +
        'sum(KOLIKO_S) KOLIKO_S from ( '
      '            select * from ( '
      
        '            select ZAKUP.OBRAT_ID, DATUM.DATUM, ZAKUP.POGODBA_ID' +
        ',ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,  '
      
        '                   sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) ' +
        '- ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '
      '            from ZAKUP,DATUM '
      '            where DATUM.DATUM >= :D_od AND '
      '                  DATUM.DATUM <= :D_do AND '
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 AND '
      '                  ZAKUP.DATUM_DO > :D_od AND '
      '                  ZAKUP.DATUM_OD <= :D_do AND '
      '                  ZAKUP.OBRAT_ID = :Obr '
      
        '            group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PART' +
        'NER_ID,ZAKUP.TIP_PROSTOR_ID,DATUM.DATUM '
      '            ) where KOLIKO_S>0 '
      '            union all'
      
        '            SELECT R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_ID,' +
        'R.TIP_PROSTORA,SUM(R.KOLIKO_S) KOLIKO_S '
      '            FROM ( '
      
        '            select OBRAT_ID, POGODBA_ID,PARTNER_ID, TIP_PROSTORA' +
        ',  '
      '                   DATUM_ZAC,DATUM_KON, '
      '                   -sum(KOLIKO_S) as KOLIKO_S '
      '            from ( '
      
        '            select REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.POGODBA' +
        '_ID,REZERV_DOLOCILA.PARTNER_ID, REZERV_DOLOCILA.TIP_PROSTORA,  '
      
        '                   REZERV_DOLOCILA.DATUM_ZAC,REZERV_DOLOCILA.DAT' +
        'UM_KON, '
      '                   REZERV_DOLOCILA.KOLIKO_SOB as KOLIKO_S, '
      
        '                   trunc( (REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_' +
        'DOLOCILA.KORISTI_OSEB) * '
      
        '                          REZERV_DOLOCILA.KOLIKO_SOB / REZERV_DO' +
        'LOCILA.KOLIKO_OSEB '
      '                         ) as KOLIKO_S_KOR '
      '            from REZERVACIJA,REZERV_DOLOCILA '
      
        '            where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and '
      '                  REZERVACIJA.POGODBA_ID<>0 and '
      '                  REZERV_DOLOCILA.DATUM_KON > :D_od AND '
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :D_do AND '
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AN' +
        'D '
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and '
      '                  REZERV_DOLOCILA.OBRAT_ID = :Obr '
      '            ) '
      '            where KOLIKO_S>0 '
      
        '            group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA' +
        ',DATUM_ZAC,DATUM_KON'
      '            ) R, ( '
      '            SELECT DATUM '
      '            FROM DATUM '
      '            where DATUM >= :D_od AND '
      '                  DATUM <= :D_do '
      '            ) I '
      '            WHERE I.DATUM BETWEEN R.DATUM_ZAC AND R.DATUM_KON-1 '
      
        '            GROUP BY R.OBRAT_ID,I.DATUM,R.POGODBA_ID,R.PARTNER_I' +
        'D,R.TIP_PROSTORA '
      '            ) '
      
        '            group by OBRAT_ID,DATUM, POGODBA_ID,PARTNER_ID, TIP_' +
        'PROSTOR_ID'
      '            ) '
      '            where KOLIKO_S>0 '
      '             ) '
      '        group by DATUM, TIP_PROSTOR_ID'
      '        ) ZAK  '
      '        where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+)'
      '          and INV.DATUM = ZAK.DATUM(+)'
      'GROUP BY INV.DATUM,INV.TIP_PROSTOR_ID) INVR'
      'GROUP BY DATUM'
      'ORDER BY DATUM'
      '')
    Left = 756
    Top = 12
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftInteger
        Name = 'obr'
        ParamType = ptUnknown
        Value = 1102011
      end
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftInteger
        Name = 'obr'
        ParamType = ptUnknown
        Value = 1102011
      end
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end
      item
        DataType = ftInteger
        Name = 'obr'
        ParamType = ptUnknown
        Value = 1102011
      end
      item
        DataType = ftDateTime
        Name = 'D_od'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'D_do'
        ParamType = ptUnknown
        Value = 37276d
      end>
  end
end
