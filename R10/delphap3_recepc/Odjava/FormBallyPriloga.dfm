object frmQR_BallyPriloga: TfrmQR_BallyPriloga
  Left = 0
  Top = 0
  Caption = 'frmQR_BallyPriloga'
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
      BandType = rbPageHeader
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 79
      Width = 718
      Height = 190
      AlignToBottom = False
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
        502.708333333333300000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 0
        Top = 2
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          5.291666666666667000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'PRILOGA'
        Font.Charset = DEFAULT_CHARSET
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
      object QRDBText2: TQRDBText
        Left = 150
        Top = 20
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          52.916666666666670000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'RACUN_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 150
        Top = 38
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          100.541666666666700000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'NAZIV_PRIZE'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 150
        Top = 56
        Width = 89
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          148.166666666666700000
          235.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'CMP_VR_AWARD'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 150
        Top = 74
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          195.791666666666700000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'CMP_TOCKE'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 150
        Top = 92
        Width = 95
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          243.416666666666700000
          251.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'CMP_GOST_NAZIV'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 350
        Top = 92
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          926.041666666666700000
          243.416666666666700000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'CMP_GOST_ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 150
        Top = 110
        Width = 93
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          291.041666666666700000
          246.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'VRSTA_STROSKA'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 150
        Top = 128
        Width = 115
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          338.666666666666700000
          304.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'STROSKOVNO_MESTO'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 150
        Top = 146
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          386.291666666666700000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'LIKVIDATOR'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 150
        Top = 164
        Width = 104
        Height = 17
        Size.Values = (
          44.979166666666670000
          396.875000000000000000
          433.916666666666700000
          275.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'STATISTICNI_NALOG'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 15
        Top = 38
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          100.541666666666700000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Naziv Prize'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 15
        Top = 56
        Width = 87
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          148.166666666666700000
          230.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Obra'#269'unska cena'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 15
        Top = 74
        Width = 74
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          195.791666666666700000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Porabljeno to'#269'k'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 15
        Top = 92
        Width = 97
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          243.416666666666700000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Ime gosta in '#353'tevilka'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 15
        Top = 110
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          291.041666666666700000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Vrsta stro'#353'ka'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 15
        Top = 128
        Width = 88
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          338.666666666666700000
          232.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stro'#353'kovno mesto'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 15
        Top = 146
        Width = 47
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          386.291666666666700000
          124.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Likvidator'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 15
        Top = 164
        Width = 76
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          433.916666666666700000
          201.083333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Statisti'#269'ni nalog'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 15
        Top = 20
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          39.687500000000000000
          52.916666666666670000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #352'tevilka ra'#269'una'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 181
        Width = 718
        Height = 5
        Size.Values = (
          13.229166666666670000
          0.000000000000000000
          478.895833333333300000
          1899.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText12: TQRDBText
        Left = 350
        Top = 38
        Width = 48
        Height = 17
        Size.Values = (
          44.979166666666670000
          926.041666666666700000
          100.541666666666700000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = sqlPriloge
        DataField = 'ST_PRIZE'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
  end
  object sqlPriloge: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select case when nvl(RACUNI_PLACILA.CMP_GOST_ID,0)<>0 '
      '         then '#39'Priloga k ra'#269'unu - CMP'#39
      '         else '#39'Priloga k ra'#269'unu - REKLAMA'#39
      '       end as PRILOGA,'
      
        '       RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, PLACIL' +
        'O.TIP_PLACILO as PLACILO,'
      
        '       RACUNI_PLACILA.STEVILKA as NAZIV_PRIZE, RACUNI_PLACILA.TR' +
        'AN_ID as ST_PRIZE, '
      '       RACUNI_PLACILA.CMP_VR_AWARD, RACUNI_PLACILA.CMP_TOCKE,'
      
        '       RACUNI_PLACILA.CMP_GOST_NAZIV, RACUNI_PLACILA.CMP_GOST_ID' +
        ','
      
        '       RACUNI_PLACILA.VRSTA_REKLAME AS VRS_ID, VRSTA_REKLAME.NAZ' +
        'IV as VRSTA_STROSKA,'
      
        '       RACUNI_PLACILA.STR_MESTO as SM_ID, STR_MESTO.NAZIV as STR' +
        'OSKOVNO_MESTO,'
      
        '       RACUNI_PLACILA.LIKVIDATOR as LIKV_ID, OSEBJE.NAZIV as LIK' +
        'VIDATOR,'
      
        '       RACUNI_PLACILA.STAT_NALOG as STN_ID, STAT_NALOG.NAZIV as ' +
        'STATISTICNI_NALOG'
      
        'from RACUNI_PLACILA, PLACILO, VRSTA_REKLAME, STR_MESTO, OSEBJE, ' +
        'STAT_NALOG'
      'where RACUNI_PLACILA.VRSTA_REKLAME = VRSTA_REKLAME.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.STR_MESTO = STR_MESTO.STR_MESTO_ID(+)'
      '  and RACUNI_PLACILA.STAT_NALOG = STAT_NALOG.VRSTA_ID(+)'
      '  and RACUNI_PLACILA.LIKVIDATOR = OSEBJE.OSEBA_ID(+)'
      '  and RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID'
      '  and PLACILO.METODA in (8,11,12)'
      '  and RACUNI_PLACILA.RACUN_ID =:Rac'
      '  and RACUNI_PLACILA.RACUN_ZAP =:Zap'
      'order by PRILOGA  '
      '')
    Left = 622
    Top = 236
    ParamData = <
      item
        Name = 'Rac'
        DataType = ftInteger
        Value = '177908'
      end
      item
        Name = 'Zap'
        DataType = ftInteger
        Value = '0'
      end>
    object sqlPrilogePRILOGA: TStringField
      FieldName = 'PRILOGA'
      Size = 26
    end
    object sqlPrilogeRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlPrilogeRACUN_ZAP: TFloatField
      FieldName = 'RACUN_ZAP'
    end
    object sqlPrilogePLACILO: TStringField
      FieldName = 'PLACILO'
    end
    object sqlPrilogeNAZIV_PRIZE: TStringField
      FieldName = 'NAZIV_PRIZE'
      Size = 30
    end
    object sqlPrilogeST_PRIZE: TFloatField
      FieldName = 'ST_PRIZE'
    end
    object sqlPrilogeCMP_VR_AWARD: TFloatField
      FieldName = 'CMP_VR_AWARD'
    end
    object sqlPrilogeCMP_TOCKE: TFloatField
      FieldName = 'CMP_TOCKE'
    end
    object sqlPrilogeCMP_GOST_NAZIV: TStringField
      FieldName = 'CMP_GOST_NAZIV'
      Size = 100
    end
    object sqlPrilogeCMP_GOST_ID: TFloatField
      FieldName = 'CMP_GOST_ID'
    end
    object sqlPrilogeVRS_ID: TFloatField
      FieldName = 'VRS_ID'
    end
    object sqlPrilogeVRSTA_STROSKA: TStringField
      FieldName = 'VRSTA_STROSKA'
      Size = 30
    end
    object sqlPrilogeSM_ID: TFloatField
      FieldName = 'SM_ID'
    end
    object sqlPrilogeSTROSKOVNO_MESTO: TStringField
      FieldName = 'STROSKOVNO_MESTO'
      Size = 30
    end
    object sqlPrilogeLIKV_ID: TFloatField
      FieldName = 'LIKV_ID'
    end
    object sqlPrilogeLIKVIDATOR: TStringField
      FieldName = 'LIKVIDATOR'
      Size = 50
    end
    object sqlPrilogeSTN_ID: TFloatField
      FieldName = 'STN_ID'
    end
    object sqlPrilogeSTATISTICNI_NALOG: TStringField
      FieldName = 'STATISTICNI_NALOG'
      Size = 50
    end
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    TextEncoding = AnsiEncoding
    Codepage = '1250'
    SuppressDateTime = False
    Left = 600
    Top = 408
  end
end
