object QRPrireditev: TQRPrireditev
  Left = 0
  Top = 0
  Width = 816
  Height = 1056
  Frame.Color = clBlack
  Frame.DrawTop = False
  Frame.DrawBottom = False
  Frame.DrawLeft = False
  Frame.DrawRight = False
  BeforePrint = QRPrireditevBeforePrint
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Arial'
  Font.Style = []
  Options = [FirstPageHeader, LastPageFooter]
  Page.Columns = 1
  Page.Orientation = poPortrait
  Page.PaperSize = Letter
  Page.Values = (
    100.000000000000000000
    2794.000000000000000000
    100.000000000000000000
    2159.000000000000000000
    100.000000000000000000
    100.000000000000000000
    0.000000000000000000)
  PrintIfEmpty = False
  PrinterSettings.Copies = 1
  PrinterSettings.Duplex = False
  PrinterSettings.FirstPage = 0
  PrinterSettings.LastPage = 0
  PrinterSettings.OutputBin = First
  SnapToGrid = True
  Units = MM
  Zoom = 100
  object QRBand1: TQRBand
    Left = 38
    Top = 38
    Width = 740
    Height = 88
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    AlignToBottom = False
    Color = clWhite
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      232.833333333333300000
      1957.916666666667000000)
    BandType = rbTitle
    object QRNaslov: TQRSysData
      Left = 323
      Top = 21
      Width = 94
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        63.500000000000000000
        854.604166666666700000
        55.562500000000000000
        248.708333333333300000)
      Alignment = taCenter
      AlignToBand = True
      AutoSize = True
      Color = clWhite
      Data = qrsReportTitle
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
      Transparent = False
      FontSize = 14
    end
    object QRDodText: TQRLabel
      Left = 334
      Top = 51
      Width = 71
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        52.916666666666670000
        883.708333333333300000
        134.937500000000000000
        187.854166666666700000)
      Alignment = taCenter
      AlignToBand = True
      AutoSize = True
      AutoStretch = False
      Caption = 'QRDodText'
      Color = clWhite
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
  end
  object QRBand2: TQRBand
    Left = 38
    Top = 126
    Width = 740
    Height = 131
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    AlignToBottom = False
    Color = clWhite
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      346.604166666666700000
      1957.916666666667000000)
    BandType = rbColumnHeader
    object QRLabel1: TQRLabel
      Left = 8
      Top = 0
      Width = 112
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        21.166666666666670000
        0.000000000000000000
        296.333333333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Naziv prireditve:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRLabel2: TQRLabel
      Left = 8
      Top = 24
      Width = 125
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        21.166666666666670000
        63.500000000000000000
        330.729166666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Naronik, partner:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRLabel3: TQRLabel
      Left = 8
      Top = 48
      Width = 123
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        21.166666666666670000
        127.000000000000000000
        325.437500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Kontaktna oseba:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRLabel4: TQRLabel
      Left = 8
      Top = 72
      Width = 120
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        21.166666666666670000
        190.500000000000000000
        317.500000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Datum prireditve:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRLabel5: TQRLabel
      Left = 8
      Top = 96
      Width = 91
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        21.166666666666670000
        254.000000000000000000
        240.770833333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = '`tevilo oseb:'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText1: TQRDBText
      Left = 144
      Top = 0
      Width = 39
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        55.562500000000000000
        381.000000000000000000
        0.000000000000000000
        103.187500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'NAZIV'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText2: TQRDBText
      Left = 144
      Top = 24
      Width = 83
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        55.562500000000000000
        381.000000000000000000
        63.500000000000000000
        219.604166666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'PARTNER_ID'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      OnPrint = QRDBText2Print
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText3: TQRDBText
      Left = 144
      Top = 48
      Width = 82
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        55.562500000000000000
        381.000000000000000000
        127.000000000000000000
        216.958333333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'KON_OSEBA'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText4: TQRDBText
      Left = 144
      Top = 72
      Width = 47
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        55.562500000000000000
        381.000000000000000000
        190.500000000000000000
        124.354166666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'DATUM'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
    object QRDBText5: TQRDBText
      Left = 144
      Top = 96
      Width = 81
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        55.562500000000000000
        381.000000000000000000
        254.000000000000000000
        214.312500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'ST_GOSTOV'
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 12
    end
  end
  object QRBand3: TQRBand
    Left = 38
    Top = 257
    Width = 740
    Height = 94
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    AlignToBottom = False
    Color = clWhite
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      248.708333333333300000
      1957.916666666667000000)
    BandType = rbDetail
    object QRLabel6: TQRLabel
      Left = 8
      Top = 2
      Width = 105
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        5.291666666666667000
        277.812500000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Zaseda prostor:'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel7: TQRLabel
      Left = 8
      Top = 24
      Width = 105
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        63.500000000000000000
        277.812500000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Od:'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel8: TQRLabel
      Left = 8
      Top = 46
      Width = 105
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        121.708333333333400000
        277.812500000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Do:'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRLabel9: TQRLabel
      Left = 8
      Top = 68
      Width = 105
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        21.166666666666670000
        179.916666666666700000
        277.812500000000000000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Caption = 'Postavitev:'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText6: TQRDBText
      Left = 144
      Top = 2
      Width = 83
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        381.000000000000000000
        5.291666666666667000
        219.604166666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'PROSTOR_ID'
      OnPrint = QRDBText6Print
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText7: TQRDBText
      Left = 144
      Top = 24
      Width = 46
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        381.000000000000000000
        63.500000000000000000
        121.708333333333300000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'DATUM'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText8: TQRDBText
      Left = 144
      Top = 46
      Width = 72
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        381.000000000000000000
        121.708333333333300000
        190.500000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'DATUM_DO'
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRDBText9: TQRDBText
      Left = 144
      Top = 68
      Width = 101
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        381.000000000000000000
        179.916666666666700000
        267.229166666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'POSTAVITEV_ID'
      OnPrint = QRDBText9Print
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRShape1: TQRShape
      Left = 0
      Top = 0
      Width = 725
      Height = 1
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        2.645833333333333000
        0.000000000000000000
        0.000000000000000000
        1918.229166666667000000)
      Shape = qrsHorLine
    end
    object QRDBText10: TQRDBText
      Left = 418
      Top = 2
      Width = 98
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        1105.958333333333000000
        5.291666666666667000
        259.291666666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'STR_MESTO_ID'
      OnPrint = QRDBText10Print
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
  end
  object QRBand4: TQRBand
    Left = 38
    Top = 351
    Width = 740
    Height = 136
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    AlignToBottom = False
    Color = clWhite
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      359.833333333333300000
      1957.916666666667000000)
    BandType = rbSummary
    object QRMemo1: TQRMemo
      Left = 5
      Top = 8
      Width = 700
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        66.145833333333340000
        13.229166666666670000
        21.166666666666670000
        1852.083333333333000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 8
    end
    object QRMemo2: TQRMemo
      Left = 5
      Top = 32
      Width = 700
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        66.145833333333340000
        13.229166666666670000
        84.666666666666670000
        1852.083333333333000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 8
    end
    object QRMemo3: TQRMemo
      Left = 5
      Top = 56
      Width = 700
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        66.145833333333340000
        13.229166666666670000
        148.166666666666700000
        1852.083333333333000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = False
      AutoStretch = False
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = True
      FontSize = 8
    end
    object lSestavil: TQRLabel
      Left = 6
      Top = 104
      Width = 50
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        15.875000000000000000
        275.166666666666700000
        132.291666666666700000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Caption = 'Sestavil:'
      Color = clWhite
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object dbSestavil: TQRDBText
      Left = 72
      Top = 104
      Width = 66
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        190.500000000000000000
        275.166666666666700000
        174.625000000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      AutoStretch = False
      Color = clWhite
      DataSet = sqlPrireditev
      DataField = 'OSEBA_ID'
      OnPrint = dbSestavilPrint
      Transparent = False
      WordWrap = True
      FontSize = 10
    end
    object QRShape2: TQRShape
      Left = 0
      Top = 0
      Width = 725
      Height = 1
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        2.645833333333333000
        0.000000000000000000
        0.000000000000000000
        1918.229166666667000000)
      Shape = qrsHorLine
    end
  end
  object QRBand5: TQRBand
    Left = 38
    Top = 487
    Width = 740
    Height = 40
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    AlignToBottom = False
    Color = clWhite
    ForceNewColumn = False
    ForceNewPage = False
    Size.Values = (
      105.833333333333300000
      1957.916666666667000000)
    BandType = rbPageFooter
    object QRSysData2: TQRSysData
      Left = 5
      Top = 8
      Width = 69
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        50.270833333333330000
        13.229166666666670000
        21.166666666666670000
        182.562500000000000000)
      Alignment = taLeftJustify
      AlignToBand = False
      AutoSize = True
      Color = clWhite
      Data = qrsPageNumber
      Font.Charset = EASTEUROPE_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial Narrow CE'
      Font.Style = [fsItalic]
      ParentFont = False
      Text = 'Stran '
      Transparent = False
      FontSize = 10
    end
    object QRDateTime: TQRSysData
      Left = 757
      Top = 4
      Width = 220
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        2002.895833333333000000
        10.583333333333330000
        582.083333333333300000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Data = qrsDateTime
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Text = 'Tiskano '
      Transparent = False
      FontSize = 8
    end
    object QRSysData1: TQRSysData
      Left = 485
      Top = 10
      Width = 220
      Height = 17
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        44.979166666666670000
        1283.229166666667000000
        26.458333333333330000
        582.083333333333300000)
      Alignment = taRightJustify
      AlignToBand = False
      AutoSize = False
      Color = clWhite
      Data = qrsDateTime
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      Text = 'Tiskano '
      Transparent = False
      FontSize = 8
    end
  end
  object sqlPrireditev: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select'
      'eventgl.naziv,'
      'eventgl.status,'
      'eventprostor.datum,'
      'eventprostor.datum_do,'
      'eventgl.ura_zac,'
      'eventgl.ura_kon,'
      'eventgl.partner_id,'
      'eventgl.kon_oseba,'
      'eventgl.STR_MESTO_ID,'
      'eventgl.OSEBA_ID,'
      'eventgl.PRODAJNIK_ID,'
      'eventgl.st_gostov,'
      'eventprostor.PROSTOR_id,'
      'eventprostor.TIP_PROSTOR_ID,'
      'eventprostor.VRSTA_PROSTORA,'
      'eventprostor.ura_zac AS URA_PZ,'
      'eventprostor.ura_kon AS URA_PK,'
      'eventprostor.POSTAVITEV_ID'
      'from eventgl, eventprostor'
      'where'
      'eventgl.event_id =:event and'
      'eventgl.EVENT_ID=eventprostor.EVENT_ID'
      '')
    Params.Data = {01000100056576656E7400030400000000000000}
    Left = 112
    Top = 16
    object sqlPrireditevNAZIV: TStringField
      FieldName = 'NAZIV'

      Size = 80
    end
    object sqlPrireditevSTATUS: TStringField
      FieldName = 'STATUS'

      Size = 4
    end
    object sqlPrireditevDATUM: TDateTimeField
      FieldName = 'DATUM'

    end
    object sqlPrireditevDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'

    end
    object sqlPrireditevURA_ZAC: TDateTimeField
      FieldName = 'URA_ZAC'

    end
    object sqlPrireditevURA_KON: TDateTimeField
      FieldName = 'URA_KON'

    end
    object sqlPrireditevPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'

    end
    object sqlPrireditevKON_OSEBA: TStringField
      FieldName = 'KON_OSEBA'

      Size = 50
    end
    object sqlPrireditevSTR_MESTO_ID: TFloatField
      FieldName = 'STR_MESTO_ID'

    end
    object sqlPrireditevOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'

    end
    object sqlPrireditevPRODAJNIK_ID: TFloatField
      FieldName = 'PRODAJNIK_ID'

    end
    object sqlPrireditevST_GOSTOV: TFloatField
      FieldName = 'ST_GOSTOV'

    end
    object sqlPrireditevPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'

    end
    object sqlPrireditevTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'

    end
    object sqlPrireditevVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'

    end
    object sqlPrireditevURA_PZ: TDateTimeField
      FieldName = 'URA_PZ'

    end
    object sqlPrireditevURA_PK: TDateTimeField
      FieldName = 'URA_PK'

    end
    object sqlPrireditevPOSTAVITEV_ID: TFloatField
      FieldName = 'POSTAVITEV_ID'

    end
  end
  object sqlOpomba: TFDQuery
    BeforeOpen = sqlOpombaBeforeOpen
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT * FROM EVENTOPOMBE WHERE EVENT_ID=:Event')
    Params.Data = {01000100054576656E7400000000}
    Left = 189
    Top = 16
  end
  object sqlNaprave: TFDQuery
    BeforeOpen = sqlOpombaBeforeOpen
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT EVENTNAPRAVE.KOLICINA,EVENTNAPRAVE.DATUM,EVENTNAPRAVE.URA' +
        '_POSTAVITVE,EVENTNAPRAVE.OPOMBA,  NAPRAVE.NAZIV, NAPRAVE.OPOMBA ' +
        'AS NOPOMBA'
      
        'FROM EVENTNAPRAVE, NAPRAVE WHERE EVENT_ID=:Event AND EVENTNAPRAV' +
        'E.NAPRAVA_ID=NAPRAVE.NAPRAVA_ID'
      '')
    Params.Data = {01000100054576656E7400000000}
    Left = 264
    Top = 16
  end
  object sqlStoritve: TFDQuery
    BeforeOpen = sqlOpombaBeforeOpen
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT EVENTVR.KOLICINA, EVENTVR.NAZIV , EVENTVR.DATUM, EVENTVR.' +
        'URA_SERVING, EVENTVR.STR_MESTO_ID,STR_MESTO.NAZIV AS STRM,  EVEN' +
        'TVR.IZVAJALEC_ID, OSEBJE.NAZIV AS OSEBA, EVENTVR.OPOMBA'
      
        'FROM EVENTVR, STR_MESTO, OSEBJE WHERE EVENT_ID=:Event AND EVENTV' +
        'R.STR_MESTO_ID=STR_MESTO.STR_MESTO_ID AND EVENTVR.IZVAJALEC_ID=O' +
        'SEBJE.OSEBA_ID')
    Params.Data = {01000100054576656E7400030400000000000000}
    Left = 336
    Top = 16
  end
end
