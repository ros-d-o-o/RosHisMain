object FrmZpoTipih: TFrmZpoTipih
  Left = 328
  Top = 197
  Width = 840
  Height = 517
  Caption = 'ZASEDENOST PO TIPIH PROSTOROV'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 438
    Width = 832
    Height = 33
    Align = alBottom
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 524
      Top = 4
      Width = 75
      Height = 25
      TabOrder = 2
      Kind = bkClose
    end
    object btnTiskaj: TBitBtn
      Left = 316
      Top = 4
      Width = 94
      Height = 25
      Caption = '&Tiskaj - tipi'
      TabOrder = 0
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
    object btnTistaj_dnevi: TBitBtn
      Left = 420
      Top = 4
      Width = 94
      Height = 25
      Caption = '&Tiskaj - dnevi'
      TabOrder = 1
      OnClick = btnTistaj_dneviClick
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
  object dpZpoZipih: TDecisionPivot
    Left = 0
    Top = 65
    Width = 832
    Height = 33
    ButtonAutoSize = True
    DecisionSource = dmDQInverti.dsDInverti
    GroupLayout = xtHorizontal
    Groups = [xtRows, xtColumns, xtSummaries]
    ButtonSpacing = 3
    ButtonWidth = 64
    ButtonHeight = 24
    GroupSpacing = 10
    BorderWidth = 3
    BorderStyle = bsNone
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
  end
  object grdZpoTipih: TDecisionGrid
    Left = 0
    Top = 98
    Width = 832
    Height = 340
    Options = [cgGridLines, cgPivotable]
    DefaultColWidth = 65
    DefaultRowHeight = 20
    CaptionColor = clActiveCaption
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clCaptionText
    CaptionFont.Height = -11
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = []
    DataColor = clInfoBk
    DataSumColor = clSilver
    DataFont.Charset = DEFAULT_CHARSET
    DataFont.Color = clWindowText
    DataFont.Height = -11
    DataFont.Name = 'MS Sans Serif'
    DataFont.Style = []
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = dmDQInverti.dsDInverti
    Dimensions = <
      item
        FieldName = 'Tip Prostora'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Datum'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Rezervirano'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Zasedeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Potrjeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Zasedeno+Potrjeno'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Zased+Potrjeno+Rezerv'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Kapaciteta'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end
      item
        FieldName = 'Prosto'
        Color = clNone
        Alignment = taCenter
        Subtotals = True
      end>
    Totals = True
    ShowCubeEditor = False
    Align = alClient
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 2
    OnDecisionDrawCell = grdZpoTipihDecisionDrawCell
    OnEnter = grdZpoTipihEnter
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 471
    Width = 832
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 832
    Height = 65
    Align = alTop
    TabOrder = 4
    object Label2: TLabel
      Left = 24
      Top = 16
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 24
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 168
      Top = 40
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 80
      Top = 36
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 0
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 225
      Top = 36
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 1
      OnExit = edDatumDoExit
    end
    object cbObrat: TComboBox
      Left = 80
      Top = 12
      Width = 225
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
      OnChange = cbObratChange
    end
    object cbZakup: TCheckBox
      Left = 322
      Top = 38
      Width = 111
      Height = 17
      Caption = 'Upoatevaj zakup'
      TabOrder = 3
    end
  end
  object sqlOsnZ_tip: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR.KATEGORIJA_ID * 100 + INVERTI.TIP_PROSTOR_ID ' +
        'as TIP_PROSTOR_ID,'
      '       INVERTI.TIP_PROSTOR_ID as TIP_PROSTOR_ORG, INVERTI.DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) POTRJENO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASREZPOT,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M(TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) PROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:DAT_OD AND INV' +
        'ERTI.DATUM <=:DAT_DO AND INVERTI.OBRAT_ID = :OBRAT'
      
        'GROUP BY TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TIP_PROSTOR_ID, INVE' +
        'RTI.DATUM'
      '')
    Params.Data = {
      01000300064441545F4F4400000000064441545F444F00000000054F42524154
      00000000}
    Left = 630
    Top = 16
  end
  object sqlOsn_tip: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR.KATEGORIJA_ID * 100 + INVERTI.TIP_PROSTOR_ID ' +
        'as TIP_PROSTOR_ID,'
      '       DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) POTRJENO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASREZPOT,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M(TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) PROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:DAT_OD AND INV' +
        'ERTI.DATUM <=:DAT_DO AND INVERTI.OBRAT_ID = :OBRAT'
      
        'GROUP BY TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TIP_PROSTOR_ID, INVE' +
        'RTI.DATUM'
      
        'ORDER BY TIP_PROSTOR.KATEGORIJA_ID, INVERTI.TIP_PROSTOR_ID, INVE' +
        'RTI.DATUM'
      '')
    Params.Data = {
      01000300064441545F4F4400000000064441545F444F00000000054F42524154
      00000000}
    Left = 452
    Top = 12
  end
  object sqlOsn_sort: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR.SORT_ID * 100 + INVERTI.TIP_PROSTOR_ID as TIP' +
        '_PROSTOR_ID,'
      '       DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) POTRJENO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASREZPOT,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M(TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) PROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:DAT_OD AND INV' +
        'ERTI.DATUM <=:DAT_DO AND INVERTI.OBRAT_ID = :OBRAT'
      
        'GROUP BY TIP_PROSTOR.SORT_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DA' +
        'TUM'
      
        'ORDER BY TIP_PROSTOR.SORT_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DA' +
        'TUM'
      '')
    Params.Data = {
      01000300064441545F4F4400000000064441545F444F00000000054F42524154
      00000000}
    Left = 534
    Top = 12
  end
  object sqlOsnZ_sort: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'SELECT TIP_PROSTOR.SORT_ID * 100 + INVERTI.TIP_PROSTOR_ID as TIP' +
        '_PROSTOR_ID,'
      '       INVERTI.TIP_PROSTOR_ID as TIP_PROSTOR_ORG, INVERTI.DATUM,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) REZERVIRANO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDENO,'
      
        '( SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) POTRJENO,'
      
        '( SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASEDPOT,'
      
        '( SUM(REZERVIRANO)+((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SUM(' +
        'TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(ZASEDENO)+ ((SUM(ZASEDENO_M)+SUM(ZASEDENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) +'
      
        '  SUM(POTRJENO)+ ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PROS' +
        'TOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) ZASREZPOT,'
      '( SUM(KAPACITETA) ) KAPACITETA,'
      '( SUM(KAPACITETA) -'
      
        '  SUM(REZERVIRANO) - ((SUM(REZERVIRANO_M)+SUM(REZERVIRANO_Z))/SU' +
        'M(TIP_PROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(POTRJENO) - ((SUM(POTRJENO_M)+SUM(POTRJENO_Z))/SUM(TIP_PRO' +
        'STOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) -'
      
        '  SUM(ZASEDENO) - ((SUM(ZASEDENO_M) + SUM(ZASEDENO_Z))/SUM(TIP_P' +
        'ROSTOR.ST_LEZISC+TIP_PROSTOR.ST_POM_LEZISC)) ) PROSTO'
      'FROM INVERTI,TIP_PROSTOR'
      'WHERE TIP_PROSTOR.VRSTA_PROSTORA = 0 AND'
      '      INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AND'
      
        '      INVERTI.PROSTOR_ID = 0 AND INVERTI.DATUM >=:DAT_OD AND INV' +
        'ERTI.DATUM <=:DAT_DO AND INVERTI.OBRAT_ID = :OBRAT'
      
        'GROUP BY TIP_PROSTOR.SORT_ID, INVERTI.TIP_PROSTOR_ID, INVERTI.DA' +
        'TUM'
      '')
    Params.Data = {
      01000300064441545F4F4400000000064441545F444F00000000054F42524154
      00000000}
    Left = 724
    Top = 16
  end
end
