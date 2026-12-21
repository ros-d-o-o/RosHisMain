object FrmPrintZasedPoTipih: TFrmPrintZasedPoTipih
  Left = 0
  Top = 134
  Caption = 'FrmPrintZasedPoTipih'
  ClientHeight = 348
  ClientWidth = 1016
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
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
    Font.Height = -13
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
      50.000000000000000000
      50.000000000000000000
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
      Left = 19
      Top = 38
      Width = 1085
      Height = 113
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = PageHeaderBeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        298.979166666666700000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object Datum: TQRLabel
        Left = 106
        Top = 78
        Width = 41
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          206.375000000000000000
          108.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 366
        Top = 38
        Width = 45
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          968.375000000000000000
          100.541666666666700000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Od dne : '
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
      object QRLabel5: TQRLabel
        Left = 486
        Top = 38
        Width = 44
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1285.875000000000000000
          100.541666666666700000
          116.416666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Do dne : '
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
      object OdDatuma: TQRLabel
        Left = 414
        Top = 38
        Width = 51
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1095.375000000000000000
          100.541666666666700000
          134.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'OdDatuma'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        OnPrint = OdDatumaPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object DoDatuma: TQRLabel
        Left = 534
        Top = 38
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
          100.541666666666700000
          134.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'OdDatuma'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        OnPrint = DoDatumaPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 0
        Top = 40
        Width = 45
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          0.000000000000000000
          105.833333333333300000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Obrat : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object NazivObrata: TQRLabel
        Left = 40
        Top = 40
        Width = 82
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          105.833333333333300000
          105.833333333333300000
          216.958333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'NazivObrata'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = NazivObrataPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Naslov: TQRLabel
        Left = 344
        Top = 18
        Width = 242
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          910.166666666666700000
          47.625000000000000000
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
        Left = 548
        Top = 18
        Width = 120
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1449.916666666667000000
          47.625000000000000000
          317.500000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '- proste kapacitete'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        OnPrint = QRLabel3Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Dan: TQRLabel
        Left = 106
        Top = 95
        Width = 41
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          251.354166666666700000
          108.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Datum'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageFooter: TQRBand
      Left = 19
      Top = 273
      Width = 1085
      Height = 40
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = True
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData1: TQRSysData
        Left = 968
        Top = 16
        Width = 117
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          2561.166666666667000000
          42.333333333333330000
          309.562500000000000000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = 'Tiskano '
        Transparent = False
        FontSize = 10
      end
    end
    object Detail: TQRBand
      Left = 19
      Top = 179
      Width = 1085
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      BeforePrint = DetailBeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object Soba: TQRLabel
        Left = 0
        Top = 2
        Width = 100
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          0.000000000000000000
          5.291666666666667000
          264.583333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Soba'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Tip_zasedenosti: TQRLabel
        Left = 106
        Top = 2
        Width = 121
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          5.291666666666667000
          320.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Tip_zasedenosti'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape2: TQRShape
        Left = 100
        Top = 0
        Width = 5
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          264.583333333333300000
          0.000000000000000000
          13.229166666666670000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRGroup1: TQRGroup
      Left = 19
      Top = 151
      Width = 1085
      Height = 28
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
        74.083333333333330000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'sqlZasedTipi.NAZIV_KAT'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRDBText1: TQRDBText
        Left = 0
        Top = 8
        Width = 73
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          21.166666666666670000
          193.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlZasedTipi
        DataField = 'NAZIV_KAT'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRBand1: TQRBand
      Left = 19
      Top = 203
      Width = 1085
      Height = 35
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel1: TQRLabel
        Left = 2
        Top = 8
        Width = 45
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          5.291666666666667000
          21.166666666666670000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Skupaj'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Tip_zasedenosti_kat: TQRLabel
        Left = 106
        Top = 8
        Width = 121
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          21.166666666666670000
          320.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Tip_zasedenosti'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape3: TQRShape
        Left = 100
        Top = 0
        Width = 5
        Height = 35
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          92.604166666666670000
          264.583333333333300000
          0.000000000000000000
          13.229166666666670000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand2: TQRBand
      Left = 19
      Top = 238
      Width = 1085
      Height = 35
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRBand2BeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        92.604166666666670000
        2870.729166666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel2: TQRLabel
        Left = 2
        Top = 8
        Width = 82
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          5.291666666666667000
          21.166666666666670000
          216.958333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Skupaj obrat'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object Tip_zasedenosti_obr: TQRLabel
        Left = 106
        Top = 8
        Width = 121
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          280.458333333333300000
          21.166666666666670000
          320.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Tip_zasedenosti'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Courier'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
  end
  object sqlZasedTipi: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV as Naziv_KAT, TIP_PROSTOR.NAZIV as Naziv' +
        '_TIP,'
      
        '       INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, KATEGORIJA.KATEGOR' +
        'IJA_ID,'
      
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
      'FROM INVERTI,TIP_PROSTOR,KATEGORIJA'
      'WHERE TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr'
      
        'ORDER BY KATEGORIJA.KATEGORIJA_ID,INVERTI.TIP_PROSTOR_ID,INVERTI' +
        '.DATUM'
      '')
    Left = 474
    Top = 10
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
    object sqlZasedTipiTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlZasedTipiZASED: TFloatField
      FieldName = 'ZASED'

    end
    object sqlZasedTipiREZERV: TFloatField
      FieldName = 'REZERV'

    end
    object sqlZasedTipiPROSTO: TFloatField
      FieldName = 'PROSTO'

    end
    object sqlZasedTipiNAZIV_KAT: TStringField
      FieldName = 'NAZIV_KAT'

      Size = 30
    end
    object sqlZasedTipiNAZIV_TIP: TStringField
      FieldName = 'NAZIV_TIP'

      Size = 30
    end
    object sqlZasedTipiKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'

    end
  end
  object sqlZased_kat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      
        '       SUM(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) A' +
        'S Zased,'
      
        '       SUM((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))' +
        ' AS Rezerv,'
      '       SUM(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ' +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_' +
        'LEZISC))) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ')) AS Prosto'
      'FROM INVERTI,TIP_PROSTOR,KATEGORIJA'
      'WHERE TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr AND'
      '      KATEGORIJA.KATEGORIJA_ID = :Kat'
      'GROUP BY INVERTI.DATUM'
      'ORDER BY INVERTI.DATUM'
      '')
    Left = 708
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
        DataType = ftInteger
        Name = 'Kat'
        ParamType = ptUnknown
      end>
    object sqlZased_katDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZased_katZASED: TFloatField
      FieldName = 'ZASED'
    end
    object sqlZased_katREZERV: TFloatField
      FieldName = 'REZERV'
    end
    object sqlZased_katPROSTO: TFloatField
      FieldName = 'PROSTO'
    end
  end
  object sqlZased_obr: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT INVERTI.DATUM,'
      
        '       SUM(INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.ZAS' +
        'EDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))) A' +
        'S Zased,'
      
        '       SUM((INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INVE' +
        'RTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_L' +
        'EZISC))) +'
      
        '           (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.PO' +
        'TRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC))))' +
        ' AS Rezerv,'
      '       SUM(INVERTI.KAPACITETA -'
      
        '           ((INVERTI.ZASEDENO + ((INVERTI.ZASEDENO_M + INVERTI.Z' +
        'ASEDENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ' +'
      
        '            (INVERTI.REZERVIRANO + ((INVERTI.REZERVIRANO_M + INV' +
        'ERTI.REZERVIRANO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_' +
        'LEZISC))) +'
      
        '            (INVERTI.POTRJENO + ((INVERTI.POTRJENO_M + INVERTI.P' +
        'OTRJENO_Z) / (TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)))' +
        ')) AS Prosto'
      'FROM INVERTI,TIP_PROSTOR,KATEGORIJA'
      'WHERE TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr'
      'GROUP BY INVERTI.DATUM'
      'ORDER BY INVERTI.DATUM'
      '')
    Left = 800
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
      end>
    object sqlZased_obrDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlZased_obrZASED: TFloatField
      FieldName = 'ZASED'
    end
    object sqlZased_obrREZERV: TFloatField
      FieldName = 'REZERV'
    end
    object sqlZased_obrPROSTO: TFloatField
      FieldName = 'PROSTO'
    end
  end
  object sqlTip_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT KATEGORIJA.NAZIV as Naziv_KAT, TIP_PROSTOR.NAZIV as Naziv' +
        '_TIP,'
      
        '       INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, KATEGORIJA.KATEGOR' +
        'IJA_ID,'
      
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
      'FROM INVERTI,TIP_PROSTOR,KATEGORIJA'
      'WHERE TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      '      INVERTI.PROSTOR_ID = 0 AND'
      
        '      INVERTI.DATUM >=:D_od AND INVERTI.DATUM <=:D_do AND INVERT' +
        'I.OBRAT_ID = :obr'
      ''
      '')
    Left = 568
    Top = 10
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
  object sqlTip_osnZ: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select KATEGORIJA.NAZIV as Naziv_KAT, TIP_PROSTOR.NAZIV as Naziv' +
        '_TIP,'
      
        '       INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, KATEGORIJA.KATEGOR' +
        'IJA_ID,'
      '       INVERTI.ZASED, INVERTI.REZERV, INVERTI.PROSTO'
      'FROM'
      '('
      'select INV.DATUM, INV.TIP_PROSTOR_ID,'
      
        '       SUM(ZASED) ZASED,  SUM(REZERV) REZERV, SUM(PROSTO - nvl(Z' +
        'AK.KOLIKO,0)) PROSTO'
      'FROM ('
      'SELECT INVERTI.DATUM, INVERTI.TIP_PROSTOR_ID, '
      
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
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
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
      
        'GROUP BY INV.DATUM, INV.TIP_PROSTOR_ID) INVERTI,TIP_PROSTOR,KATE' +
        'GORIJA  '#9'  '
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID '
      '  and TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '  and INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '')
    Left = 626
    Top = 10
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
