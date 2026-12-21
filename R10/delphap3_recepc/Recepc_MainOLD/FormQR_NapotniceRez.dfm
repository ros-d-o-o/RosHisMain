object frmQR_NapotniceRez: TfrmQR_NapotniceRez
  Left = 245
  Top = 177
  Width = 890
  Height = 471
  HorzScrollBar.Range = 1200
  HorzScrollBar.Position = 5
  VertScrollBar.Range = 2000
  VertScrollBar.Position = 16
  AutoScroll = False
  Caption = 'frmQR_NapotniceRez'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'Arial Narrow CE'
  Font.Style = []
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 16
  object QuickReport: TQuickRep
    Left = 27
    Top = 0
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickReportBeforePrint
    DataSet = sqlNapotnice
    Font.Charset = EASTEUROPE_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial Narrow CE'
    Font.Style = []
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
    PrintIfEmpty = False
    PrinterSettings.Copies = 1
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = First
    SnapToGrid = True
    Units = MM
    Zoom = 100
    object PageHeader: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 119
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Width = 0
      AlignToBottom = False
      BeforePrint = PageHeaderBeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        314.854166666666700000
        1899.708333333333000000)
      BandType = rbPageHeader
      object PageNumber: TQRSysData
        Left = 658
        Top = 4
        Width = 60
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1740.958333333333000000
          10.583333333333330000
          158.750000000000000000)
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
        Left = 264
        Top = 26
        Width = 106
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          698.500000000000000000
          68.791666666666670000
          280.458333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'SEZNAM NAPOTNIC'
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
      object QRShape1: TQRShape
        Left = 0
        Top = 113
        Width = 718
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          298.979166666666700000
          1899.708333333333000000)
        Shape = qrsHorLine
      end
      object QRLabel1: TQRLabel
        Left = 152
        Top = 96
        Width = 41
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          402.166666666666700000
          254.000000000000000000
          108.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Ime gosta'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 302
        Top = 96
        Width = 42
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          799.041666666666700000
          254.000000000000000000
          111.125000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Dokument'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 499
        Top = 94
        Width = 27
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1320.270833333333000000
          248.708333333333300000
          71.437500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Prihod'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 100
        Top = 96
        Width = 30
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          264.583333333333300000
          254.000000000000000000
          79.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Prejem'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 204
        Top = 49
        Width = 85
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          539.750000000000000000
          129.645833333333300000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Od datuma prejema:'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Od_datuma: TQRLabel
        Left = 304
        Top = 49
        Width = 48
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          804.333333333333300000
          129.645833333333300000
          127.000000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Od_datuma'
        Color = clWhite
        OnPrint = Od_datumaPrint
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 64
        Width = 32
        Height = 17
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          169.333333333333300000
          84.666666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Obrat : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Naziv_obrate: TQRLabel
        Left = 48
        Top = 65
        Width = 60
        Height = 16
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          127.000000000000000000
          171.979166666666700000
          158.750000000000000000)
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
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 368
        Top = 49
        Width = 47
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          973.666666666666700000
          129.645833333333300000
          124.354166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'do datuma:'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Do_datuma: TQRLabel
        Left = 424
        Top = 49
        Width = 47
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1121.833333333333000000
          129.645833333333300000
          124.354166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Do_datuma'
        Color = clWhite
        OnPrint = Do_datumaPrint
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 0
        Top = 96
        Width = 45
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          254.000000000000000000
          119.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '`t. rezerv.'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 551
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
          1457.854166666667000000
          254.000000000000000000
          74.083333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Odhod'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 602
        Top = 96
        Width = 82
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          254.000000000000000000
          216.958333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Obisk pri zdravniku'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 48
        Top = 96
        Width = 25
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          127.000000000000000000
          254.000000000000000000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Izdaja'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object Detail: TQRBand
      Left = 38
      Top = 157
      Width = 718
      Height = 38
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Width = 0
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        100.541666666666700000
        1899.708333333333000000)
      BandType = rbDetail
      object ZaOsebo: TQRDBText
        Left = 152
        Top = 3
        Width = 149
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          402.166666666666700000
          7.937500000000000000
          394.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'NAZIV_OSEBA'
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
      object Op_1: TQRDBText
        Left = 10
        Top = 20
        Width = 270
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          26.458333333333330000
          52.916666666666670000
          714.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'OPOMBA1'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Datum_prih: TQRDBText
        Left = 100
        Top = 3
        Width = 50
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          264.583333333333300000
          7.937500000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DATUM_PREJEMA'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Datum_odh: TQRDBText
        Left = 48
        Top = 3
        Width = 50
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          127.000000000000000000
          7.937500000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DATUM_IZDAJE'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object St_oseb: TQRDBText
        Left = 302
        Top = 3
        Width = 196
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          799.041666666666700000
          7.937500000000000000
          518.583333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DOKUMENT'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 0
        Top = 3
        Width = 48
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          7.937500000000000000
          127.000000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'REZERVACIJA_ID'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 602
        Top = 3
        Width = 116
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          7.937500000000000000
          306.916666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DAT_ZDRAVNIK'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 602
        Top = 20
        Width = 116
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          52.916666666666670000
          306.916666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'AMBULANTA'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 551
        Top = 3
        Width = 50
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1457.854166666667000000
          7.937500000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DATUM_KON'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 499
        Top = 3
        Width = 50
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1320.270833333333000000
          7.937500000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'DATUM_ZAC'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object Op_2: TQRDBText
        Left = 302
        Top = 20
        Width = 270
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          799.041666666666700000
          52.916666666666670000
          714.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = sqlNapotnice
        DataField = 'OPOMBA2'
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object PageFooter: TQRBand
      Left = 38
      Top = 220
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
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1899.708333333333000000)
      BandType = rbPageFooter
      object QRDateTime: TQRSysData
        Left = 633
        Top = 4
        Width = 85
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1674.812500000000000000
          10.583333333333330000
          224.895833333333300000)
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
      Top = 195
      Width = 718
      Height = 25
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
        66.145833333333330000
        1899.708333333333000000)
      BandType = rbSummary
      object QRLabel18: TQRLabel
        Left = 0
        Top = 4
        Width = 75
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          0.000000000000000000
          10.583333333333330000
          198.437500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '`tevilo napotnic'
        Color = clWhite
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
      object QRExpr2: TQRExpr
        Left = 93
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
          246.062500000000000000
          10.583333333333330000
          89.958333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Font.Charset = EASTEUROPE_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial Narrow CE'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        FontSize = 8
      end
    end
  end
  object sqlNapotnice: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.REZERVACIJA_ID, '
      '       R.DAT_REZERVACIJA DATUM_IZDAJE, '
      '       R.DAT_OPCIJA DATUM_PREJEMA, '
      '       R.NAZIV_OSEBA, '
      '       R.DOKUMENT, '
      '       R.DAT_ZDRAVNIK,'
      '       R.AMBULANTA,'
      '       R.OPOMBA OPOMBA1,'
      '       RD.DATUM_ZAC,'
      '       RD.DATUM_KON,'
      '       RD.TIP_PROSTORA,'
      '       RD.OPOMBA OPOMBA2'
      'from REZERVACIJA R, REZERV_DOLOCILA RD '
      'where R.REZERVACIJA_ID=RD.REZERVACIJA_ID '
      '  and RD.DATUM_ZAC between :OdDatum and :DoDatum'
      '  and (R.STATUS='#39'Z'#39' or RD.TIP_PK_ID=8) '
      'order by RD.DATUM_ZAC'
      '')
    Params.Data = {
      01000200074F64446174756D000B080000007011C1AFCC42000107446F446174
      756D000B08000000B686E5B1CC420001}
    Left = 544
    Top = 12
    object sqlNapotniceREZERVACIJA_ID: TFloatField
      FieldName = 'REZERVACIJA_ID'

    end
    object sqlNapotniceDATUM_IZDAJE: TDateTimeField
      FieldName = 'DATUM_IZDAJE'

    end
    object sqlNapotniceDATUM_PREJEMA: TDateTimeField
      FieldName = 'DATUM_PREJEMA'

    end
    object sqlNapotniceNAZIV_OSEBA: TStringField
      FieldName = 'NAZIV_OSEBA'

      Size = 50
    end
    object sqlNapotniceDOKUMENT: TStringField
      FieldName = 'DOKUMENT'

      Size = 30
    end
    object sqlNapotniceDAT_ZDRAVNIK: TDateTimeField
      FieldName = 'DAT_ZDRAVNIK'

    end
    object sqlNapotniceAMBULANTA: TStringField
      FieldName = 'AMBULANTA'

      Size = 100
    end
    object sqlNapotniceOPOMBA1: TMemoField
      FieldName = 'OPOMBA1'

      BlobType = ftMemo
      Size = 500
    end
    object sqlNapotniceDATUM_ZAC: TDateTimeField
      FieldName = 'DATUM_ZAC'

    end
    object sqlNapotniceDATUM_KON: TDateTimeField
      FieldName = 'DATUM_KON'

    end
    object sqlNapotniceTIP_PROSTORA: TFloatField
      FieldName = 'TIP_PROSTORA'

    end
    object sqlNapotniceOPOMBA2: TStringField
      FieldName = 'OPOMBA2'

      Size = 255
    end
  end
  object sqlOsn_1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.REZERVACIJA_ID, '
      '       R.DAT_REZERVACIJA DATUM_IZDAJE, '
      '       R.DAT_OPCIJA DATUM_PREJEMA, '
      '       R.NAZIV_OSEBA,'
      '       R.DOKUMENT,'
      '       R.DAT_ZDRAVNIK,'
      '       R.AMBULANTA,'
      '       R.OPOMBA OPOMBA1,'
      '       RD.DATUM_ZAC,'
      '       RD.DATUM_KON,'
      '       RD.TIP_PROSTORA,'
      '       RD.OPOMBA OPOMBA2'
      'from REZERVACIJA R, REZERV_DOLOCILA RD '
      'where R.REZERVACIJA_ID=RD.REZERVACIJA_ID'
      '  and R.DAT_REZERVACIJA between :OdDatum and :DoDatum'
      '  and (R.STATUS='#39'Z'#39' or RD.TIP_PK_ID=8)'
      '  and nvl(RD.STATUS,'#39' '#39')<>'#39'S'#39
      'order by R.DOKUMENT, R.DAT_REZERVACIJA, R.NAZIV_OSEBA'
      '')
    Params.Data = {
      01000200074F64446174756D000B080000007011C1AFCC42000107446F446174
      756D000B08000000B686E5B1CC420001}
    Left = 632
    Top = 10
  end
  object sqlOsn_2: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select R.REZERVACIJA_ID, '
      '       R.DAT_REZERVACIJA DATUM_IZDAJE, '
      '       R.DAT_OPCIJA DATUM_PREJEMA, '
      '       R.NAZIV_OSEBA, '
      '       R.DOKUMENT, '
      '       R.DAT_ZDRAVNIK,'
      '       R.AMBULANTA,'
      '       R.OPOMBA OPOMBA1,'
      '       RD.DATUM_ZAC,'
      '       RD.DATUM_KON,'
      '       RD.TIP_PROSTORA,'
      '       RD.OPOMBA OPOMBA2'
      'from REZERVACIJA R, REZERV_DOLOCILA RD'
      'where R.REZERVACIJA_ID=RD.REZERVACIJA_ID'
      '  and RD.DATUM_ZAC between :OdDatum and :DoDatum'
      '  and (R.STATUS='#39'Z'#39' or RD.TIP_PK_ID=8)'
      '  and nvl(RD.STATUS,'#39' '#39')<>'#39'S'#39
      'order by RD.DATUM_ZAC, R.NAZIV_OSEBA'
      '')
    Params.Data = {
      01000200074F64446174756D000B080000007011C1AFCC42000107446F446174
      756D000B08000000B686E5B1CC420001}
    Left = 706
    Top = 10
  end
end
