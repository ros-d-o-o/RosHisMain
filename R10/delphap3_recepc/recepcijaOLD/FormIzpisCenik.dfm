object frmQRIzpisCenik: TfrmQRIzpisCenik
  Left = 210
  Top = -10
  Width = 807
  Height = 525
  HorzScrollBar.Position = 16
  HorzScrollBar.Range = 1200
  VertScrollBar.Range = 2000
  Caption = 'QuickReport Master/Detail'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 14
  object QuickReport: TQuickRep
    Left = -16
    Top = 0
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = sqlCenik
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
        Top = 12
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
          31.750000000000000000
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
      object QRLabel1: TQRLabel
        Left = 228
        Top = 20
        Width = 231
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          603.250000000000000000
          52.916666666666670000
          611.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PREGLED STORITEV CENIKA'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 114
        Width = 718
        Height = 5
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          13.229166666666670000
          0.000000000000000000
          301.625000000000000000
          1899.708333333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 8
        Top = 96
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          254.000000000000000000
          74.083333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Vrsta'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 112
        Top = 94
        Width = 24
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          248.708333333333300000
          63.500000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #352'ifra'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 168
        Top = 94
        Width = 67
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          444.500000000000000000
          248.708333333333300000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Naziv storitve'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 376
        Top = 94
        Width = 72
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          994.833333333333300000
          248.708333333333300000
          190.500000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Osnovna cena'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 456
        Top = 94
        Width = 38
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          248.708333333333300000
          100.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Koli'#269'ina'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 609
        Top = 94
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1611.312500000000000000
          248.708333333333300000
          171.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Cena storitve'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 16
        Top = 48
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          127.000000000000000000
          74.083333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Obrat'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 64
        Top = 48
        Width = 71
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          127.000000000000000000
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
      object QRLabel8: TQRLabel
        Left = 16
        Top = 69
        Width = 40
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          182.562500000000000000
          105.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Velja od'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Datum_odhoda: TQRLabel
        Left = 64
        Top = 69
        Width = 83
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          169.333333333333300000
          182.562500000000000000
          219.604166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum_odhoda'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = Datum_odhodaPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 670
        Top = 94
        Width = 32
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1772.708333333333000000
          248.708333333333300000
          84.666666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Valuta'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 326
        Top = 94
        Width = 39
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          862.541666666666700000
          248.708333333333300000
          103.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '% tarife'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 534
        Top = 94
        Width = 51
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1412.875000000000000000
          248.708333333333300000
          134.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Neto Cena'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object Master: TQRBand
      Left = 38
      Top = 159
      Width = 718
      Height = 24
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
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object NazivStoritve: TQRDBText
        Left = 168
        Top = 4
        Width = 34
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          444.500000000000000000
          10.583333333333330000
          89.958333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'NAZIV'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object NazivVrste: TQRDBText
        Left = 8
        Top = 4
        Width = 69
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          21.166666666666670000
          10.583333333333330000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'NAZIVVRSTE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Storitev_id: TQRDBText
        Left = 112
        Top = 4
        Width = 54
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          296.333333333333300000
          10.583333333333330000
          142.875000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'STORITEV_ID'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object CenaStoritve: TQRDBText
        Left = 585
        Top = 4
        Width = 80
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1547.812500000000000000
          10.583333333333330000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'CENASTORITVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 670
        Top = 4
        Width = 45
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1772.708333333333000000
          10.583333333333330000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'OZNAKA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 326
        Top = 4
        Width = 31
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          862.541666666666900000
          10.583333333333330000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'DAVEK_PROC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object NetoCenaSt: TQRLabel
        Left = 489
        Top = 4
        Width = 90
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1293.812500000000000000
          10.583333333333330000
          238.125000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'NetoCenaSt'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = NetoCenaStPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 253
      Width = 718
      Height = 24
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
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 619
        Top = 4
        Width = 99
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1637.770833333333000000
          10.583333333333330000
          261.937500000000000000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano: '
        Transparent = False
        FontSize = 8
      end
    end
    object DetailFooter: TQRBand
      Left = 38
      Top = 203
      Width = 718
      Height = 50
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
        132.291666666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape1: TQRShape
        Left = 587
        Top = 0
        Width = 129
        Height = 9
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          23.812500000000000000
          1553.104166666667000000
          0.000000000000000000
          341.312500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr1: TQRExpr
        Left = 585
        Top = 12
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1547.812500000000000000
          31.750000000000000000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = SubDetail_sest
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(sqlCenik_sest.PolnaCena)'
        Mask = '##,###,##0.00'
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 670
        Top = 12
        Width = 45
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1772.708333333333000000
          31.750000000000000000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik
        DataField = 'OZNAKA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object SubDetail_sest: TQRSubDetail
      Left = 38
      Top = 183
      Width = 718
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlCenik_sest
      FooterBand = DetailFooter
      PrintBefore = False
      PrintIfEmpty = False
      object NazivVrste_ses: TQRDBText
        Left = 32
        Top = 1
        Width = 67
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          2.645833333333333000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'NAZIVVRSTE'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Storitev_id_ses: TQRDBText
        Left = 112
        Top = 1
        Width = 54
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          296.333333333333300000
          2.645833333333333000
          142.875000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'STORITEV_ID'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object NazivStoriteve_ses: TQRDBText
        Left = 168
        Top = 1
        Width = 83
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          444.500000000000000000
          2.645833333333333000
          219.604166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'NAZIVSTORITVE'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Cena_ses: TQRDBText
        Left = 360
        Top = 1
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          2.645833333333333000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'CENASTORITVE'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Kolicina: TQRDBText
        Left = 441
        Top = 1
        Width = 48
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1166.812500000000000000
          2.645833333333333000
          127.000000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'KOLICINA'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object PolnaCena: TQRDBText
        Left = 585
        Top = 1
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1547.812500000000000000
          2.645833333333333000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'PolnaCena'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 670
        Top = 1
        Width = 45
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1772.708333333333000000
          2.645833333333333000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'OZNAKA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 326
        Top = 1
        Width = 31
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          862.541666666666900000
          2.645833333333333000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlCenik_sest
        DataField = 'DAVEK_PROC'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object NetoCena: TQRLabel
        Left = 490
        Top = 2
        Width = 89
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1296.458333333333000000
          5.291666666666667000
          235.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 'NetoCena'
        Color = clWhite
        OnPrint = NetoCenaPrint
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
  end
  object sqlCenik: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select CENIK.NAZIV,CENIK.STORITEV_ID,CENIK.VRSTA_STORITVE,CENIK.' +
        'CENIK_AI,TARIFA.DAVEK_PROC,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste, CENIK_VR.CENA as Cena' +
        'Storitve, VALUTA.OZNAKA,CENIK_VR.VALUTA_ID'
      'from CENIK, CENIK_VR, VALUTA, VRSTA_STORITVE, STORITEV, TARIFA'
      'where CENIK.CENIK_AI = CENIK_VR.SES_CENIK_AI and'
      '      CENIK_VR.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      STORITEV.TARIFA_ID = TARIFA.TARIFA_ID and'
      '      CENIK.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      CENIK.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      CENIK.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE and'
      
        '      ( (5 = :OdVrste AND STORITEV.STS_AKT=1) OR 5 <> :OdVrste) ' +
        'and'
      '      CENIK.POGODBA_ID = :Pogodba and'
      '      CENIK.OBRAT_ID = :Obrat and'
      '      CENIK.DAT_VELJ_OD = :Datum and'
      '      CENIK.VRSTA_STORITVE >= :OdVrste and'
      '      CENIK.VRSTA_STORITVE <= :DoVrste'
      'order by CENIK.VRSTA_STORITVE,CENIK.STORITEV_ID')
    Left = 64
    Top = 20
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OdVrste'
        ParamType = ptUnknown
        Value = 3
      end
      item
        DataType = ftInteger
        Name = 'OdVrste'
        ParamType = ptUnknown
        Value = 3
      end
      item
        DataType = ftInteger
        Name = 'Pogodba'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftDateTime
        Name = 'Datum'
        ParamType = ptUnknown
        Value = 35916d
      end
      item
        DataType = ftInteger
        Name = 'OdVrste'
        ParamType = ptUnknown
        Value = 3
      end
      item
        DataType = ftInteger
        Name = 'DoVrste'
        ParamType = ptUnknown
        Value = 3
      end>
    object sqlCenikNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 30
    end
    object sqlCenikSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlCenikVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlCenikCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'

    end
    object sqlCenikNAZIVVRSTE: TStringField
      FieldName = 'NAZIVVRSTE'

      Size = 30
    end
    object sqlCenikCENASTORITVE: TFloatField
      FieldName = 'CENASTORITVE'

      DisplayFormat = '##,###,##0.00'
    end
    object sqlCenikOZNAKA: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlCenikDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlCenikVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'

    end
  end
  object sqlCenik_sest: TFDQuery
    OnCalcFields = sqlCenik_sestCalcFields
    ConnectionName = 'DBRECEPC'
    MasterSource = dsCenik
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste,STORITEV.NAZIV as Nazi' +
        'vStoritve,'
      
        '       TARIFA.DAVEK_PROC,CENIK_SEST.KOLICINA,CENIK_SEST.IZPIS_DA' +
        'NE,'
      '       CENIK_SESTAV_VR.CENA as CenaStoritve, VALUTA.OZNAKA'
      
        'from CENIK_SEST,VRSTA_STORITVE,STORITEV,TARIFA,VALUTA,CENIK_SEST' +
        'AV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI and'
      '      CENIK_SESTAV_VR.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      STORITEV.TARIFA_ID=TARIFA.TARIFA_ID and'
      
        '      CENIK_SEST.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE ' +
        'and'
      '      CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      CENIK_SEST.CENIK_AI = :CENIK_AI and'
      '      CENIK_SESTAV_VR.VALUTA_ID = :VALUTA_ID'
      '')
    Left = 240
    Top = 20
    ParamData = <
      item
        DataType = ftFloat
        Name = 'CENIK_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VALUTA_ID'
        ParamType = ptUnknown
      end>
    object sqlCenik_sestVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'

    end
    object sqlCenik_sestSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'

    end
    object sqlCenik_sestNAZIVVRSTE: TStringField
      FieldName = 'NAZIVVRSTE'

      Size = 30
    end
    object sqlCenik_sestNAZIVSTORITVE: TStringField
      FieldName = 'NAZIVSTORITVE'

      Size = 30
    end
    object sqlCenik_sestKOLICINA: TFloatField
      FieldName = 'KOLICINA'

    end
    object sqlCenik_sestIZPIS_DANE: TFloatField
      FieldName = 'IZPIS_DANE'

    end
    object sqlCenik_sestCENASTORITVE: TFloatField
      FieldName = 'CENASTORITVE'

      DisplayFormat = '##,###,##0.00'
    end
    object sqlCenik_sestOZNAKA: TStringField
      FieldName = 'OZNAKA'

      Size = 5
    end
    object sqlCenik_sestPolnaCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'PolnaCena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlCenik_sestDAVEK_PROC: TFloatField
      FieldName = 'DAVEK_PROC'
      DisplayFormat = '##,###,##0.00'
    end
  end
  object dsCenik: TDataSource
    DataSet = sqlCenik
    Left = 120
    Top = 20
  end
  object sqlCenik_sest_biv: TFDQuery
    OnCalcFields = sqlCenik_sestCalcFields
    ConnectionName = 'DBRECEPC'
    MasterSource = dsCenik
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste,STORITEV.NAZIV as Nazi' +
        'vStoritve,'
      
        '       TARIFA.DAVEK_PROC,CENIK_SEST.KOLICINA,CENIK_SEST.IZPIS_DA' +
        'NE,'
      '       CENIK_SESTAV_VR.CENA as CenaStoritve, VALUTA.OZNAKA'
      
        'from CENIK_SEST,VRSTA_STORITVE,STORITEV,TARIFA,VALUTA,CENIK_SEST' +
        'AV_VR'
      'where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_CENIK_AI and'
      '      CENIK_SESTAV_VR.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      STORITEV.TARIFA_ID=TARIFA.TARIFA_ID and'
      
        '      CENIK_SEST.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE ' +
        'and'
      '      CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      CENIK_SEST.CENIK_AI = :CENIK_AI and'
      '      CENIK_SESTAV_VR.VALUTA_ID = :VALUTA_ID'
      '')
    Left = 336
    Top = 16
    ParamData = <
      item
        DataType = ftFloat
        Name = 'CENIK_AI'
        ParamType = ptUnknown
      end
      item
        DataType = ftFloat
        Name = 'VALUTA_ID'
        ParamType = ptUnknown
      end>
  end
  object sqlCenik_sest_ss: TFDQuery
    OnCalcFields = sqlCenik_sestCalcFields
    ConnectionName = 'DBRECEPC'
    MasterSource = dsCenik
    SQL.Strings = (
      'select CENIK_SEST.VRSTA_STORITVE,CENIK_SEST.STORITEV_ID,'
      
        '       VRSTA_STORITVE.NAZIV as NazivVrste,STORITEV.NAZIV as Nazi' +
        'vStoritve,'
      
        '       TARIFA.DAVEK_PROC,CENIK_SEST.KOLICINA,CENIK_SEST.IZPIS_DA' +
        'NE,'
      '       0.0 as CenaStoritve, '#39'     '#39' as OZNAKA'
      'from CENIK_SEST,VRSTA_STORITVE,STORITEV,TARIFA'
      'where STORITEV.TARIFA_ID=TARIFA.TARIFA_ID and'
      
        '      CENIK_SEST.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE ' +
        'and'
      '      CENIK_SEST.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      CENIK_SEST.STORITEV_ID = STORITEV.STORITEV_ID and'
      '      CENIK_SEST.CENIK_AI = :CENIK_AI '
      '')
    Left = 430
    Top = 16
    ParamData = <
      item
        DataType = ftFloat
        Name = 'CENIK_AI'
        ParamType = ptUnknown
      end>
  end
end
