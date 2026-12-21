object frmGrafKreditor: TfrmGrafKreditor
  Left = 74
  Top = 78
  Caption = 'Pregled zasedenosti'
  ClientHeight = 484
  ClientWidth = 745
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Chart: TDBChart
    Left = 0
    Top = 0
    Width = 745
    Height = 424
    Title.Font.Charset = EASTEUROPE_CHARSET
    Title.Font.Name = 'Arial Narrow CE'
    Title.Text.Strings = (
      'Graf zasedenosti')
    BottomAxis.DateTimeFormat = 'dd.mm'
    BottomAxis.Increment = 1.000000000000000000
    View3D = False
    Align = alClient
    TabOrder = 0
    object Series8: TBarSeries
      BarPen.Color = 16744448
      Marks.Callout.Brush.Color = clBlack
      Marks.Callout.Length = 8
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = 16744448
      Title = 'Zakup IA'
      BarWidthPercent = 100
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'ZAKUP_IA'
    end
    object Series9: TBarSeries
      BarPen.Color = 8421440
      Marks.Callout.Brush.Color = clBlack
      Marks.Callout.Length = 8
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = 8421440
      Title = 'Zakup IM'
      BarWidthPercent = 100
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'ZAKUP_IM'
    end
    object Series4: TBarSeries
      BarPen.Color = clBlue
      Marks.Callout.Brush.Color = clBlack
      Marks.Callout.Length = 8
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = clBlue
      Title = 'Zakup'
      BarWidthPercent = 100
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'ZAKUP'
    end
    object Series1: TBarSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      Title = 'Alotma'
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'ALOTMA'
    end
    object Series3: TBarSeries
      Active = False
      BarPen.Color = clBlue
      BarPen.Visible = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = clBlue
      ShowInLegend = False
      Title = 'Neizkori'#353#269'eno'
      BarWidthPercent = 1
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'NEIZKORISCENO'
    end
    object Series5: TBarSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = clYellow
      Title = 'Potrejene'
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'POTRJENE'
    end
    object Series2: TBarSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      Title = 'Nepotrjene'
      Gradient.Direction = gdTopBottom
      MultiBar = mbStacked
      SideMargins = False
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'NEPOTRJENE'
    end
    object Series7: TLineSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = clRed
      Title = 'Kapaciteta'
      LinePen.Width = 5
      LinePen.Visible = False
      Pointer.Draw3D = False
      Pointer.InflateMargins = True
      Pointer.Style = psCross
      Pointer.Visible = False
      Stairs = True
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'KAPACITETA'
    end
    object Series6: TLineSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlZasedenost
      SeriesColor = clLime
      Title = 'Ocena alotma'
      Brush.Style = bsFDiagonal
      LineBrush = bsFDiagonal
      LinePen.Width = 3
      Pointer.Draw3D = False
      Pointer.InflateMargins = True
      Pointer.Style = psCross
      Pointer.Visible = False
      Stairs = True
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'DATUM'
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'OCENAALOTMA'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 465
    Width = 745
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 424
    Width = 745
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 532
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
    object btnTiskaj: TBitBtn
      Left = 400
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      TabOrder = 1
      OnClick = btnTiskajClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object sqlZasedenost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select sum(Zakup) as Zakup_IA,'
      '       sum(Zakup) as Zakup_IM,'
      '       sum(Zakup) as Zakup,'
      '       sum(OcenaAlotma) as OcenaAlotma, sum(Alotma) as Alotma,'
      '       sum(Neizkorisceno) as Neizkorisceno,'
      #9'   sum(Potrjene) as Potrjene, sum(Nepotrjene) as Nepotrjene,'
      #9'   sum(Kapaciteta) as Kapaciteta, Datum'
      'from'
      '('
      
        'select sum(decode(INVERT_KRED.OZNAKA,'#39' Z'#39',INVERT_KRED.ZAKUP,0)) ' +
        'as Zakup,'
      
        '       sum(decode(INVERT_KRED.OZNAKA,'#39' OA'#39',INVERT_KRED.KOLIKO_S,' +
        '0)) as OcenaAlotma,'
      
        '       sum(decode(INVERT_KRED.OZNAKA,'#39'A'#39',INVERT_KRED.KOLIKO_S,0)' +
        ') as Alotma,'
      
        '       decode(sign( sum(decode(INVERT_KRED.OZNAKA,'#39' Z'#39',INVERT_KR' +
        'ED.ZAKUP,0)) -'
      
        '                    sum(decode(INVERT_KRED.OZNAKA,'#39'A'#39',INVERT_KRE' +
        'D.KOLIKO_S,0)) ),'
      
        #9#9#9'  1,    sum(decode(INVERT_KRED.OZNAKA,'#39' Z'#39',INVERT_KRED.ZAKUP,' +
        '0)) -'
      
        '                    sum(decode(INVERT_KRED.OZNAKA,'#39'A'#39',INVERT_KRE' +
        'D.KOLIKO_S,0)),'
      #9#9#9'  0 )  as Neizkorisceno,'
      
        '       sum(decode(INVERT_KRED.OZNAKA,'#39'P'#39',INVERT_KRED.KOLIKO_S,0)' +
        ') as Potrjene,'
      
        '       sum(decode(INVERT_KRED.OZNAKA,'#39'n'#39',INVERT_KRED.KOLIKO_S,0)' +
        ') as Nepotrjene,'
      '       0 as Kapaciteta,'
      '       INVERT_KRED.DATUM as Datum'
      'from INVERT_KRED'
      'where INVERT_KRED.DATUM >= :DOd and'
      '      INVERT_KRED.DATUM <= :DDo and'
      '      INVERT_KRED.PARTNER_ID >= :POd and'
      '      INVERT_KRED.PARTNER_ID <= :PDo and'
      '      INVERT_KRED.OBRAT_ID = :Obr'
      'group by INVERT_KRED.DATUM'
      'union'
      
        'SELECT 0 as Zakup,0 as OcenaAlotma,0 as Alotma,0 as Neizkoriscen' +
        'o,0 as Potrjeno,0 as Nepotrjeno,'
      '       SUM(INVERTI.KAPACITETA) Kapaciteta,INVERTI.DATUM as Datum'
      'FROM INVERTI'
      'WHERE INVERTI.PROSTOR_ID = 0 AND'
      '      INVERTI.DATUM >= :DOd and'
      '      INVERTI.DATUM <= :DDo and'
      '      INVERTI.OBRAT_ID = :Obr'
      'GROUP BY INVERTI.DATUM'
      ') Kred'
      'GROUP BY DATUM'
      ''
      ''
      '')
    Left = 576
    Top = 148
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 36800d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 36830d
      end
      item
        DataType = ftInteger
        Name = 'POd'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'PDo'
        ParamType = ptUnknown
        Value = 999999999
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 36800d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 36830d
      end
      item
        DataType = ftInteger
        Name = 'Obr'
        ParamType = ptUnknown
        Value = 2101011
      end>
  end
end
