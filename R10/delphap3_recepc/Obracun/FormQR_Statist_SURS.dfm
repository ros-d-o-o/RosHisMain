object frmQRStat_SURS: TfrmQRStat_SURS
  Left = 202
  Top = 107
  Width = 818
  Height = 368
  HorzScrollBar.Range = 1200
  VertScrollBar.Position = 32
  VertScrollBar.Range = 2000
  Caption = 'frmQRStat_SURS'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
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
    Top = -32
    Width = 794
    Height = 1123
    ShowingPreview = False
    DataSet = SQL_Stat_SURS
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
      Left = 38
      Top = 38
      Width = 718
      Height = 121
      Frame.Width = 0
      AlignToBottom = False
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
        Size.Values = (
          44.979166666666670000
          1711.854166666667000000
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
        FontSize = 8
      end
      object Naslov: TQRLabel
        Left = 232
        Top = 30
        Width = 283
        Height = 17
        Size.Values = (
          44.979166666666670000
          613.833333333333300000
          79.375000000000000000
          748.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'MESE'#268'NO PORO'#268'ILO ZA STATISTI'#268'NI URAD'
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
        Left = 8
        Top = 112
        Width = 681
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          296.333333333333300000
          1801.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 160
        Top = 96
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          423.333333333333300000
          254.000000000000000000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv dr'#382'ave'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 488
        Top = 96
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          1291.166666666667000000
          254.000000000000000000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Prijave'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 64
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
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
        Left = 48
        Top = 64
        Width = 71
        Height = 16
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          169.333333333333300000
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
      object QRLabel4: TQRLabel
        Left = 48
        Top = 96
        Width = 36
        Height = 17
        Size.Values = (
          44.979166666666670000
          127.000000000000000000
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
      object QRLabel10: TQRLabel
        Left = 576
        Top = 96
        Width = 37
        Height = 17
        Size.Values = (
          44.979166666666670000
          1524.000000000000000000
          254.000000000000000000
          97.895833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'No'#269'itve'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 264
        Top = 46
        Width = 24
        Height = 17
        Size.Values = (
          44.979166666666670000
          698.500000000000000000
          121.708333333333300000
          63.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Od : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object DatumOd: TQRLabel
        Left = 288
        Top = 46
        Width = 45
        Height = 17
        Size.Values = (
          44.979166666666670000
          762.000000000000000000
          121.708333333333300000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumOd'
        Color = clWhite
        OnPrint = DatumOdPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 360
        Top = 46
        Width = 22
        Height = 17
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          121.708333333333300000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'do : '
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object DatumDo: TQRLabel
        Left = 384
        Top = 46
        Width = 44
        Height = 17
        Size.Values = (
          44.979166666666670000
          1016.000000000000000000
          121.708333333333300000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'DatumDo'
        Color = clWhite
        OnPrint = DatumDoPrint
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 38
      Top = 183
      Width = 718
      Height = 24
      Frame.Width = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object Drzava: TQRDBText
        Left = 48
        Top = 4
        Width = 95
        Height = 17
        Size.Values = (
          44.979166666666670000
          127.000000000000000000
          10.583333333333330000
          251.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = SQL_Stat_SURS
        DataField = 'DRZAVA_ID_SURS'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Naziv: TQRDBText
        Left = 160
        Top = 4
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          423.333333333333300000
          10.583333333333330000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = SQL_Stat_SURS
        DataField = 'NAZIV_SURS'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Priave: TQRDBText
        Left = 456
        Top = 4
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          10.583333333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = SQL_Stat_SURS
        DataField = 'STEV_PRIJAV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object Nocitve: TQRDBText
        Left = 552
        Top = 4
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1460.500000000000000000
          10.583333333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = SQL_Stat_SURS
        DataField = 'STEV_NOCITEV'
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
      Left = 38
      Top = 288
      Width = 718
      Height = 24
      Frame.Width = 0
      AlignToBottom = False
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
        Size.Values = (
          44.979166666666670000
          1645.708333333333000000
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
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 247
      Width = 718
      Height = 41
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.479166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel3: TQRLabel
        Left = 24
        Top = 19
        Width = 43
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          50.270833333333330000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SKUPAJ'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object QRShape2: TQRShape
        Left = 8
        Top = 13
        Width = 681
        Height = 4
        Size.Values = (
          10.583333333333330000
          21.166666666666670000
          34.395833333333330000
          1801.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRExpr3: TQRExpr
        Left = 456
        Top = 19
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          50.270833333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SQL_Stat_SURS.STEV_PRIJAV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 552
        Top = 19
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1460.500000000000000000
          50.270833333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SQL_Stat_SURS.STEV_NOCITEV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object NogaKategorije: TQRBand
      Left = 38
      Top = 207
      Width = 718
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel1: TQRLabel
        Left = 40
        Top = 4
        Width = 38
        Height = 16
        Size.Values = (
          42.333333333333330000
          105.833333333333300000
          10.583333333333330000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Skupaj'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object QRExpr1: TQRExpr
        Left = 456
        Top = 4
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1206.500000000000000000
          10.583333333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SQL_Stat_SURS.STEV_PRIJAV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 552
        Top = 4
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1460.500000000000000000
          10.583333333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        Master = QuickReport
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(SQL_Stat_SURS.STEV_NOCITEV)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object GroupKategorija: TQRGroup
      Left = 38
      Top = 159
      Width = 718
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'KATEGORIJA_ID'
      FooterBand = NogaKategorije
      Master = QuickReport
      ReprintOnNewPage = False
      object NazivKat: TQRLabel
        Left = 24
        Top = 5
        Width = 46
        Height = 16
        Size.Values = (
          42.333333333333330000
          63.500000000000000000
          13.229166666666670000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NazivKat'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = NazivKatPrint
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
  end
  object SQL_Stat_SURS: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT DRZAVA.DRZAVA_ID_SURS, DRZAVA.NAZIV_SURS,SINT_GOSTI.KATEG' +
        'ORIJA_ID,'
      '       SUM(SINT_GOSTI.STEV_PRIJAV) as Stev_prijav,'
      '       SUM(SINT_GOSTI.STEV_NOCITEV) as Stev_nocitev'
      'FROM SINT_GOSTI, DRZAVA'
      'WHERE SINT_GOSTI.OBRAT_ID=:Obrat AND'
      '      SINT_GOSTI.DATUM>=:OdDatum AND'
      '      SINT_GOSTI.DATUM<=:DoDatum AND'
      '      SINT_GOSTI.DRZAVA_ID=DRZAVA.DRZAVA_ID(+)'
      'GROUP BY DRZAVA.DRZAVA_ID_SURS,'
      '         DRZAVA.NAZIV_SURS,'
      '         SINT_GOSTI.KATEGORIJA_ID'
      'ORDER BY SINT_GOSTI.KATEGORIJA_ID,DRZAVA.DRZAVA_ID_SURS')
    Left = 136
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 35796d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 35797d
      end>
    object SQL_Stat_SURSKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object SQL_Stat_SURSDRZAVA_ID_SURS: TFloatField
      FieldName = 'DRZAVA_ID_SURS'
    end
    object SQL_Stat_SURSNAZIV_SURS: TStringField
      FieldName = 'NAZIV_SURS'
      Size = 40
    end
    object SQL_Stat_SURSSTEV_PRIJAV: TFloatField
      FieldName = 'STEV_PRIJAV'
    end
    object SQL_Stat_SURSSTEV_NOCITEV: TFloatField
      FieldName = 'STEV_NOCITEV'
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 392
    Top = 168
  end
  object QRExcelFilter1: TQRExcelFilter
    TextEncoding = DefaultEncoding
    UseXLColumns = False
    Left = 400
    Top = 176
  end
end
