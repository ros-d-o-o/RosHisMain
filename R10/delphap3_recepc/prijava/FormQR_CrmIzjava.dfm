object frmCrmIzjava: TfrmCrmIzjava
  Left = 0
  Top = 0
  Caption = 'frmCrmIzjava'
  ClientHeight = 674
  ClientWidth = 824
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 2
    Top = 0
    Width = 794
    Height = 1123
    ShowingPreview = False
    BeforePrint = QuickRep1BeforePrint
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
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
    object Slika1: TQRImage
      Left = 0
      Top = 2
      Width = 794
      Height = 210
      Size.Values = (
        555.625000000000000000
        0.000000000000000000
        5.291666666666667000
        2100.791666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Center = True
      Stretch = True
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 191
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        505.354166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRDBText1: TQRDBText
        Left = 130
        Top = 40
        Width = 450
        Height = 20
        Size.Values = (
          52.916666666666670000
          343.958333333333300000
          105.833333333333300000
          1190.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = sqlIzjava
        DataField = 'NASLOV'
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRMemo1: TQRMemo
        Left = 30
        Top = 110
        Width = 644
        Height = 21
        Size.Values = (
          55.562500000000000000
          79.375000000000000000
          291.041666666666700000
          1703.916666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial Narrow CE'
        Font.Style = []
        ParentFont = False
        Transparent = False
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
    end
    object Slika2: TQRImage
      Left = 0
      Top = 913
      Width = 794
      Height = 213
      Size.Values = (
        563.562500000000000000
        0.000000000000000000
        2415.645833333333000000
        2100.791666666667000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      ActiveInPreview = False
      Center = True
      Stretch = True
    end
  end
  object sqlIzjava: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select * from CRM_IZJAVA'
      'where ID = :ID_izjava'
      '  and JEzik_SK = :JZ_izjava')
    Left = 102
    Top = 18
    ParamData = <
      item
        Name = 'ID_izjava'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'JZ_izjava'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
    object sqlIzjavaID: TFloatField
      FieldName = 'ID'
    end
    object sqlIzjavaJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
    end
    object sqlIzjavaNASLOV: TStringField
      FieldName = 'NASLOV'
      Size = 255
    end
    object sqlIzjavaTEKST: TMemoField
      FieldName = 'TEKST'
      Origin = 'TEKST'
      BlobType = ftOraClob
    end
  end
end
