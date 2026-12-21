object QRGostiABC: TQRGostiABC
  Left = 10
  Top = 140
  Width = 856
  Height = 390
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 48
  VertScrollBar.Range = 2000
  Caption = 'QuickReport List'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  TextHeight = 14
  object QuickReport: TQuickRep
    Left = 0
    Top = -48
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickReportBeforePrint
    DataSet = dmListe.tblSQL_PrijaveABC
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
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      80.000000000000000000
      80.000000000000000000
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
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrintIfEmpty = False
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
    object PageHeader: TQRBand
      Left = 30
      Top = 38
      Width = 734
      Height = 121
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.145833333333300000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 663
        Top = 4
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          1754.187500000000000000
          10.583333333333330000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'Stran: '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 296
        Top = 38
        Width = 114
        Height = 17
        Size.Values = (
          44.979166666666670000
          783.166666666666700000
          100.541666666666700000
          301.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SEZNAM GOSTOV'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 112
        Width = 756
        Height = 4
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          296.333333333333300000
          2000.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 0
        Top = 96
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          254.000000000000000000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ime gosta'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 236
        Top = 96
        Width = 26
        Height = 17
        Size.Values = (
          44.979166666666670000
          624.416666666666700000
          254.000000000000000000
          68.791666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Soba'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 371
        Top = 96
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          981.604166666666700000
          254.000000000000000000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv storitve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 266
        Top = 96
        Width = 31
        Height = 17
        Size.Values = (
          44.979166666666670000
          703.791666666666700000
          254.000000000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Prihod'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 320
        Top = 96
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          846.666666666666700000
          254.000000000000000000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Odhod'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 202
        Top = 96
        Width = 36
        Height = 17
        Size.Values = (
          44.979166666666670000
          534.458333333333300000
          254.000000000000000000
          95.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Dr'#382'ava'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 0
        Top = 64
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          169.333333333333300000
          97.895833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obrat : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 40
        Top = 65
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          105.833333333333300000
          171.979166666666700000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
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
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 512
        Top = 96
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          1354.666666666667000000
          254.000000000000000000
          103.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupina'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 684
        Top = 96
        Width = 28
        Height = 17
        Size.Values = (
          44.979166666666670000
          1809.750000000000000000
          254.000000000000000000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Rojen'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 170
        Top = 96
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          449.791666666666700000
          254.000000000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Status'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 30
      Top = 183
      Width = 734
      Height = 36
      Frame.Width = 0
      AlignToBottom = False
      BeforePrint = DetailBeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        95.250000000000000000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object ImeGosta: TQRDBText
        Left = 0
        Top = 3
        Width = 170
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          7.937500000000000000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'IMEGOSTA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object SobaGosta: TQRDBText
        Left = 236
        Top = 3
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          624.416666666666700000
          7.937500000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'PROSTOR_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Storitev: TQRDBText
        Left = 371
        Top = 3
        Width = 140
        Height = 17
        Size.Values = (
          44.979166666666670000
          981.604166666666700000
          7.937500000000000000
          370.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'STORITEV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Datum_prih: TQRDBText
        Left = 266
        Top = 3
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          703.791666666666700000
          7.937500000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'DAT_PRI'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Datum_odh: TQRDBText
        Left = 320
        Top = 3
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          846.666666666666700000
          7.937500000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'DAT_ODH'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Drzava: TQRDBText
        Left = 210
        Top = 3
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          555.625000000000000000
          7.937500000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Skupina: TQRDBText
        Left = 512
        Top = 3
        Width = 145
        Height = 17
        Size.Values = (
          44.979166666666670000
          1354.666666666667000000
          7.937500000000000000
          383.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'SKUPINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 676
        Top = 3
        Width = 49
        Height = 17
        Size.Values = (
          44.979166666666670000
          1788.583333333333000000
          7.937500000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'DAT_ROJSTVA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 172
        Top = 3
        Width = 36
        Height = 17
        Size.Values = (
          44.979166666666670000
          455.083333333333300000
          7.937500000000000000
          95.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'STATUS_CRM'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 660
        Top = 3
        Width = 43
        Height = 17
        Size.Values = (
          44.979166666666670000
          1746.250000000000000000
          7.937500000000000000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'CENASTOR'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 706
        Top = 3
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          1867.958333333333000000
          7.937500000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'VALUTA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRMemo1: TQRMemo
        Left = 92
        Top = 15
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          243.416666666666700000
          39.687500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoStretch = True
        Color = clWhite
        Transparent = False
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 20
        Top = 16
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          52.916666666666670000
          42.333333333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'PRIPADNOST'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 30
      Top = 326
      Width = 734
      Height = 24
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 638
        Top = 4
        Width = 96
        Height = 17
        Size.Values = (
          44.979166666666670000
          1688.041666666667000000
          10.583333333333330000
          254.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = True
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 159
      Width = 734
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'tblSQL_PrijaveABC.OBRAT_ID'
      FooterBand = QRBand1
      Master = QuickReport
      ReprintOnNewPage = False
      object QRDBText1: TQRDBText
        Left = 0
        Top = 3
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          7.937500000000000000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = dmListe.tblSQL_PrijaveABC
        DataField = 'OBRAT'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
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
    end
    object QRBand1: TQRBand
      Left = 30
      Top = 262
      Width = 734
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRExpr1: TQRExpr
        Left = 128
        Top = 3
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          338.666666666666700000
          7.937500000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'COUNT'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 36
        Top = 3
        Width = 79
        Height = 16
        Size.Values = (
          42.333333333333330000
          95.250000000000000000
          7.937500000000000000
          209.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilo gostov'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRBand2: TQRBand
      Left = 30
      Top = 302
      Width = 734
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel10: TQRLabel
        Left = 0
        Top = 3
        Width = 124
        Height = 16
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          7.937500000000000000
          328.083333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupno '#353'tevilo gostov'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 128
        Top = 3
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          338.666666666666700000
          7.937500000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'COUNT'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object SubDetailStoritve: TQRSubDetail
      Left = 30
      Top = 227
      Width = 734
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickReport
      DataSet = sqlStoritveGosta
      FooterBand = SkupStoritve
      HeaderBand = GlavaStoritev
      PrintBefore = False
      PrintIfEmpty = False
      object QRDBText3: TQRDBText
        Left = 32
        Top = 2
        Width = 69
        Height = 17
        Size.Values = (
          44.979166666666670000
          84.666666666666670000
          5.291666666666667000
          182.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'VRSTA'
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
        Top = 2
        Width = 185
        Height = 17
        Size.Values = (
          44.979166666666670000
          275.166666666666700000
          5.291666666666667000
          489.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'STORITEV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 296
        Top = 2
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          783.166666666666700000
          5.291666666666667000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'KOLICINA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 340
        Top = 2
        Width = 69
        Height = 17
        Size.Values = (
          44.979166666666670000
          899.583333333333300000
          5.291666666666667000
          182.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'Cena'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 548
        Top = 2
        Width = 69
        Height = 17
        Size.Values = (
          44.979166666666670000
          1449.916666666667000000
          5.291666666666667000
          182.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'Obracun'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 416
        Top = 2
        Width = 69
        Height = 17
        Size.Values = (
          44.979166666666670000
          1100.666666666667000000
          5.291666666666667000
          182.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'ZNESEK'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 492
        Top = 2
        Width = 45
        Height = 17
        Size.Values = (
          44.979166666666670000
          1301.750000000000000000
          5.291666666666667000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'OZNAKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 636
        Top = 2
        Width = 69
        Height = 17
        Size.Values = (
          44.979166666666670000
          1682.750000000000000000
          5.291666666666667000
          182.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = sqlStoritveGosta
        DataField = 'DATUM'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object SkupStoritve: TQRBand
      Left = 30
      Top = 247
      Width = 734
      Height = 15
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        39.687500000000000000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape3: TQRShape
        Left = 20
        Top = 4
        Width = 200
        Height = 4
        Size.Values = (
          10.583333333333330000
          52.916666666666670000
          10.583333333333330000
          529.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Pen.Style = psDot
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object GlavaStoritev: TQRBand
      Left = 30
      Top = 219
      Width = 734
      Height = 8
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        21.166666666666670000
        1942.041666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupHeader
      object QRShape2: TQRShape
        Left = 20
        Top = 2
        Width = 200
        Height = 4
        Size.Values = (
          10.583333333333330000
          52.916666666666670000
          5.291666666666667000
          529.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Pen.Style = psDot
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object sqlStoritveGosta: TFDQuery
    OnCalcFields = sqlStoritveGostaCalcFields
    MasterSource = dmListe.dsSQL_PrijaveABC
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '       VRSTA_STORITVE.NAZIV as Vrsta,STORITEV.NAZIV as Storitev,'
      '       PREMESTITEV.OBLIKA_STORITVE,'
      '       SUM(decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                  1, Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITE' +
        'V.DAT_ZAC),'
      '                  PREMESTITEV.KOLICINA)) as Kolicina,'
      '       sum(decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                  1, Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITE' +
        'V.DAT_ZAC),'
      '                  PREMESTITEV.KOLICINA)'
      
        '           * decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.C' +
        'ENA_SIT,PREMESTITEV.CENA_VLT)) as Znesek,'
      #9'   PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.NAC_OBR_STORITEV, SysDate as Datum'
      'from PREMESTITEV,VRSTA_STORITVE,STORITEV,VALUTA'
      
        'where PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        '(+) and'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      #9'  PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      PREMESTITEV.VRSTA_STORITVE > 4 and'
      '      PREMESTITEV.PRIJAVA_ID = :PRIJAVA_ID'
      'group by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '         VRSTA_STORITVE.NAZIV,STORITEV.NAZIV,PREMESTITEV.OBLIKA_' +
        'STORITVE,'
      
        '         PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,PREMESTITEV.NAC_OBR' +
        '_STORITEV'
      'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID'
      '')
    Left = 466
    Top = 12
    ParamData = <
      item
        Name = 'VValuta'
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
      end>
    object sqlStoritveGostaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlStoritveGostaSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
    object sqlStoritveGostaVRSTA: TStringField
      FieldName = 'VRSTA'
      Size = 30
    end
    object sqlStoritveGostaSTORITEV: TStringField
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlStoritveGostaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlStoritveGostaZNESEK: TFloatField
      FieldName = 'ZNESEK'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlStoritveGostaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlStoritveGostaObracun: TStringField
      FieldKind = fkCalculated
      FieldName = 'Obracun'
      Calculated = True
    end
    object sqlStoritveGostaCena: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStoritveGostaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
    object sqlStoritveGostaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlStoritveGostaOZNAKA: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStoritveGostaDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
  end
  object sqlStoritve_Dnevi: TFDQuery
    OnCalcFields = sqlStoritveGostaCalcFields
    MasterSource = dmListe.dsSQL_PrijaveABC
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '       VRSTA_STORITVE.NAZIV as Vrsta,STORITEV.NAZIV as Storitev,'
      '       PREMESTITEV.OBLIKA_STORITVE,'
      '       SUM(decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                  1, Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITE' +
        'V.DAT_ZAC),'
      '                  PREMESTITEV.KOLICINA)) as Kolicina,'
      '       sum(decode(PREMESTITEV.OBLIKA_STORITVE,'
      
        '                  1, Trunc(PREMESTITEV.DAT_KON)-Trunc(PREMESTITE' +
        'V.DAT_ZAC),'
      '                  PREMESTITEV.KOLICINA)'
      
        '           * decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.C' +
        'ENA_SIT,PREMESTITEV.CENA_VLT)) as Znesek,'
      #9'   PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      
        '       PREMESTITEV.NAC_OBR_STORITEV, Trunc(PREMESTITEV.DAT_ZAC) ' +
        'as Datum'
      'from PREMESTITEV,VRSTA_STORITVE,STORITEV,VALUTA'
      
        'where PREMESTITEV.VRSTA_STORITVE = VRSTA_STORITVE.VRSTA_STORITVE' +
        '(+) and'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE and'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) and'
      #9'  PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      PREMESTITEV.VRSTA_STORITVE > 4 and'
      '      PREMESTITEV.PRIJAVA_ID = :PRIJAVA_ID'
      'group by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '         VRSTA_STORITVE.NAZIV,STORITEV.NAZIV,PREMESTITEV.OBLIKA_' +
        'STORITVE,'
      
        '         PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,PREMESTITEV.NAC_OBR' +
        '_STORITEV,'
      '         Trunc(PREMESTITEV.DAT_ZAC)'
      'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '         Trunc(PREMESTITEV.DAT_ZAC)'
      '')
    Left = 566
    Top = 12
    ParamData = <
      item
        Name = 'VValuta'
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
      end>
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 416
    Top = 184
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 424
    Top = 192
  end
  object sqlStoritveGosta_mssql: TFDQuery
    OnCalcFields = sqlStoritveGostaCalcFields
    MasterSource = dmListe.dsSQL_PrijaveABC
    MasterFields = 'PRIJAVA_ID'
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      '       VRSTA_STORITVE.NAZIV as Vrsta,STORITEV.NAZIV as Storitev,'
      '       PREMESTITEV.OBLIKA_STORITVE,'
      '       SUM( CASE WHEN PREMESTITEV.OBLIKA_STORITVE = 1'
      
        #9'        THEN ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) - RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1)'
      #9#9#9'ELSE PREMESTITEV.KOLICINA END ) as Kolicina,'
      '       sum( CASE WHEN PREMESTITEV.OBLIKA_STORITVE = 1'
      
        #9'        THEN ROUND(CAST(PREMESTITEV.DAT_KON AS FLOAT),0,1) - RO' +
        'UND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1)'
      #9#9#9'ELSE PREMESTITEV.KOLICINA END'
      
        '            * CASE PREMESTITEV.VALUTA_ID WHEN :VValuta THEN PREM' +
        'ESTITEV.CENA_SIT  ELSE PREMESTITEV.CENA_VLT END ) as Znesek,'
      '     PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,'
      '       PREMESTITEV.NAC_OBR_STORITEV, GETDATE() as Datum'
      
        'from   PREMESTITEV  LEFT OUTER JOIN VRSTA_STORITVE ON PREMESTITE' +
        'V.VRSTA_STORITVE=VRSTA_STORITVE.VRSTA_STORITVE LEFT OUTER JOIN S' +
        'TORITEV ON PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID ,VALUTA'
      ' WHERE'
      '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE  and'
      '    PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID and'
      '      PREMESTITEV.VRSTA_STORITVE > 4 and'
      '      PREMESTITEV.PRIJAVA_ID = :PRIJAVA_ID'
      'group by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID,'
      
        '         VRSTA_STORITVE.NAZIV,STORITEV.NAZIV,PREMESTITEV.OBLIKA_' +
        'STORITVE,'
      
        '         PREMESTITEV.VALUTA_ID,VALUTA.OZNAKA,PREMESTITEV.NAC_OBR' +
        '_STORITEV'
      'order by PREMESTITEV.VRSTA_STORITVE,PREMESTITEV.STORITEV_ID'
      '')
    Left = 682
    Top = 12
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
        ParamType = ptInput
      end>
  end
end
