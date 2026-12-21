object frmVocher: TfrmVocher
  Left = 0
  Top = 0
  Caption = 'frmVocher'
  ClientHeight = 866
  ClientWidth = 849
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object qrListek: TQuickRep
    Left = 0
    Top = 0
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = qrListekBeforePrint
    DataSet = sqlListek_All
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
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PrevInitialZoom = qrZoomToFit
    object Slika1: TQRImage
      Left = 0
      Top = 2
      Width = 794
      Height = 210
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        555.625000000000000000
        0.000000000000000000
        5.291666666666667000
        2100.791666666667000000)
      Center = True
      Stretch = True
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 254
      Width = 718
      Height = 51
      Frame.Color = clBlack
      Frame.DrawTop = False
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
        134.937500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object LAI: TQRLabel
        Left = 2
        Top = 10
        Width = 21
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          26.458333333333330000
          55.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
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
        WordWrap = True
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 360
        Top = 11
        Width = 51
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          952.500000000000000000
          29.104166666666670000
          134.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'POPUST'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 491
        Top = 11
        Width = 53
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1299.104166666667000000
          29.104166666666670000
          140.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'DAT_DO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 53
        Top = 10
        Width = 125
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          140.229166666666700000
          26.458333333333330000
          330.729166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'NAZIV_STORITVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 53
        Top = 29
        Width = 447
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          140.229166666666700000
          76.729166666666680000
          1182.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'OPIS_STORITVE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 419
        Top = 11
        Width = 25
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1108.604166666667000000
          29.104166666666670000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'KOL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 189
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
        500.062500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object LNaslov: TQRLabel
        Left = 53
        Top = 104
        Width = 36
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          140.229166666666700000
          275.166666666666700000
          95.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Hotel'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        OnPrint = LNaslovPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 53
        Top = 152
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          140.229166666666700000
          402.166666666666700000
          291.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'NAZIV_PAKETA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 53
        Top = 128
        Width = 97
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          140.229166666666700000
          338.666666666666700000
          256.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = sqlListek_All
        DataField = 'IME_NOSILCA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel7: TQRLabel
        Left = 2
        Top = 128
        Width = 32
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          338.666666666666700000
          84.666666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Gost:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 2
        Top = 152
        Width = 38
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          402.166666666666700000
          100.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Paket:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OpisGlava_1: TQRLabel
        Left = 12
        Top = 1
        Width = 62
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          31.750000000000000000
          2.645833333333333000
          164.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Glava_1'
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
      object OpisGlava_2: TQRLabel
        Left = 12
        Top = 22
        Width = 62
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          31.750000000000000000
          58.208333333333330000
          164.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Glava_2'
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
      object OpisGlava_3: TQRLabel
        Left = 12
        Top = 42
        Width = 47
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          31.750000000000000000
          111.125000000000000000
          124.354166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Glava_3'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object OpisGlava_4: TQRLabel
        Left = 12
        Top = 60
        Width = 47
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          31.750000000000000000
          158.750000000000000000
          124.354166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Glava_4'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object lblE_mail: TQRLabel
        Left = 408
        Top = 24
        Width = 50
        Height = 18
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          47.625000000000000000
          1079.500000000000000000
          63.500000000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'E-mail : '
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object ZiroRac: TQRLabel
        Left = 408
        Top = 42
        Width = 166
        Height = 18
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          47.625000000000000000
          1079.500000000000000000
          111.125000000000000000
          439.208333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #381'iro ra'#269'un: 51800-601-25440'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object DavcStev: TQRLabel
        Left = 408
        Top = 60
        Width = 140
        Height = 18
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          47.625000000000000000
          1079.500000000000000000
          158.750000000000000000
          370.416666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'ID za DDV: SI72798696'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 2
        Top = 104
        Width = 35
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          275.166666666666700000
          92.604166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Hotel:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object ColumnHeaderBand1: TQRBand
      Left = 38
      Top = 227
      Width = 718
      Height = 27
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
        71.437500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
      object QRLabel4: TQRLabel
        Left = 491
        Top = 6
        Width = 66
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1299.104166666667000000
          15.875000000000000000
          174.625000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Veljavnost:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 53
        Top = 6
        Width = 53
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          140.229166666666700000
          15.875000000000000000
          140.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Voucher:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 2
        Top = 6
        Width = 18
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          15.875000000000000000
          47.625000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #352't:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 419
        Top = 6
        Width = 50
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1108.604166666667000000
          15.875000000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'Koli'#269'ina:'
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape1: TQRShape
        Left = 2
        Top = 23
        Width = 565
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          5.291666666666667000
          60.854166666666680000
          1494.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object Slika2: TQRImage
      Left = 0
      Top = 913
      Width = 794
      Height = 213
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        563.562500000000000000
        0.000000000000000000
        2415.645833333333000000
        2100.791666666667000000)
      Center = True
      Stretch = True
    end
  end
  object sqlListek: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select GOST.GOST_ID ID, GOST.NAZIV as IME_NOSILCA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2,'
      
        '       case when L.POPUST_ODS<>0 then TO_CHAR(L.POPUST_ODS) || '#39 +
        '%'#39' else '#39#39' end POPUST,'
      '       1.0 KOL'
      'from ('
      'select PR.PRIJAVA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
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
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PREMESTITEV PR, PREMESTITEV PRD, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PRD.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = SB.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC) and PR.DAT_KON'
      '  and PRD.IZPIS_DANE = 0'
      '  and PRD.VRSTA_STORITVE >= 5'
      '  and PR.PRIJAVA_ID = PRD.PRIJAVA_ID'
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
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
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
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, PR' +
        'EMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.IZPIS_DANE = 1'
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
      'order by L.STOR_VS, L.STOR_ID, L.POPUST_ODS'
      '')
    Left = 348
    Top = 19
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
        Value = '373469'
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end>
  end
  object sqlListek_All: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select GOST.GOST_ID ID, GOST.NAZIV as IME_NOSILCA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2,'
      
        '       case when L.POPUST_ODS<>0 then TO_CHAR(L.POPUST_ODS) || '#39 +
        '%'#39' else '#39#39' end POPUST,'
      '       1.0 KOL'
      'from ('
      'select PR.PRIJAVA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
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
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PREMESTITEV PR, PREMESTITEV PRD, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PRD.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = SB.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC) and PR.DAT_KON'
      '  and PRD.IZPIS_DANE = 0'
      '  and PRD.VRSTA_STORITVE >= 5'
      '  and PR.PRIJAVA_ID = PRD.PRIJAVA_ID'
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
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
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
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STORITEV SO, PR' +
        'EMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.IZPIS_DANE = 1'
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
      'order by L.STOR_VS, L.STOR_ID, L.POPUST_ODS'
      '')
    Left = 222
    Top = 17
    ParamData = <
      item
        DataType = ftString
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
        Value = '373469'
      end
      item
        DataType = ftString
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftString
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end>
    object sqlListek_AllID: TFloatField
      FieldName = 'ID'
    end
    object sqlListek_AllIME_NOSILCA: TStringField
      FieldName = 'IME_NOSILCA'
      Size = 50
    end
    object sqlListek_AllBIV_VS: TFloatField
      FieldName = 'BIV_VS'
    end
    object sqlListek_AllBIV_ID: TFloatField
      FieldName = 'BIV_ID'
    end
    object sqlListek_AllNAZIV_PAKETA: TStringField
      FieldName = 'NAZIV_PAKETA'
      Size = 50
    end
    object sqlListek_AllDAT_OD: TDateTimeField
      FieldName = 'DAT_OD'
    end
    object sqlListek_AllDAT_DO: TDateTimeField
      FieldName = 'DAT_DO'
    end
    object sqlListek_AllVELJA: TDateTimeField
      FieldName = 'VELJA'
    end
    object sqlListek_AllSTOR_VS: TFloatField
      FieldName = 'STOR_VS'
    end
    object sqlListek_AllSTOR_ID: TFloatField
      FieldName = 'STOR_ID'
    end
    object sqlListek_AllNAZIV_STORITVE: TStringField
      FieldName = 'NAZIV_STORITVE'
      Size = 50
    end
    object sqlListek_AllOPIS_STORITVE: TStringField
      FieldName = 'OPIS_STORITVE'
      Size = 255
    end
    object sqlListek_AllBC_1: TStringField
      FieldName = 'BC_1'
    end
    object sqlListek_AllBC_2: TStringField
      FieldName = 'BC_2'
    end
    object sqlListek_AllPOPUST: TStringField
      FieldName = 'POPUST'
      Size = 41
    end
    object sqlListek_AllKOL: TFloatField
      FieldName = 'KOL'
    end
  end
  object sqlListek_skup: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select CASE WHEN L.REZERVACIJA_ID<>0 THEN L.REZERVACIJA_ID ELSE ' +
        'L.PRIJAVA_ID END ID,'
      '       NVL(PARTNER.NAZIV, GOST.NAZIV) IME_NOSILCA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2,'
      
        '       case when L.POPUST_ODS<>0 then TO_CHAR(L.POPUST_ODS) || '#39 +
        '%'#39' else '#39#39' end POPUST,'
      '       L.KOL'
      'from ('
      
        'select Min(L.PRIJAVA_ID) PRIJAVA_ID, L.SKUPINA_ID, L.REZERVACIJA' +
        '_ID,'
      '       L.BIV_VS, L.BIV_ID, L.BIV_NAZIV,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO VELJA,'
      '       L.STOR_VS, L.STOR_ID, L.STOR_NAZIV,'
      '       L.BC_1, L.BC_2, POPUST_ODS,'
      '       count(1) KOL'
      'from ('
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PRIJAVA P, PREMESTITEV PR, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and P.REZERVACIJA_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PRIJAVA P, PREMESTITEV PR, PREMESTITEV PRD, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PRD.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = SB.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC) and PR.DAT_KON'
      '  and PRD.IZPIS_DANE = 0'
      '  and PRD.VRSTA_STORITVE >= 5'
      '  and PR.PRIJAVA_ID = PRD.PRIJAVA_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and P.REZERVACIJA_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, D.DATUM VELJ' +
        'A,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PRIJAVA P, PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STOR' +
        'ITEV SO, DATUM D'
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
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and P.REZERVACIJA_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PRD.DAT_ZAC ' +
        'VELJA,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PRIJAVA P, PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STOR' +
        'ITEV SO, PREMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.IZPIS_DANE = 1'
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
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and P.REZERVACIJA_ID = :P_ID'
      ') L'
      'group by'
      '       L.SKUPINA_ID, L.REZERVACIJA_ID,'
      '       L.BIV_VS, L.BIV_ID, L.BIV_NAZIV,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO,'
      '       L.STOR_VS, L.STOR_ID, L.STOR_NAZIV,'
      '       L.BC_1, L.BC_2, POPUST_ODS'
      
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
      '    left outer join PARTNER on L.SKUPINA_ID = PARTNER.PARTNER_ID'
      '    left outer join PRIJAVA on L.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '    left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'order by L.STOR_VS, L.STOR_ID, L.POPUST_ODS'
      ''
      ''
      '')
    Left = 560
    Top = 15
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
        Value = '373469'
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end>
  end
  object sqlListek_soba: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select CASE WHEN L.REZERVACIJA_ID<>0 THEN L.REZERVACIJA_ID ELSE ' +
        'L.PRIJAVA_ID END ID,'
      '       NVL(PARTNER.NAZIV, GOST.NAZIV) IME_NOSILCA,'
      '       L.BIV_VS, L.BIV_ID,'
      '       NVL(SNB.NAZIV, L.BIV_NAZIV) as NAZIV_PAKETA,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO VELJA,'
      '       L.STOR_VS, L.STOR_ID,'
      '       NVL(SNS.NAZIV, L.STOR_NAZIV) as NAZIV_STORITVE,'
      '       SNS.NAZIV_REZ OPIS_STORITVE,'
      '       L.BC_1, L.BC_2,'
      
        '       case when L.POPUST_ODS<>0 then TO_CHAR(L.POPUST_ODS) || '#39 +
        '%'#39' else '#39#39' end POPUST,'
      '       L.KOL'
      'from ('
      
        'select Min(L.PRIJAVA_ID) PRIJAVA_ID, L.SKUPINA_ID, L.REZERVACIJA' +
        '_ID,'
      '       L.BIV_VS, L.BIV_ID, L.BIV_NAZIV,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO VELJA,'
      '       L.STOR_VS, L.STOR_ID, L.STOR_NAZIV,'
      '       L.BC_1, L.BC_2, POPUST_ODS,'
      '       count(1) KOL'
      'from ('
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PRIJAVA P, PREMESTITEV PR, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PR.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PR.STORITEV_ID = SB.STORITEV_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and PR.PROSTOR_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      '       0 as BIV_VS, 0 as BIV_ID, '#39#39' as BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PR.DAT_KON V' +
        'ELJA,'
      
        '       SB.VRSTA_STORITVE STOR_VS, SB.STORITEV_ID STOR_ID, SB.NAZ' +
        'IV STOR_NAZIV,'
      '       SB.BC_1, SB.BC_2, PR.POPUST_ODS'
      'from PRIJAVA P, PREMESTITEV PR, PREMESTITEV PRD, STORITEV SB'
      'where SB.LISTEK = 1'
      '  and PRD.VRSTA_STORITVE = SB.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = SB.STORITEV_ID'
      '  and PRD.DAT_ZAC between Trunc(PR.DAT_ZAC) and PR.DAT_KON'
      '  and PRD.IZPIS_DANE = 0'
      '  and PRD.VRSTA_STORITVE >= 5'
      '  and PR.PRIJAVA_ID = PRD.PRIJAVA_ID'
      '  and Trunc(PR.DAT_ZAC) < PR.DAT_KON'
      '  and PR.STATUS = :Status'
      '  and PR.VRSTA_STORITVE = 3'
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and PR.PROSTOR_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, D.DATUM VELJ' +
        'A,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PRIJAVA P, PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STOR' +
        'ITEV SO, DATUM D'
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
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and PR.PROSTOR_ID = :P_ID'
      'union all'
      
        'select P.PRIJAVA_ID, nvl(P.SKUPINA_ID,0) SKUPINA_ID, P.REZERVACI' +
        'JA_ID,'
      
        '       SB.VRSTA_STORITVE BIV_VS, SB.STORITEV_ID BIV_ID, SB.NAZIV' +
        ' BIV_NAZIV,'
      
        '       Trunc(PR.DAT_ZAC) DAT_OD, PR.DAT_KON DAT_DO, PRD.DAT_ZAC ' +
        'VELJA,'
      
        '       SO.VRSTA_STORITVE STOR_VS, SO.STORITEV_ID STOR_ID, SO.NAZ' +
        'IV STOR_NAZIV,'
      '       SO.BC_1, SO.BC_2, PR.POPUST_ODS'
      
        'from PRIJAVA P, PREMESTITEV PR, STORITEV SB, CENIK_SEST CS, STOR' +
        'ITEV SO, PREMESTITEV PRD'
      'where PRD.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '  and PRD.STORITEV_ID = CS.STORITEV_ID'
      '  and PRD.IZPIS_DANE = 1'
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
      '  and P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '  and P.PRIJAVLJEN = '#39'D'#39
      '  and PR.PROSTOR_ID = :P_ID'
      ') L'
      'group by'
      '       L.SKUPINA_ID, L.REZERVACIJA_ID,'
      '       L.BIV_VS, L.BIV_ID, L.BIV_NAZIV,'
      '       L.DAT_OD, L.DAT_DO, L.DAT_DO,'
      '       L.STOR_VS, L.STOR_ID, L.STOR_NAZIV,'
      '       L.BC_1, L.BC_2, POPUST_ODS'
      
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
      '    left outer join PARTNER on L.SKUPINA_ID = PARTNER.PARTNER_ID'
      '    left outer join PRIJAVA on L.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '    left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      'order by L.STOR_VS, L.STOR_ID, L.POPUST_ODS'
      ''
      ''
      '')
    Left = 656
    Top = 11
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
        Value = '373469'
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Status'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'P_ID'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'JS'
        ParamType = ptUnknown
      end>
  end
end
