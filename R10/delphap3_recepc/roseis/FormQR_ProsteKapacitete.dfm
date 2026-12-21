object QRProsteKapacitete: TQRProsteKapacitete
  Left = 22
  Top = 38
  Width = 1102
  Height = 569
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
    Left = 0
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
        Left = 300
        Top = 26
        Width = 169
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          793.750000000000000000
          68.791666666666670000
          447.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'KAPACITETE PO OBRATIH'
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
        Left = 468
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
          1238.250000000000000000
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
        Left = 508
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
          1344.083333333333000000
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
      object lblTip1: TQRLabel
        Left = 76
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          201.083333333333300000
          222.250000000000000000
          317.500000000000000000)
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
        Left = 588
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
          1555.750000000000000000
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
        Left = 628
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
          1661.583333333333000000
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
        Left = 206
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          545.041666666666700000
          222.250000000000000000
          317.500000000000000000)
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
        Left = 336
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
          222.250000000000000000
          317.500000000000000000)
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
        Left = 465
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1230.312500000000000000
          222.250000000000000000
          317.500000000000000000)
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
      object QRLabel16: TQRLabel
        Left = 846
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2238.375000000000000000
          222.250000000000000000
          317.500000000000000000)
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
        Left = 76
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          201.083333333333300000
          264.583333333333300000
          317.500000000000000000)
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
        Left = 206
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          545.041666666666700000
          264.583333333333300000
          317.500000000000000000)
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
        Left = 336
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
          264.583333333333300000
          317.500000000000000000)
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
        Left = 465
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1230.312500000000000000
          264.583333333333300000
          317.500000000000000000)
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
        Left = 846
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2238.375000000000000000
          264.583333333333300000
          317.500000000000000000)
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
      object QRLabel1: TQRLabel
        Left = 592
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1566.333333333333000000
          264.583333333333300000
          317.500000000000000000)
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
      object QRLabel2: TQRLabel
        Left = 719
        Top = 100
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1902.354166666667000000
          264.583333333333300000
          317.500000000000000000)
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
      object lblTip6: TQRLabel
        Left = 719
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1902.354166666667000000
          222.250000000000000000
          317.500000000000000000)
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
      object lblTip5: TQRLabel
        Left = 592
        Top = 84
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1566.333333333333000000
          222.250000000000000000
          317.500000000000000000)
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
        Left = 76
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          201.083333333333300000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR1'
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
        Left = 206
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          545.041666666666700000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR2'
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
        Left = 336
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          889.000000000000000000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR3'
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
        Left = 465
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1230.312500000000000000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR4'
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
        Left = 847
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          2241.020833333333000000
          0.000000000000000000
          317.500000000000000000)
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
        Left = 720
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1905.000000000000000000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR6'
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
        Left = 593
        Top = 0
        Width = 120
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1568.979166666667000000
          0.000000000000000000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'OBR5'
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
        Left = 76
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          201.083333333333300000
          21.166666666666670000
          317.500000000000000000)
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
        Left = 206
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          545.041666666666700000
          21.166666666666670000
          317.500000000000000000)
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
        Left = 336
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          889.000000000000000000
          21.166666666666670000
          317.500000000000000000)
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
        Left = 465
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1230.312500000000000000
          21.166666666666670000
          317.500000000000000000)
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
      object lblKapSum: TQRLabel
        Left = 848
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2243.666666666667000000
          21.166666666666670000
          317.500000000000000000)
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
      object lblKap6: TQRLabel
        Left = 721
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1907.645833333333000000
          21.166666666666670000
          317.500000000000000000)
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
      object lblKap5: TQRLabel
        Left = 594
        Top = 8
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1571.625000000000000000
          21.166666666666670000
          317.500000000000000000)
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
      object QRLabel4: TQRLabel
        Left = 265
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
          701.145833333333400000
          100.541666666666700000
          211.666666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Pr --- prosto'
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
      
        '  ,MAX(DECODE(OBRAT_ID,1101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR1'
      
        '  ,MAX(DECODE(OBRAT_ID,2101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR2'
      
        '  ,MAX(DECODE(OBRAT_ID,3101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR3'
      
        '  ,MAX(DECODE(OBRAT_ID,4101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR4'
      
        '  ,MAX(DECODE(OBRAT_ID,5101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR5'
      
        '  ,MAX(DECODE(OBRAT_ID,6101011, TO_CHAR(ZASED,'#39'999'#39')||'#39' /'#39'||TO_C' +
        'HAR(REZERV,'#39'999'#39')||'#39' /'#39'||TO_CHAR(PROSTO,'#39'999'#39'),NULL)) AS OBR6'
      
        '  ,(TO_CHAR(SUM(ZASED),'#39'999'#39')||'#39' /'#39'||TO_CHAR(SUM(REZERV),'#39'999'#39')|' +
        '|'#39' /'#39'||TO_CHAR(SUM(PROSTO),'#39'999'#39')) AS SKUPAJ'
      'from'
      '('
      'select DATUM, OBRAT_ID, OBRAT, '
      '       SUM(ZASED) ZASED, SUM(REZERV) REZERV, SUM(PROSTO) PROSTO'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASED,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) REZERV,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO'
      'FROM INVERTI,STR_MESTO'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.DATUM >= :D_od AND'
      '      INVERTI.DATUM <= :D_do'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' INVERTI.TIP_PROSTOR_ID)'
      'GROUP BY DATUM,OBRAT_ID,OBRAT)'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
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
      end>
    object sqlZasedTipiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZasedTipiOBR1: TStringField
      FieldName = 'OBR1'
      Size = 16
    end
    object sqlZasedTipiOBR2: TStringField
      FieldName = 'OBR2'
      Size = 16
    end
    object sqlZasedTipiOBR3: TStringField
      FieldName = 'OBR3'
      Size = 16
    end
    object sqlZasedTipiOBR4: TStringField
      FieldName = 'OBR4'
      Size = 16
    end
    object sqlZasedTipiOBR5: TStringField
      FieldName = 'OBR5'
      Size = 16
    end
    object sqlZasedTipiOBR6: TStringField
      FieldName = 'OBR6'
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
      'from'
      '('
      'select DATUM, OBRAT_ID, OBRAT,'
      
        '       SUM(ZASED) ZASED, SUM(POTRJENO) POTRJENO, SUM(REZERV) REZ' +
        'ERV, SUM(PROSTO) PROSTO'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASED,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERV,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO'
      'FROM INVERTI,STR_MESTO'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.OBRAT_ID >= :ObrOd AND'
      '      INVERTI.OBRAT_ID <= :ObrDo AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9' INVERTI.TIP_PROSTOR_ID) INV'
      'GROUP BY DATUM,OBRAT_ID,OBRAT) INVR'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
    Left = 678
    Top = 14
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'ObrOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
  end
  object sql_osn_O: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from'
      '('
      'select DATUM, OBRAT_ID, OBRAT,'
      
        '       SUM(ZASED) ZASED, SUM(POTRJENO) POTRJENO, SUM(REZERV) REZ' +
        'ERV, SUM(PROSTO) PROSTO'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASED,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERV,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO'
      'FROM INVERTI,STR_MESTO'
      
        'WHERE STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID=' +
        ':OceObrat AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9' INVERTI.TIP_PROSTOR_ID) INV'
      'GROUP BY DATUM,OBRAT_ID,OBRAT) INVR'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
    Left = 736
    Top = 14
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OceObrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
  end
  object sql_osnZ: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from'
      '('
      'select INV.DATUM, INV.OBRAT_ID, INV.OBRAT,'
      
        '       SUM(ZASED) ZASED, SUM(POTRJENO) POTRJENO, SUM(REZERV) REZ' +
        'ERV, SUM(PROSTO - nvl(ZAK.KOLIKO,0)) PROSTO'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASED,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERV,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO'
      'FROM INVERTI,STR_MESTO'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.OBRAT_ID >= :ObrOd AND'
      '      INVERTI.OBRAT_ID <= :ObrDo AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9' INVERTI.TIP_PROSTOR_ID) INV,'
      '('
      
        '          select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(su' +
        'm(KOLIKO_S)),1,sum(KOLIKO_S),0) KOLIKO from ('
      '            select * from ('
      
        '            select OBRAT_ID, DATUM, PARTNER_ID, TIP_PROSTOR_ID, ' +
        'sum(KOLIKO_S) KOLIKO_S from ( '
      '            select * from ( '
      
        '            select ZAKUP.OBRAT_ID, DATUM.DATUM, ZAKUP.POGODBA_ID' +
        ',ZAKUP.PARTNER_ID, ZAKUP.TIP_PROSTOR_ID,  '
      
        '                   sum(Decode(Sign(DATUM.DATUM - Trunc(SysDate) ' +
        '- ZAKUP.OPCIJA + 1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S '
      '            from ZAKUP,DATUM '
      '            where DATUM.DATUM >= :DatOd AND '
      '                  DATUM.DATUM <= :DatDo AND '
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 AND '
      '                  ZAKUP.DATUM_DO > :DatOd AND '
      '                  ZAKUP.DATUM_OD <= :DatDo AND '
      '                  ZAKUP.OBRAT_ID >= :ObrOd AND '
      '                  ZAKUP.OBRAT_ID <= :ObrDo '
      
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
      '                  REZERV_DOLOCILA.DATUM_KON > :DatOd AND '
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND '
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= Trunc(SysDate) AN' +
        'D '
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and '
      '                  REZERV_DOLOCILA.OBRAT_ID >= :ObrOd AND '
      '                  REZERV_DOLOCILA.OBRAT_ID <= :ObrDo '
      '            ) '
      '            where KOLIKO_S>0 '
      
        '            group by OBRAT_ID,POGODBA_ID,PARTNER_ID,TIP_PROSTORA' +
        ',DATUM_ZAC,DATUM_KON'
      '            ) R, ( '
      '            SELECT DATUM '
      '            FROM DATUM '
      '            where DATUM >= :DatOd AND '
      '                  DATUM <= :DatDo '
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
      '        group by OBRAT_ID, DATUM, TIP_PROSTOR_ID'
      '        ) ZAK  '
      '        where INV.OBRAT_ID=ZAK.OBRAT_ID(+)'
      '          and INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+)'
      '          and INV.DATUM = ZAK.DATUM(+)'
      'GROUP BY INV.DATUM,INV.OBRAT_ID,INV.OBRAT) INVR'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
    Left = 816
    Top = 18
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'ObrOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ObrDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
  end
  object sql_osnZ_O: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from'
      '('
      'select INV.DATUM, INV.OBRAT_ID, INV.OBRAT,'
      
        '       SUM(ZASED) ZASED, SUM(POTRJENO) POTRJENO, SUM(REZERV) REZ' +
        'ERV, SUM(PROSTO - nvl(ZAK.KOLIKO,0)) PROSTO'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       INVERTI.TIP_PROSTOR_ID,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) ZASED,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACITE' +
        'TA_L)) ) POTRJENO,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'KAPACITETA_L)) ) REZERV,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M( KAPACITETA_L)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(KAPACIT' +
        'ETA_L)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(KAPAC' +
        'ITETA_L)) ) PROSTO'
      'FROM INVERTI,STR_MESTO'
      
        'WHERE STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID=' +
        ':OceObrat AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM >= :DatOd AND'
      '      INVERTI.DATUM <= :DatDo'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9' INVERTI.TIP_PROSTOR_ID) INV,'
      '('
      
        'select OBRAT_ID, DATUM, TIP_PROSTOR_ID, Decode(Sign(sum(KOLIKO_S' +
        ')),1,sum(KOLIKO_S),0) KOLIKO from ('
      'select * from ('
      'select ZAKUP.OBRAT_ID,INVERTI.DATUM, ZAKUP.TIP_PROSTOR_ID,'
      
        '       sum(Decode(Sign(INVERTI.DATUM-Trunc(SysDate)-ZAKUP.OPCIJA' +
        '+1),1,ZAKUP.STEVILO,0)) AS KOLIKO_S'
      'from ZAKUP,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:Tip and i' +
        'nverti.OBRAT_ID = :OBRAT AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      '      ZAKUP.DATUM_DO >= :DatOd AND'
      '      ZAKUP.DATUM_OD <= :DatDo AND'
      '      INVERTI.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1'
      'group by ZAKUP.OBRAT_ID,ZAKUP.TIP_PROSTOR_ID,INVERTI.DATUM'
      ') where KOLIKO_S>0'
      'union all'
      
        'select REZERV_DOLOCILA.OBRAT_ID, INVERTI.DATUM, REZERV_DOLOCILA.' +
        'TIP_PROSTORA,'
      '       -sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S'
      'from REZERV_DOLOCILA,REZERVACIJA,INVERTI'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:Tip and i' +
        'nverti.OBRAT_ID = :OBRAT AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      
        '      REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODBA_ID' +
        ' from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AND in' +
        'verti.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1'
      
        'group by REZERV_DOLOCILA.OBRAT_ID,REZERV_DOLOCILA.TIP_PROSTORA,I' +
        'NVERTI.DATUM'
      ')'
      'group by OBRAT_ID, DATUM, TIP_PROSTOR_ID'
      ') ZAK'
      'where INV.TIP_PROSTOR_ID=ZAK.TIP_PROSTOR_ID(+)'
      '  and INV.OBRAT_ID = ZAK.OBRAT_ID(+)'
      '  and INV.DATUM = ZAK.DATUM(+)'
      'GROUP BY INV.DATUM,INV.OBRAT_ID,INV.OBRAT) INVR'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
    Left = 874
    Top = 18
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OceObrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Tip'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OBRAT'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Tip'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OBRAT'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end>
  end
end
