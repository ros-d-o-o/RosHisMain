object frmLetoIndeksi: TfrmLetoIndeksi
  Left = 8
  Top = 44
  Caption = 'LETNA PRIMERJAVA NO'#268'ITEV IN PROMETA'
  ClientHeight = 488
  ClientWidth = 817
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 469
    Width = 817
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 426
    Width = 817
    Height = 43
    Align = alBottom
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 440
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 312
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
    object btnTiskajG: TBitBtn
      Left = 232
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Graf'
      TabOrder = 2
      OnClick = btnTiskajGClick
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
  object grdGosti: TwwDBGrid
    Left = 0
    Top = 121
    Width = 817
    Height = 104
    Selected.Strings = (
      'OBRAT'#9'40'#9'Obrat'#9'F'
      'MESEC'#9'25'#9'Mesec'#9'F'
      'DAN'#9'15'#9'Dan'#9'F'
      'N_LANI'#9'20'#9'No'#269'itve lani'#9'F'
      'N_LETOS'#9'20'#9'No'#269'itve letos'#9'F'
      'INDEKS'#9'10'#9'Indeks'#9'F')
    IniAttributes.Delimiter = ';;'
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alTop
    BorderStyle = bsNone
    DataSource = dsNoc_index
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnEnter = grdGostiEnter
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 817
    Height = 121
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 25
      Top = 42
      Width = 74
      Height = 13
      Caption = 'Oblika pregleda'
    end
    object Label1: TLabel
      Left = 25
      Top = 96
      Width = 40
      Height = 13
      Caption = 'Obdobje'
    end
    object Label2: TLabel
      Left = 25
      Top = 68
      Width = 58
      Height = 13
      Caption = 'Izbira obrata'
    end
    object SpeedButton1: TSpeedButton
      Left = 464
      Top = 90
      Width = 75
      Height = 25
      Caption = '&Do v'#269'eraj'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300030003
        0003333377737773777333333333333333333FFFFFFFFFFFFFFF770000000000
        0000777777777777777733039993BBB3CCC3337F737F737F737F37039993BBB3
        CCC3377F737F737F737F33039993BBB3CCC33F7F737F737F737F77079997BBB7
        CCC77777737773777377330399930003CCC3337F737F7773737F370399933333
        CCC3377F737F3333737F330399933333CCC33F7F737FFFFF737F770700077777
        CCC77777777777777377330333333333CCC3337F33333333737F370333333333
        0003377F33333333777333033333333333333F7FFFFFFFFFFFFF770777777777
        7777777777777777777733333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 540
      Top = 90
      Width = 75
      Height = 25
      Caption = '&V'#269'eraj'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300030003
        0003333377737773777333333333333333333FFFFFFFFFFFFFFF770000000000
        0000777777777777777733039993BBB3CCC3337F737F737F737F37039993BBB3
        CCC3377F737F737F737F33039993BBB3CCC33F7F737F737F737F77079997BBB7
        CCC77777737773777377330399930003CCC3337F737F7773737F370399933333
        CCC3377F737F3333737F330399933333CCC33F7F737FFFFF737F770700077777
        CCC77777777777777377330333333333CCC3337F33333333737F370333333333
        0003377F33333333777333033333333333333F7FFFFFFFFFFFFF770777777777
        7777777777777777777733333333333333333333333333333333}
      NumGlyphs = 2
      OnClick = SpeedButton2Click
    end
    object Label4: TLabel
      Left = 25
      Top = 16
      Width = 85
      Height = 13
      Caption = 'Primerjalni podatki'
    end
    object EditObrat: TEdit
      Left = 416
      Top = 64
      Width = 200
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Text = 'EditObrat'
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 132
      Top = 92
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 4
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 226
      Top = 92
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 5
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumDoExit
    end
    object rgObrat: TRadioGroup
      Left = 132
      Top = 54
      Width = 273
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'VSI OBRATI'
        'IZBRANI OBRAT')
      TabOrder = 2
      OnClick = rgObratClick
    end
    object rgOblika: TRadioGroup
      Left = 132
      Top = 28
      Width = 273
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'DNEVNO'
        'MESE'#268'NO'
        'SINTETI'#268'NO')
      TabOrder = 1
    end
    object cbObrat: TComboBox
      Left = 416
      Top = 64
      Width = 200
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Visible = False
      OnChange = cbObratChange
    end
    object btnPrikaz: TBitBtn
      Left = 388
      Top = 90
      Width = 75
      Height = 25
      Caption = '&Prika'#382'i'
      TabOrder = 7
      OnClick = btnPrikazClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300030003
        0003333377737773777333333333333333333FFFFFFFFFFFFFFF770000000000
        0000777777777777777733039993BBB3CCC3337F737F737F737F37039993BBB3
        CCC3377F737F737F737F33039993BBB3CCC33F7F737F737F737F77079997BBB7
        CCC77777737773777377330399930003CCC3337F737F7773737F370399933333
        CCC3377F737F3333737F330399933333CCC33F7F737FFFFF737F770700077777
        CCC77777777777777377330333333333CCC3337F33333333737F370333333333
        0003377F33333333777333033333333333333F7FFFFFFFFFFFFF770777777777
        7777777777777777777733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object rgPodatki: TRadioGroup
      Left = 132
      Top = 2
      Width = 273
      Height = 33
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        'NO'#268'ITVE'
        'PROMET')
      ParentFont = False
      TabOrder = 0
      OnClick = rgObratClick
    end
  end
  object Chart: TDBChart
    Left = 0
    Top = 225
    Width = 817
    Height = 201
    Title.Font.Charset = EASTEUROPE_CHARSET
    Title.Font.Height = -13
    Title.Font.Name = 'Arial Narrow CE'
    Title.Text.Strings = (
      'PRIMERJAVA')
    BottomAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    BottomAxis.LabelsFont.Name = 'Arial Narrow CE'
    BottomAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    BottomAxis.Title.Font.Name = 'Arial Narrow CE'
    LeftAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    LeftAxis.LabelsFont.Name = 'Arial Narrow CE'
    LeftAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    LeftAxis.Title.Font.Name = 'Arial Narrow CE'
    Legend.Font.Charset = EASTEUROPE_CHARSET
    Legend.Font.Name = 'Arial Narrow CE'
    RightAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    RightAxis.LabelsFont.Name = 'Arial Narrow CE'
    RightAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    RightAxis.Title.Font.Name = 'Arial Narrow CE'
    TopAxis.LabelsFont.Charset = EASTEUROPE_CHARSET
    TopAxis.LabelsFont.Name = 'Arial Narrow CE'
    TopAxis.Title.Font.Charset = EASTEUROPE_CHARSET
    TopAxis.Title.Font.Name = 'Arial Narrow CE'
    View3D = False
    Align = alClient
    TabOrder = 4
    object Series3: TLineSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlNoc_index
      SeriesColor = clBlue
      ShowInLegend = False
      Title = '1'
      VertAxis = aRightAxis
      LinePen.Width = 2
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'OS'
    end
    object Series2: TBarSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlNoc_index
      SeriesColor = clYellow
      Title = 'Lani'
      XLabelsSource = 'DAN'
      Gradient.Direction = gdTopBottom
      SideMargins = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'N_LANI'
    end
    object Series1: TBarSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlNoc_index
      SeriesColor = clGreen
      Title = 'Letos'
      Gradient.Direction = gdTopBottom
      SideMargins = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'N_LETOS'
    end
    object Series4: TLineSeries
      Marks.Callout.Brush.Color = clBlack
      Marks.Visible = False
      DataSource = sqlNoc_index
      Title = 'Indeks'
      VertAxis = aRightAxis
      LinePen.Color = clRed
      LinePen.Width = 3
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = False
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'INDEKS'
    end
    object Series5: TPointSeries
      Active = False
      Marks.Callout.Brush.Color = clBlack
      Marks.Callout.Length = 8
      Marks.Visible = False
      DataSource = sqlNoc_index
      SeriesColor = clRed
      Title = 'Indeks'
      VertAxis = aRightAxis
      ClickableLine = False
      Pointer.Brush.Color = clRed
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      Pointer.Visible = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'INDEKS'
    end
  end
  object dsNoc_index: TwwDataSource
    DataSet = sqlNoc_index
    Left = 716
    Top = 8
  end
  object sqlNoc_index: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select RPAD(TO_CHAR(0),6) as DAN, MESEC, OBRAT,'
      '       sum(DECODE(LETO,2000,NOCITVE,0)) as N_Letos,'
      '       sum(DECODE(LETO,2000,0,NOCITVE)) as N_Lani,'
      '       (decode(sum(DECODE(LETO,2000,0,nvl(NOCITVE,0))),0,0,'
      
        '        '#9'  sum(DECODE(LETO,2000,nvl(NOCITVE,0),0))*100/sum(DECOD' +
        'E(LETO,2000,0,nvl(NOCITVE,0)))))/100 as Indeks,'
      '       1 as OS'
      'from ('
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( STEV_NOCITEV ) NOCITVE'
      'FROM SINT_GOSTI,STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'GROUP BY DATUM,STR_MESTO.NAZIV'
      'UNION all'
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( STEV_NOCITEV ) NOCITVE'
      'FROM SINT_GOSTI,STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      DATUM BETWEEN :DatOdL AND :DatDoL'
      'GROUP BY DATUM,STR_MESTO.NAZIV)'
      'GROUP BY OBRAT,MESEC'
      '')
    ValidateWithMask = True
    Left = 648
    Top = 8
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36545d
      end
      item
        DataType = ftDateTime
        Name = 'DatOdL'
        ParamType = ptUnknown
        Value = 36161d
      end
      item
        DataType = ftDateTime
        Name = 'DatDoL'
        ParamType = ptUnknown
        Value = 36180d
      end>
    object sqlNoc_indexOBRAT: TStringField
      DisplayLabel = 'Obrat'
      DisplayWidth = 40
      FieldName = 'OBRAT'
      Size = 30
    end
    object sqlNoc_indexMESEC: TStringField
      DisplayLabel = 'Mesec'
      DisplayWidth = 25
      FieldName = 'MESEC'
      Size = 15
    end
    object sqlNoc_indexDAN: TStringField
      DisplayLabel = 'Dan'
      DisplayWidth = 15
      FieldName = 'DAN'
      Size = 6
    end
    object sqlNoc_indexN_LANI: TFloatField
      DisplayLabel = 'No'#269'itve lani'
      DisplayWidth = 20
      FieldName = 'N_LANI'
    end
    object sqlNoc_indexN_LETOS: TFloatField
      DisplayLabel = 'No'#269'itve letos'
      DisplayWidth = 20
      FieldName = 'N_LETOS'
    end
    object sqlNoc_indexINDEKS: TFloatField
      DisplayLabel = 'Indeks'
      DisplayWidth = 10
      FieldName = 'INDEKS'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlNoc_indexOS: TFloatField
      DisplayWidth = 10
      FieldName = 'OS'
      Visible = False
    end
  end
  object sqlJedro_noc: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( STEV_NOCITEV ) NOCITVE'
      'FROM SINT_GOSTI,STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      SINT_GOSTI.OBRAT_ID BETWEEN :ObrOd AND :ObrDo and'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'GROUP BY DATUM,STR_MESTO.NAZIV'
      'UNION all'
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( STEV_NOCITEV ) NOCITVE'
      'FROM SINT_GOSTI,STR_MESTO'
      'WHERE SINT_GOSTI.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      SINT_GOSTI.OBRAT_ID BETWEEN :ObrOd AND :ObrDo and'
      '      DATUM BETWEEN :DatLOd AND :DatLDo'
      'GROUP BY DATUM,STR_MESTO.NAZIV')
    ValidateWithMask = True
    Left = 496
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = 999999999
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36545d
      end
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = 999999999
      end
      item
        DataType = ftDateTime
        Name = 'DatLOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatLDo'
        ParamType = ptUnknown
      end>
  end
  object sqlJedro_prom: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( ZNESEK ) NOCITVE'
      'FROM SINT_STORITVE,STR_MESTO'
      'WHERE SINT_STORITVE.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      SINT_STORITVE.OBRAT_ID BETWEEN :ObrOd AND :ObrDo and'
      '      DATUM BETWEEN :DatOd AND :DatDo'
      'GROUP BY DATUM,STR_MESTO.NAZIV'
      'UNION all'
      'SELECT DATUM,'
      '       TO_CHAR(DATUM,'#39'YYYY'#39') as LETO,'
      '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'DD.MM'#39')),6) as DAN,'
      
        '       RPAD(RTRIM(TO_CHAR(DATUM,'#39'MM'#39')||'#39'-'#39'||DECODE(TO_CHAR(DATUM' +
        ','#39'MM'#39'),'
      '                                        '#39'01'#39','#39'JANUAR'#39','
      '                                        '#39'02'#39','#39'FEBRUAR'#39','
      '                                        '#39'03'#39','#39'MAREC'#39','
      '                                        '#39'04'#39','#39'APRIL'#39','
      '                                        '#39'05'#39','#39'MAJ'#39','
      '                                        '#39'06'#39','#39'JUNIJ'#39','
      '                                        '#39'07'#39','#39'JULIJ'#39','
      '                                        '#39'08'#39','#39'AVGUST'#39','
      '                                        '#39'09'#39','#39'SEPTEMBER'#39','
      '                                        '#39'10'#39','#39'OKTOBER'#39','
      '                                        '#39'11'#39','#39'NOVEMBER'#39','
      
        '                                        '#39'DECEMBER'#39')),15) as MESE' +
        'C,'
      '       STR_MESTO.NAZIV as OBRAT,'
      '       SUM( ZNESEK ) NOCITVE'
      'FROM SINT_STORITVE,STR_MESTO'
      'WHERE SINT_STORITVE.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      SINT_STORITVE.OBRAT_ID BETWEEN :ObrOd AND :ObrDo and'
      '      DATUM BETWEEN :DatLOd AND :DatLDo'
      'GROUP BY DATUM,STR_MESTO.NAZIV')
    ValidateWithMask = True
    Left = 568
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = 999999999
      end
      item
        DataType = ftDateTime
        Name = 'DatOd'
        ParamType = ptUnknown
        Value = 36526d
      end
      item
        DataType = ftDateTime
        Name = 'DatDo'
        ParamType = ptUnknown
        Value = 36545d
      end
      item
        DataType = ftInteger
        Name = 'ObrOd'
        ParamType = ptUnknown
        Value = 1
      end
      item
        DataType = ftInteger
        Name = 'ObrDo'
        ParamType = ptUnknown
        Value = 999999999
      end
      item
        DataType = ftDateTime
        Name = 'DatLOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DatLDo'
        ParamType = ptUnknown
      end>
  end
end
