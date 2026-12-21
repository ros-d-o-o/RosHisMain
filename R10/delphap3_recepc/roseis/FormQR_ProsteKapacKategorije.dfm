object QRProsteKapacKategor: TQRProsteKapacKategor
  Left = 163
  Top = 203
  Width = 818
  Height = 333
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
    Width = 794
    Height = 1123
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
    Page.Orientation = poPortrait
    Page.PaperSize = A4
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
      Width = 718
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
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 647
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
          1711.854166666667000000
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
        Left = 166
        Top = 26
        Width = 228
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          439.208333333333300000
          68.791666666666670000
          603.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PROSTE KAPACITETE PO OBRATIH'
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
        Left = 380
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
          1005.416666666667000000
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
        Left = 420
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
          1111.250000000000000000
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
        Left = 500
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
          1322.916666666667000000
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
        Left = 540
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
          1428.750000000000000000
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
        Left = 595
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
          1574.270833333333000000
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
        Caption = '      1     2     3'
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
        Caption = '      1     2     3'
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
        Caption = '      1     2     3'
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
        Caption = '      1     2     3'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 595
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
          1574.270833333333000000
          264.583333333333300000
          317.500000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '      1     2     3'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 38
      Top = 159
      Width = 718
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
        1899.708333333333000000)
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
        Left = 595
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
          1574.270833333333000000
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
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 245
      Width = 718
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
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 622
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
          1645.708333333333000000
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
      Width = 718
      Height = 62
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        164.041666666666700000
        1899.708333333333000000)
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
        Left = 595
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
          1574.270833333333000000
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
    end
  end
  object sqlZasedTipi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '  DATUM'
      
        '  ,MAX(DECODE(OBRAT_ID,1001011, TO_CHAR(KAT1,'#39'999'#39')||'#39' /'#39'||TO_CH' +
        'AR(KAT2,'#39'999'#39')||'#39' /'#39'||TO_CHAR(KAT3,'#39'999'#39'),NULL)) AS OBR1'
      
        '  ,MAX(DECODE(OBRAT_ID,1002022, TO_CHAR(KAT1,'#39'999'#39')||'#39' /'#39'||TO_CH' +
        'AR(KAT2,'#39'999'#39')||'#39' /'#39'||TO_CHAR(KAT3,'#39'999'#39'),NULL)) AS OBR2'
      
        '  ,MAX(DECODE(OBRAT_ID,1003033, TO_CHAR(KAT1,'#39'999'#39')||'#39' /'#39'||TO_CH' +
        'AR(KAT2,'#39'999'#39')||'#39' /'#39'||TO_CHAR(KAT3,'#39'999'#39'),NULL)) AS OBR3'
      
        '  ,MAX(DECODE(OBRAT_ID,1004044, TO_CHAR(KAT1,'#39'999'#39')||'#39' /'#39'||TO_CH' +
        'AR(KAT2,'#39'999'#39')||'#39' /'#39'||TO_CHAR(KAT3,'#39'999'#39'),NULL)) AS OBR4'
      
        '  ,(TO_CHAR(SUM(KAT1),'#39'999'#39')||'#39' /'#39'||TO_CHAR(SUM(KAT2),'#39'999'#39')||'#39' ' +
        '/'#39'||TO_CHAR(SUM(KAT3),'#39'999'#39')) AS SKUPAJ'
      'from ('
      'select DATUM, OBRAT_ID, OBRAT, '
      '       SUM(DECODE(KATEGORIJA_ID, 1, PROSTO, 0)) AS KAT1,'
      '       SUM(DECODE(KATEGORIJA_ID, 2, PROSTO, 0)) AS KAT2,'
      '       SUM(DECODE(KATEGORIJA_ID, 9, PROSTO, 0)) AS KAT3'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       TIP_PROSTOR.KATEGORIJA_ID,'
      '  SUM(KAPACITETA -'
      '      (ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      
        '       REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) ' +
        '+     '
      
        '       POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L)) ) ' +
        'PROSTO'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      #9'  INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.DATUM >= :D_od AND'
      '      INVERTI.DATUM <= :D_do'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' TIP_PROSTOR.KATEGORIJA_ID)'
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
    object sqlZasedTipiSKUPAJ: TStringField
      FieldName = 'SKUPAJ'
      Size = 16
    end
  end
  object sql_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from ('
      'select DATUM, OBRAT_ID, OBRAT,'
      '       SUM(DECODE(KATEGORIJA_ID, 1, PROSTO, 0)) AS KAT1,'
      '       SUM(DECODE(KATEGORIJA_ID, 2, PROSTO, 0)) AS KAT2,'
      '       SUM(DECODE(KATEGORIJA_ID, 1, 0, 2, 0, PROSTO)) AS KAT3'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       TIP_PROSTOR.KATEGORIJA_ID,'
      '  SUM(KAPACITETA -'
      '      (ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      
        '       REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) ' +
        '+     '
      
        '       POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L)) ) ' +
        'PROSTO'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.OBRAT_ID >= :ObrOd AND'
      '      INVERTI.OBRAT_ID <= :ObrDo AND'
      '      INVERTI.DATUM >= :D_od AND'
      '      INVERTI.DATUM <= :D_do'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' TIP_PROSTOR.KATEGORIJA_ID)'
      'GROUP BY DATUM,OBRAT_ID,OBRAT)'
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
  object sql_osn_O: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'from ('
      'select DATUM, OBRAT_ID, OBRAT,'
      '       SUM(DECODE(KATEGORIJA_ID, 1, PROSTO, 0)) AS KAT1,'
      '       SUM(DECODE(KATEGORIJA_ID, 2, PROSTO, 0)) AS KAT2,'
      '       SUM(DECODE(KATEGORIJA_ID, 1, 0, 2, 0, PROSTO)) AS KAT3'
      'from'
      '(SELECT INVERTI.DATUM,'
      '       INVERTI.OBRAT_ID, STR_MESTO.NAZIV as Obrat,'
      '       TIP_PROSTOR.KATEGORIJA_ID,'
      '  SUM(KAPACITETA -'
      '      (ZASEDENO   + ((ZASEDENO_M  +ZASEDENO_Z)/KAPACITETA_L) +'
      
        '       REZERVIRANO+((REZERVIRANO_M+REZERVIRANO_Z)/KAPACITETA_L) ' +
        '+     '
      
        '       POTRJENO   + ((POTRJENO_M  +POTRJENO_Z)/KAPACITETA_L)) ) ' +
        'PROSTO'
      'FROM INVERTI,STR_MESTO,TIP_PROSTOR'
      
        'WHERE STR_MESTO.TIP_STR_MESTO=14 and STR_MESTO.OCE_STR_MESTO_ID=' +
        ':OceObrat AND'
      '      INVERTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.DATUM >= :D_od AND'
      '      INVERTI.DATUM <= :D_do'
      'GROUP BY INVERTI.DATUM,'
      '         INVERTI.OBRAT_ID,STR_MESTO.NAZIV,'
      #9#9' TIP_PROSTOR.KATEGORIJA_ID)'
      'GROUP BY DATUM,OBRAT_ID,OBRAT)'
      'GROUP BY DATUM'
      'ORDER BY DATUM')
    Left = 742
    Top = 12
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OceObrat'
        ParamType = ptUnknown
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
