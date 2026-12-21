object frmQR_Slip: TfrmQR_Slip
  Left = 0
  Top = 0
  Caption = 'frmQR_Slip'
  ClientHeight = 804
  ClientWidth = 1207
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
  object QuickRep1: TQuickRep
    Left = 32
    Top = 30
    Width = 794
    Height = 1123
    ShowingPreview = False
    DataSet = sqlPriloge
    Font.Charset = DEFAULT_CHARSET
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
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 96
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        254.000000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object QRLabel9: TQRLabel
        Left = 15
        Top = 12
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          31.750000000000000000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Dokument'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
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
      object QRDBText2: TQRDBText
        Left = 110
        Top = 35
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          291.041666666666700000
          92.604166666666670000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'RACUN_ID'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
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
      object QRShape2: TQRShape
        Left = 0
        Top = 80
        Width = 718
        Height = 5
        Size.Values = (
          13.229166666666670000
          0.000000000000000000
          211.666666666666700000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 15
        Top = 35
        Width = 84
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          92.604166666666670000
          222.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilka ra'#269'una'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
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
      object QRDBText1: TQRDBText
        Left = 110
        Top = 12
        Width = 76
        Height = 17
        Size.Values = (
          44.979166666666670000
          291.041666666666700000
          31.750000000000000000
          201.083333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'DOKUMENT_ID'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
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
      object QRLabel2: TQRLabel
        Left = 15
        Top = 58
        Width = 56
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          153.458333333333300000
          148.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ime gosta'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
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
      object QRDBText3: TQRDBText
        Left = 110
        Top = 58
        Width = 64
        Height = 17
        Size.Values = (
          44.979166666666670000
          291.041666666666700000
          153.458333333333300000
          169.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'IME_GOSTA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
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
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 134
      Width = 718
      Height = 31
      AlignToBottom = False
      BeforePrint = QRBand2BeforePrint
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial Narrow CE'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        82.020833333333330000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRMemo1: TQRMemo
        Left = 40
        Top = 10
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          105.833333333333300000
          26.458333333333330000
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
    end
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 165
      Width = 718
      Height = 15
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        39.687500000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand2
      PrintOrder = cboAfterParent
      object QRShape1: TQRShape
        Left = 0
        Top = 1
        Width = 718
        Height = 5
        Size.Values = (
          13.229166666666670000
          0.000000000000000000
          2.645833333333333000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object sqlPriloge: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select RACUNI.DOKUMENT_ID,'
      '       RP.RACUN_ID, RP.RACUN_ZAP,'
      
        '       CASE RACUNI.GOST_ID WHEN 0 THEN RACUNI.NAZIV_GOST ELSE ca' +
        'se coalesce(RACUNI.NAZIV_GOST,'#39#39') when '#39#39' then GOST.NAZIV else R' +
        'ACUNI.NAZIV_GOST||'#39' / '#39'||GOST.NAZIV end END  as IME_GOSTA,'
      '       S.SLIP_PRINT, S.SLIP_PRINTS'
      'from RACUNI_PLACILA RP'
      
        '     inner join RACUNI on RACUNI.RACUN_ID = RP.RACUN_ID and RACU' +
        'NI.RACUN_ZAP = RP.RACUN_ZAP'
      '     inner join SLIP_EMA S on S.STEVILKA_RACUNA = RP.RACUN_ID'
      
        '                          and S.POZICIJA_ID = RP.STEVILKA_RACUNA' +
        '_EMA'
      '     left outer join GOST on GOST.GOST_ID = RACUNI.GOST_ID'
      'where RP.RACUN_ID = :Rac'
      '  and RP.RACUN_ZAP = :Zap'
      '  and RP.STEVILKA_RACUNA_EMA is not null')
    Left = 622
    Top = 236
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        ParamType = ptInput
        Value = '177908'
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        ParamType = ptInput
        Value = '0'
      end>
    object sqlPrilogeDOKUMENT_ID: TStringField
      FieldName = 'DOKUMENT_ID'
      Origin = 'DOKUMENT_ID'
    end
    object sqlPrilogeRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
      Origin = 'RACUN_ID'
      Required = True
    end
    object sqlPrilogeRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
      Origin = 'RACUN_ZAP'
      Required = True
    end
    object sqlPrilogeIME_GOSTA: TStringField
      FieldName = 'IME_GOSTA'
      Origin = 'IME_GOSTA'
      Size = 153
    end
    object sqlPrilogeSLIP_PRINT: TStringField
      FieldName = 'SLIP_PRINT'
      Origin = 'SLIP_PRINT'
      Size = 4000
    end
    object sqlPrilogeSLIP_PRINTS: TStringField
      FieldName = 'SLIP_PRINTS'
      Origin = 'SLIP_PRINTS'
      Size = 4000
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 600
    Top = 408
  end
end
