object frmPlahtaKreditor: TfrmPlahtaKreditor
  Left = 134
  Top = 64
  Caption = 'Plan kreditorjev'
  ClientHeight = 578
  ClientWidth = 1028
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1028
    Height = 137
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 426
      Top = 8
      Width = 123
      Height = 13
      Caption = 'PLAN KREDITORJEV'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 660
      Top = 16
      Width = 32
      Height = 13
      Caption = 'Label3'
      Visible = False
    end
    object Label2: TLabel
      Left = 8
      Top = 12
      Width = 26
      Height = 13
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 8
      Top = 36
      Width = 52
      Height = 13
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 176
      Top = 36
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label6: TLabel
      Left = 8
      Top = 62
      Width = 60
      Height = 13
      Caption = 'Od kreditorja'
    end
    object Label7: TLabel
      Left = 8
      Top = 84
      Width = 60
      Height = 13
      Caption = 'Do kreditorja'
    end
    object Label8: TLabel
      Left = 376
      Top = 74
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 6
      Top = 113
      Width = 74
      Height = 13
      Caption = 'Oblika pregleda'
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 99
      Width = 270
      Height = 33
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Vse rezervacije'
        'Samo alotmani')
      TabOrder = 7
    end
    object cbObrat: TComboBox
      Left = 88
      Top = 8
      Width = 225
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = cbObratChange
      OnExit = cbObratExit
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 88
      Top = 32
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
      UnboundDataType = wwDTEdtDate
      OnExit = edDatumOdExit
    end
    object edDatumDo: TwwDBDateTimePicker
      Left = 233
      Top = 32
      Width = 80
      Height = 21
      CalendarAttributes.Font.Charset = DEFAULT_CHARSET
      CalendarAttributes.Font.Color = clWindowText
      CalendarAttributes.Font.Height = -11
      CalendarAttributes.Font.Name = 'MS Sans Serif'
      CalendarAttributes.Font.Style = []
      Epoch = 1950
      ShowButton = True
      TabOrder = 2
      OnExit = edDatumDoExit
    end
    object btnPrikaz: TBitBtn
      Left = 376
      Top = 105
      Width = 75
      Height = 25
      Caption = 'Prika'#382'i'
      TabOrder = 8
      OnClick = btnPrikazClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF33339993707399933333773337F3777FF3399933000339
        9933377333777F3377F3399333707333993337733337333337FF993333333333
        399377F33333F333377F993333303333399377F33337FF333373993333707333
        333377F333777F333333993333101333333377F333777F3FFFFF993333000399
        999377FF33777F77777F3993330003399993373FF3777F37777F399933000333
        99933773FF777F3F777F339993707399999333773F373F77777F333999999999
        3393333777333777337333333999993333333333377777333333}
      NumGlyphs = 2
    end
    object edOdKred: TEdit
      Left = 88
      Top = 58
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 148
      Top = 58
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 88
      Top = 80
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 5
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 148
      Top = 80
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 6
      Text = 'NazivDoKred'
    end
    object cbVsiObrati: TCheckBox
      Left = 326
      Top = 10
      Width = 65
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 9
    end
  end
  object DecisionGrid1: TDecisionGrid
    Left = 0
    Top = 172
    Width = 1028
    Height = 155
    Options = [cgGridLines]
    DefaultColWidth = 33
    DefaultRowHeight = 22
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
    DataFont.Style = [fsBold]
    LabelFont.Charset = DEFAULT_CHARSET
    LabelFont.Color = clWindowText
    LabelFont.Height = -11
    LabelFont.Name = 'MS Sans Serif'
    LabelFont.Style = []
    LabelColor = clBtnFace
    LabelSumColor = clInactiveCaption
    DecisionSource = dsPlanKreditor
    Dimensions = <
      item
        FieldName = 'Obrat'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Kategorija'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Partner'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Tip prostora'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Oznaka'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = 'Datum'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = #352'tevilo sob'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end
      item
        FieldName = #352'tevilo oseb'
        Color = clNone
        Alignment = taCenter
        Subtotals = False
      end>
    Totals = False
    ShowCubeEditor = False
    Align = alTop
    Color = clBtnFace
    GridLineWidth = 1
    GridLineColor = clWindowText
    TabOrder = 1
    OnDecisionDrawCell = DecisionGrid1DecisionDrawCell
    OnDecisionExamineCell = DecisionGrid1DecisionExamineCell
  end
  object D_P: TDecisionPivot
    Left = 0
    Top = 137
    Width = 1028
    Height = 35
    ButtonAutoSize = True
    DecisionSource = dsPlanKreditor
    GroupLayout = xtHorizontal
    Groups = [xtRows, xtSummaries]
    ButtonSpacing = 3
    ButtonWidth = 64
    ButtonHeight = 24
    GroupSpacing = 10
    BorderWidth = 3
    BorderStyle = bsNone
    Align = alTop
    TabOrder = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 559
    Width = 1028
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 525
    Width = 1028
    Height = 34
    Align = alBottom
    TabOrder = 3
    object btnCancel: TBitBtn
      Left = 648
      Top = 5
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkClose
    end
    object btnGraf: TBitBtn
      Left = 136
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Obrat'
      TabOrder = 1
      OnClick = btnGrafClick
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
    object BitBtn1: TBitBtn
      Left = 214
      Top = 4
      Width = 75
      Height = 25
      Caption = 'Partner'
      TabOrder = 2
      OnClick = BitBtn1Click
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
    object cbBarvaj: TCheckBox
      Left = 24
      Top = 8
      Width = 57
      Height = 17
      Caption = 'Barvaj'
      TabOrder = 3
      OnClick = cbBarvajClick
    end
    object btnTiskaj: TBitBtn
      Left = 304
      Top = 4
      Width = 90
      Height = 25
      Caption = 'Po kreditorjih'
      TabOrder = 4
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
    object BitBtn2: TBitBtn
      Left = 396
      Top = 4
      Width = 90
      Height = 25
      Caption = 'Po oznaki'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn2Click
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
  object cxDBPivotGrid1: TcxDBPivotGrid
    Left = 0
    Top = 327
    Width = 1028
    Height = 198
    Align = alClient
    DataSource = dsPlanKred
    Groups = <
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 1'
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 2'
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 3'
      end>
    OptionsDataField.Width = 50
    OptionsView.ColumnFields = False
    OptionsView.ColumnGrandTotals = False
    OptionsView.ColumnTotals = False
    OptionsView.DataFields = False
    TabOrder = 5
    OnCustomDrawColumnHeader = cxDBPivotGrid1CustomDrawColumnHeader
    OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
    OnDblClick = cxDBPivotGrid1DblClick
    OnMouseDown = cxDBPivotGrid1MouseDown
    object cxDBPivotGrid1KATEGORIJA: TcxDBPivotGridField
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Kategorija'
      DataBinding.FieldName = 'KATEGORIJA'
      GroupIndex = 0
      GroupExpanded = False
      Visible = True
      Width = 120
    end
    object cxDBPivotGrid1NAZIVPARTNER: TcxDBPivotGridField
      Area = faRow
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Partner'
      DataBinding.FieldName = 'NAZIVPARTNER'
      GroupIndex = 1
      GroupExpanded = False
      TotalsVisibility = tvNone
      Visible = True
      Width = 220
    end
    object cxDBPivotGrid1OZNAKA: TcxDBPivotGridField
      Area = faRow
      AreaIndex = 1
      IsCaptionAssigned = True
      Caption = 'Oznaka'
      DataBinding.FieldName = 'OZNAKA'
      GroupIndex = 2
      GroupExpanded = False
      Visible = True
      Width = 40
    end
    object cxDBPivotGrid1DATUM: TcxDBPivotGridField
      Area = faColumn
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Datum'
      DataBinding.FieldName = 'DATUM'
      DisplayFormat = 'dd.mm'
      Options.Moving = False
      Visible = True
      Width = 42
    end
    object cxDBPivotGrid1KOLIKO_S: TcxDBPivotGridField
      Area = faData
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Sob'
      DataBinding.FieldName = 'KOLIKO_S'
      DisplayFormat = '###'
      Visible = True
    end
  end
  object sqlPlanKreditor: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.OBRAT_ID, STR_MESTO.NAZIV as NazivObrat, A.PARTNER_ID, ' +
        'SUBSTR(NVL(PARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39'),1,40) as NazivPartner,'
      '       A.TIP_PROSTOR_ID, A.NAZIV,'
      '       A.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       OZNAKA, DATUM,'
      '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O'
      'from ('
      '  select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, TIP_PR' +
        'OSTOR.KATEGORIJA_ID,'
      '         '#39' Z    '#39' as OZNAKA,'
      '         sum(ZAKUP.STEVILO) as KOLIKO_S,'
      '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O'
      '  from ZAKUP,DATUM,TIP_PROSTOR'
      '  where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '        ZAKUP.PARTNER_ID >= :OdKred and'
      '        ZAKUP.PARTNER_ID <= :DoKred and'
      '        ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '        DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 ' +
        'and'
      '        ZAKUP.DATUM_DO >= :DOd and'
      '        ZAKUP.DATUM_OD <= :DDo and'
      '        DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KA' +
        'TEGORIJA_ID,'
      '           DATUM.DATUM'
      'union all'
      '  select DATUM, OBRAT_ID, PARTNER_ID,'
      '         TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID,'
      '         OZNAKA,'
      '         sum(KOLIKO_S) as KOLIKO_S,'
      '         sum(KOLIKO_O) as KOLIKO_O'
      '  from ('
      
        '  select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.' +
        'PARTNER_ID,'
      
        '         REZERV_DOLOCILA.TIP_PROSTORA as TIP_PROSTOR_ID, TIP_PRO' +
        'STOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39') as OZNAKA,'
      
        '         sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZ' +
        'ERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                 -1, REZERV_DOLO' +
        'CILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                 / (REZERV_DOLOC' +
        'ILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S,'
      
        '         sum(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORIS' +
        'TI_OSEB) as KOLIKO_O'
      '  from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR'
      
        '  where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_I' +
        'D and'
      '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '        ((0 = :OpId) OR'
      
        '         (REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODB' +
        'A_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AN' +
        'D DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO))'
      '         ) and'
      
        '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA' +
        '_ID and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and'
      '        REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and'
      '        nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '        DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1 and'
      '        REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '        REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '        DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.PARTNER_ID,'
      
        '           Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39 +
        'n     '#39'),'
      
        '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV, TIP_P' +
        'ROSTOR.KATEGORIJA_ID,'
      '           DATUM.DATUM'
      '  union all'
      
        '  select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID a' +
        's PARTNER_ID,'
      
        '         PREMESTITEV.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, ' +
        'TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39') as OZNAKA,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PRIJAVA_ID )) as KOLIKO_O'
      '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR'
      
        '       where PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTO' +
        'R_ID and'
      
        '             PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROS' +
        'TORA and'
      '             ((0 = :OpId) OR'
      
        '              (REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.P' +
        'OGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_' +
        'ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO))'
      '              )'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC(PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred'
      '         and nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      
        '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPIN' +
        'A_ID,'
      
        '         PREMESTITEV.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV, TIP_PROST' +
        'OR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39')'
      #9'  )'
      #9'  group by DATUM, OBRAT_ID, PARTNER_ID,'
      '         TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID,'
      '         OZNAKA'
      'union all'
      
        '  select DATUM, OBRAT_ID, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KAT' +
        'EGORIJA_ID,'
      '           '#39'Prosto'#39' as OZNAKA,'
      
        '           Sum(Decode(ZAK_S,0,0,-1,500-REZ_S,ZAK_S-REZ_S)) as KO' +
        'LIKO_S,'
      
        '           Sum(Decode(ZAK_O,0,0,-1,500-REZ_O,ZAK_O-REZ_O)) as KO' +
        'LIKO_O'
      '  from ('
      
        '      select ZAK.DATUM, ZAK.OBRAT_ID, ZAK.POGODBA_ID, ZAK.PARTNE' +
        'R_ID,'
      '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV, ZAK.KATEGORIJA_ID,'
      '             ZAK.OPCIJA,'
      
        '             sum(Decode(ZAK.OPCIJA,-1,-1, case when ZAK.DATUM<Tr' +
        'unc(SysDate) OR Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1)=1 th' +
        'en ZAK.STEVILO else 0 end)) AS ZAK_S,'
      
        '             sum(Decode(ZAK.OPCIJA,-1,-1, case when ZAK.DATUM<Tr' +
        'unc(SysDate) OR Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1)=1 th' +
        'en ZAK.STEVILO*ZAK.ST_LEZISC else 0 end)) AS ZAK_O,'
      
        '             sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0' +
        ')) as REZ_O'
      
        '      from (select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID' +
        ', ZAKUP.PARTNER_ID,'
      
        '                   ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZ' +
        'IV, TIP_PROSTOR.KATEGORIJA_ID,'
      '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC,'
      '                   sum(ZAKUP.STEVILO) as STEVILO'
      '            from ZAKUP,DATUM,TIP_PROSTOR'
      
        '            where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR' +
        '_ID and'
      '            '#9'  TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '                  ZAKUP.PARTNER_ID >= :OdKred and'
      '                  ZAKUP.PARTNER_ID <= :DoKred and'
      '                  ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 and'
      '                  ZAKUP.DATUM_DO >= :DOd and'
      '                  ZAKUP.DATUM_OD <= :DDo and'
      '                  DATUM.DATUM >= :DOd and'
      '                  DATUM.DATUM <= :DDo'
      
        '            group by ZAKUP.OBRAT_ID,ZAKUP.POGODBA_ID,ZAKUP.PARTN' +
        'ER_ID,'
      
        '                     ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,TIP' +
        '_PROSTOR.KATEGORIJA_ID,DATUM.DATUM,'
      '                     ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK,'
      
        '           (select DATUM, OBRAT_ID, POGODBA_ID, PARTNER_ID, TIP_' +
        'PROSTORA,'
      '                  sum(REZ_S) as REZ_S,'
      '                  sum(REZ_O) as REZ_O'
      #9#9'    from ('
      
        #9#9'    select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERVACIJA.' +
        'POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID,'
      '                   REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '                   sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decod' +
        'e(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSE' +
        'B ),'
      
        '                                                           -1, R' +
        'EZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                           / (RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) REZ_' +
        'S,'
      
        '                   sum(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLO' +
        'CILA.KORISTI_OSEB) as REZ_O'
      '            from REZERV_DOLOCILA,REZERVACIJA,DATUM'
      
        '            where REZERVACIJA.POGODBA_ID = (select distinct ZAKU' +
        'P.POGODBA_ID from zakup'
      
        #9#9#9#9'                            where ZAKUP.POGODBA_ID=REZERVACI' +
        'JA.POGODBA_ID'
      
        '                                              and DATUM.DATUM BE' +
        'TWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO and ZAKUP.OBRAT_ID=REZER' +
        'V_DOLOCILA.OBRAT_ID) and'
      
        '                  REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and'
      '                  REZERV_DOLOCILA.PARTNER_ID >= :OdKred and'
      '                  REZERV_DOLOCILA.PARTNER_ID <= :DoKred and'
      
        '                  REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :D' +
        'oObr and'
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '                  DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC ' +
        'AND REZERV_DOLOCILA.DATUM_KON-1 and'
      '                  REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) an' +
        'd'
      '                  DATUM.datum >= :DOd and'
      '                  DATUM.datum <= :DDo'
      
        '            group by REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.POGODB' +
        'A_ID,REZERV_DOLOCILA.PARTNER_ID,'
      '                     REZERV_DOLOCILA.TIP_PROSTORA, DATUM.DATUM'
      #9#9#9'union all'
      
        '            select DATUM.DATUM, PREMESTITEV.OBRAT_ID, REZERVACIJ' +
        'A.POGODBA_ID, PRIJAVA.SKUPINA_ID as PARTNER_ID,'
      '                   PREMESTITEV.TIP_PROSTOR_ID,'
      
        '                   count(distinct decode(DATUM.DATUM - PRIJAVA.D' +
        'AT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as REZ_S,'
      
        '                   count(distinct decode(DATUM.DATUM - PRIJAVA.D' +
        'AT_ODH, 0, NULL, PREMESTITEV.PRIJAVA_ID )) as REZ_O'
      '              from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA'
      
        '             where REZERVACIJA.POGODBA_ID = (select distinct ZAK' +
        'UP.POGODBA_ID from zakup'
      
        '      '#9#9#9#9'                            where ZAKUP.POGODBA_ID=REZ' +
        'ERVACIJA.POGODBA_ID'
      
        '                                                    and DATUM.DA' +
        'TUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO and ZAKUP.OBRAT_ID' +
        '=PREMESTITEV.OBRAT_ID)'
      
        '               and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVAC' +
        'IJA_ID(+)'
      '               and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '               and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                        and (DATUM.DATUM between TRUNC (PREMESTI' +
        'TEV.DAT_ZAC)'
      
        '                                    and PREMESTITEV.DAT_KON - 1 ' +
        ' )  )'
      '                    or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                        and (DATUM.DATUM between   TRUNC (PREMES' +
        'TITEV.DAT_ZAC) + 1'
      
        '                                    and PREMESTITEV.DAT_KON  )  ' +
        ')'
      '                    or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                        and (DATUM.DATUM between TRUNC (PREMESTI' +
        'TEV.DAT_ZAC)'
      
        '                                    and PREMESTITEV.DAT_KON  )  ' +
        ')  )'
      '               and PREMESTITEV.DAT_KON >= :DOd'
      '               and TRUNC(PREMESTITEV.DAT_ZAC) <= :DDo'
      '               and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '               and PREMESTITEV.VRSTA_PROSTORA = 0'
      '               and PREMESTITEV.VRSTA_STORITVE = 3'
      '               and nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred'
      '               and nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred'
      
        '               and PREMESTITEV.OBRAT_ID between :OdObr AND :DoOb' +
        'r'
      '               and DATUM.DATUM >= :DOd'
      '               and DATUM.DATUM <= :DDo'
      
        '            group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, REZERVAC' +
        'IJA.POGODBA_ID, PRIJAVA.SKUPINA_ID,'
      '                     PREMESTITEV.TIP_PROSTOR_ID'
      #9#9#9')'
      
        '            group by DATUM, OBRAT_ID, POGODBA_ID, PARTNER_ID, TI' +
        'P_PROSTORA) REZ'
      '      where ZAK.DATUM = REZ.DATUM(+) AND'
      '            ZAK.OBRAT_ID = REZ.OBRAT_ID(+) AND'
      '            ZAK.PARTNER_ID = REZ.PARTNER_ID(+) AND'
      '            ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA(+) AND'
      '            ZAK.POGODBA_ID = REZ.POGODBA_ID(+)'
      '      group by ZAK.OBRAT_ID,ZAK.POGODBA_ID,ZAK.PARTNER_ID,'
      '               ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID,'
      '               ZAK.OPCIJA, ZAK.DATUM'
      '    union'
      
        '      select REZ.DATUM, REZ.OBRAT_ID, REZ.POGODBA_ID, REZ.PARTNE' +
        'R_ID,'
      '             REZ.TIP_PROSTORA,REZ.NAZIV, REZ.KATEGORIJA_ID,'
      '             nvl(ZAK.OPCIJA,-1) as OPCIJA,'
      
        '             sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, case when ZAK.' +
        'DATUM<Trunc(SysDate) OR Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA' +
        '+1)=1 then ZAK.STEVILO else 0 end)) AS ZAK_S,'
      
        '             sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, case when ZAK.' +
        'DATUM<Trunc(SysDate) OR Sign(ZAK.DATUM-Trunc(SysDate)-ZAK.OPCIJA' +
        '+1)=1 then ZAK.STEVILO*ZAK.ST_LEZISC else 0 end)) AS ZAK_O,'
      
        '             sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0' +
        ')) as REZ_O'
      
        '      from (select DATUM, OBRAT_ID, POGODBA_ID, PARTNER_ID, TIP_' +
        'PROSTORA, NAZIV, KATEGORIJA_ID,'
      '                  sum(REZ_S) as REZ_S,'
      '                  sum(REZ_O) as REZ_O'
      #9#9'    from ('
      
        #9'        select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERVACI' +
        'JA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID,'
      
        '                   REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZI' +
        'V as NAZIV, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '                   sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decod' +
        'e(sign(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSE' +
        'B ),'
      
        '                                                           -1, R' +
        'EZERV_DOLOCILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                           / (RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) REZ_' +
        'S,'
      
        '                   sum(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLO' +
        'CILA.KORISTI_OSEB) as REZ_O'
      '            from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR'
      
        '            where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP' +
        '_PROSTOR_ID and'
      '                  TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      
        '                  REZERVACIJA.POGODBA_ID = (select distinct ZAKU' +
        'P.POGODBA_ID from zakup'
      
        #9#9'                                    where ZAKUP.POGODBA_ID=REZ' +
        'ERVACIJA.POGODBA_ID'
      
        #9#9'                                      and DATUM.DATUM BETWEEN ' +
        'ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO and ZAKUP.OBRAT_ID=REZERV_DOLO' +
        'CILA.OBRAT_ID) and'
      
        '                  REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and'
      '                  REZERV_DOLOCILA.PARTNER_ID >= :OdKred and'
      '                  REZERV_DOLOCILA.PARTNER_ID <= :DoKred and'
      
        '                  REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :D' +
        'oObr and'
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '                  DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC ' +
        'AND REZERV_DOLOCILA.DATUM_KON-1 and'
      '                  REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      
        '                  REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) an' +
        'd'
      '                  DATUM.datum >= :DOd and'
      '                  DATUM.datum <= :DDo'
      
        '            group by REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.POGODB' +
        'A_ID,REZERV_DOLOCILA.PARTNER_ID,'
      
        '                     REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NA' +
        'ZIV, TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM'
      '         union all'
      
        '            select DATUM.DATUM, PREMESTITEV.OBRAT_ID, REZERVACIJ' +
        'A.POGODBA_ID, PRIJAVA.SKUPINA_ID as PARTNER_ID,'
      
        '                   PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV' +
        ' as NAZIV, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '                   count(distinct decode(DATUM.DATUM - PRIJAVA.D' +
        'AT_ODH, 0, NULL, PREMESTITEV.PROSTOR_ID )) as REZ_S,'
      
        '                   count(distinct decode(DATUM.DATUM - PRIJAVA.D' +
        'AT_ODH, 0, NULL, PREMESTITEV.PRIJAVA_ID )) as REZ_O'
      
        '              from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PRO' +
        'STOR'
      
        '             where PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_' +
        'PROSTOR_ID'
      
        #9#9#9'   and PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTOR' +
        'A'
      
        #9#9#9'   and REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODB' +
        'A_ID from zakup'
      
        '      '#9#9#9#9'                            where ZAKUP.POGODBA_ID=REZ' +
        'ERVACIJA.POGODBA_ID'
      
        '                                                    and DATUM.DA' +
        'TUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO and ZAKUP.OBRAT_ID' +
        '=PREMESTITEV.OBRAT_ID)'
      
        '               and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVAC' +
        'IJA_ID(+)'
      '               and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '               and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                        and (DATUM.DATUM between TRUNC (PREMESTI' +
        'TEV.DAT_ZAC)'
      
        '                                    and PREMESTITEV.DAT_KON - 1 ' +
        ' )  )'
      '                    or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                        and (DATUM.DATUM between   TRUNC (PREMES' +
        'TITEV.DAT_ZAC) + 1'
      
        '                                    and PREMESTITEV.DAT_KON  )  ' +
        ')'
      '                    or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                        and (DATUM.DATUM between TRUNC (PREMESTI' +
        'TEV.DAT_ZAC)'
      
        '                                    and PREMESTITEV.DAT_KON  )  ' +
        ')  )'
      '               and PREMESTITEV.DAT_KON >= :DOd'
      '               and TRUNC(PREMESTITEV.DAT_ZAC) <= :DDo'
      '               and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '               and PREMESTITEV.VRSTA_PROSTORA = 0'
      '               and PREMESTITEV.VRSTA_STORITVE = 3'
      '               and nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred'
      '               and nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred'
      
        '               and PREMESTITEV.OBRAT_ID between :OdObr AND :DoOb' +
        'r'
      '               and DATUM.DATUM >= :DOd'
      '               and DATUM.DATUM <= :DDo'
      
        '            group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, REZERVAC' +
        'IJA.POGODBA_ID, PRIJAVA.SKUPINA_ID,'
      
        '                     PREMESTITEV.TIP_PROSTOR_ID, TIP_PROSTOR.NAZ' +
        'IV, TIP_PROSTOR.KATEGORIJA_ID'
      #9#9#9')'
      
        '            group by DATUM, OBRAT_ID, POGODBA_ID, PARTNER_ID, TI' +
        'P_PROSTORA, NAZIV, KATEGORIJA_ID) REZ,'
      
        '           (select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID' +
        ', ZAKUP.PARTNER_ID,'
      '                   ZAKUP.TIP_PROSTOR_ID,'
      '                   ZAKUP.OPCIJA, TIP_PROSTOR.ST_LEZISC,'
      '                   sum(ZAKUP.STEVILO) as STEVILO'
      '            from ZAKUP,DATUM,TIP_PROSTOR'
      
        '            where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR' +
        '_ID and'
      '            '#9'  TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '                  ZAKUP.PARTNER_ID >= :OdKred and'
      '                  ZAKUP.PARTNER_ID <= :DoKred and'
      '                  ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 and'
      '                  ZAKUP.DATUM_DO >= :DOd and'
      '                  ZAKUP.DATUM_OD <= :DDo and'
      '                  DATUM.DATUM >= :DOd and'
      '                  DATUM.DATUM <= :DDo'
      
        '            group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PART' +
        'NER_ID,'
      '                     ZAKUP.TIP_PROSTOR_ID, DATUM.DATUM,'
      '                     ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK'
      '      where REZ.DATUM = ZAK.DATUM(+) AND'
      '            REZ.OBRAT_ID = ZAK.OBRAT_ID(+) AND'
      '            REZ.PARTNER_ID = ZAK.PARTNER_ID(+) AND'
      '            REZ.TIP_PROSTORA = ZAK.TIP_PROSTOR_ID(+) AND'
      '            REZ.POGODBA_ID = ZAK.POGODBA_ID(+)'
      '      group by REZ.POGODBA_ID,REZ.OBRAT_ID, REZ.PARTNER_ID,'
      '               REZ.TIP_PROSTORA,REZ.NAZIV, REZ.KATEGORIJA_ID,'
      '               ZAK.OPCIJA, REZ.DATUM'
      
        '    ) group by DATUM, OBRAT_ID, PARTNER_ID, TIP_PROSTOR_ID, NAZI' +
        'V,KATEGORIJA_ID'
      ') A, STR_MESTO, PARTNER, KATEGORIJA'
      'where'
      '  A.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+)'
      
        'group by A.OBRAT_ID, STR_MESTO.NAZIV, A.PARTNER_ID, SUBSTR(NVL(P' +
        'ARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39'),1,40),'
      
        '         A.TIP_PROSTOR_ID, A.NAZIV, A.KATEGORIJA_ID, KATEGORIJA.' +
        'NAZIV,'
      '         OZNAKA, DATUM'
      'order by A.OBRAT_ID, STR_MESTO.NAZIV,'
      '         A.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      
        '         A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39')' +
        ',1,40),'
      '         A.TIP_PROSTOR_ID, A.NAZIV,'
      '         OZNAKA, DATUM'
      '')
    Left = 476
    Top = 28
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OpId'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OpId'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end>
    object sqlPlanKreditorOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
    object sqlPlanKreditorNAZIVOBRAT: TStringField
      FieldName = 'NAZIVOBRAT'
      Size = 30
    end
    object sqlPlanKreditorKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
    end
    object sqlPlanKreditorKATEGORIJA: TStringField
      FieldName = 'KATEGORIJA'
      Size = 30
    end
    object sqlPlanKreditorPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlPlanKreditorNAZIVPARTNER: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIVPARTNER'
      Size = 40
    end
    object sqlPlanKreditorTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object sqlPlanKreditorNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPlanKreditorOZNAKA: TStringField
      Alignment = taCenter
      DisplayWidth = 6
      FieldName = 'OZNAKA'
      Size = 6
    end
    object sqlPlanKreditorDATUM: TDateTimeField
      FieldName = 'DATUM'
      DisplayFormat = 'dd.mm'
    end
    object sqlPlanKreditorKOLIKO_S: TFloatField
      Alignment = taCenter
      FieldName = 'KOLIKO_S'
    end
    object sqlPlanKreditorKOLIKO_O: TFloatField
      Alignment = taCenter
      FieldName = 'KOLIKO_O'
    end
  end
  object dcPlanKreditor: TDecisionCube
    DataSet = sqlPlanKreditor
    DimensionMap = <
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'OBRAT_ID'
        Name = 'OBRAT_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = -1
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'NAZIVOBRAT'
        Name = 'Obrat'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'KATEGORIJA_ID'
        Name = 'KATEGORIJA_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'KATEGORIJA'
        Name = 'Kategorija'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'PARTNER_ID'
        Name = 'PARTNER_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 1
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'NAZIVPARTNER'
        Name = 'Partner'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diInactive
        FieldType = ftFloat
        Fieldname = 'TIP_PROSTOR_ID'
        Name = 'TIP_PROSTOR_ID'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 2
        Active = False
      end
      item
        ActiveFlag = diAsNeeded
        FieldType = ftString
        Fieldname = 'NAZIV'
        Name = 'Tip prostora'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diActive
        FieldType = ftString
        Fieldname = 'OZNAKA'
        Name = 'Oznaka'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 3
        Active = True
      end
      item
        ActiveFlag = diActive
        FieldType = ftDateTime
        Fieldname = 'DATUM'
        Name = 'Datum'
        DerivedFrom = -1
        DimensionType = dimDimension
        BinType = binNone
        ValueCount = 30
        Active = True
        StartValue = 36526.000000000000000000
      end
      item
        ActiveFlag = diActive
        FieldType = ftFloat
        Fieldname = 'KOLIKO_S'
        Name = #352'tevilo sob'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end
      item
        ActiveFlag = diActive
        FieldType = ftFloat
        Fieldname = 'KOLIKO_O'
        Name = #352'tevilo oseb'
        DerivedFrom = -1
        DimensionType = dimGenericAgg
        BinType = binNone
        ValueCount = -1
        Active = True
      end>
    ShowProgressDialog = False
    MaxDimensions = 6
    MaxSummaries = 10
    MaxCells = 0
    Left = 552
    Top = 24
  end
  object dsPlanKreditor: TDecisionSource
    DecisionCube = dcPlanKreditor
    ControlType = xtCheck
    SparseRows = False
    SparseCols = False
    OnLayoutChange = dsPlanKreditorLayoutChange
    Left = 640
    Top = 24
    DimensionCount = 6
    SummaryCount = 2
    CurrentSummary = 0
    SparseRows = False
    SparseCols = False
    DimensionInfo = (
      1
      -1
      2
      0
      0
      1
      0
      1
      1
      -1
      1
      1
      1
      2
      0
      1
      -1
      2
      3
      0
      1
      2
      1
      4
      0
      2
      0
      1
      0
      0)
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.OBRAT_ID, A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'#39#729'INDI' +
        'VIDUALNI'#39'),1,40) as NazivPartner,'
      '       A.TIP_PROSTOR_ID, A.NAZIV,'
      '       A.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       OZNAKA, DATUM,'
      '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O'
      'from ('
      '  select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, TIP_PR' +
        'OSTOR.KATEGORIJA_ID,'
      '         '#39' Z    '#39' as OZNAKA,'
      '         sum(ZAKUP.STEVILO) as KOLIKO_S,'
      '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O'
      '  from ZAKUP,DATUM,TIP_PROSTOR'
      '  where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      #9#9'TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '        ZAKUP.PARTNER_ID >= :OdKred and'
      '        ZAKUP.PARTNER_ID <= :DoKred and'
      '        ZAKUP.OBRAT_ID between :OdObr AND :DoObr and '
      
        '        DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 ' +
        'and'
      '        ZAKUP.DATUM_DO >= :DOd and'
      '        ZAKUP.DATUM_OD <= :DDo and'
      '        DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KA' +
        'TEGORIJA_ID,'
      '           DATUM.DATUM'
      'union all'
      
        '  select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.' +
        'PARTNER_ID,'
      
        '         REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV as NAZIV' +
        ', TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'N ' +
        '    '#39') as OZNAKA,'
      '         sum(REZERV_DOLOCILA.KOLIKO_SOB) as KOLIKO_S,'
      '         sum(REZERV_DOLOCILA.KOLIKO_OSEB) as KOLIKO_O'
      '  from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR'
      
        '  where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_I' +
        'D and'
      #9#9'TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      #9#9'((0 = :OpId) OR'
      
        '         (REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODB' +
        'A_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AN' +
        'D DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO))'
      #9#9' ) and '
      
        '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA' +
        '_ID and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and'
      '        REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and '
      '        nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '        DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1 and'
      '        REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      #9#9'DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.PARTNER_ID,'
      
        '           Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39 +
        'N     '#39'),'
      
        '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV, TIP_P' +
        'ROSTOR.KATEGORIJA_ID,'
      '           DATUM.DATUM'
      'union all'
      
        '  select DATUM, OBRAT_ID, PARTNER_ID, TIP_PROSTOR_ID, NAZIV, KAT' +
        'EGORIJA_ID,'
      '           '#39'Prosto'#39' as OZNAKA,'
      
        '           Sum(Decode(ZAK_S,0,0,-1,200-REZ_S,ZAK_S-REZ_S)) as KO' +
        'LIKO_S,'
      
        '           Sum(Decode(ZAK_O,0,0,-1,200-REZ_O,ZAK_O-REZ_O)) as KO' +
        'LIKO_O'
      '  from ('
      
        '      select ZAK.DATUM, ZAK.OBRAT_ID, ZAK.POGODBA_ID, ZAK.PARTNE' +
        'R_ID, '
      '             ZAK.TIP_PROSTOR_ID,ZAK.NAZIV, ZAK.KATEGORIJA_ID,'
      '             ZAK.OPCIJA,'
      
        '             sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-' +
        'Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S,'
      
        '             sum(Decode(ZAK.OPCIJA,-1,-1, Decode(Sign(ZAK.DATUM-' +
        'Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC,0))) AS' +
        ' ZAK_O,'
      
        '             sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0' +
        ')) as REZ_O'
      
        '      from (select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID' +
        ', ZAKUP.PARTNER_ID,'
      
        '                   ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZ' +
        'IV, TIP_PROSTOR.KATEGORIJA_ID,'
      '                   ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC,'
      '                   sum(ZAKUP.STEVILO) as STEVILO'
      '            from ZAKUP,DATUM,TIP_PROSTOR'
      
        '            where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR' +
        '_ID and'
      '            '#9'  TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '                  ZAKUP.PARTNER_ID >= :OdKred and'
      '                  ZAKUP.PARTNER_ID <= :DoKred and'
      '                  ZAKUP.OBRAT_ID between :OdObr AND :DoObr and '
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 and'
      '                  ZAKUP.DATUM_DO >= :DOd and'
      '                  ZAKUP.DATUM_OD <= :DDo and'
      #9#9#9#9'  DATUM.DATUM >= :DOd and'
      '                  DATUM.DATUM <= :DDo'
      
        '            group by ZAKUP.OBRAT_ID,ZAKUP.POGODBA_ID,ZAKUP.PARTN' +
        'ER_ID,'
      
        '                     ZAKUP.TIP_PROSTOR_ID, TIP_PROSTOR.NAZIV,TIP' +
        '_PROSTOR.KATEGORIJA_ID,DATUM.DATUM,'
      '                     ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK,'
      
        '           (select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERV' +
        'ACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID,'
      '                   REZERV_DOLOCILA.TIP_PROSTORA,'
      '                   sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S,'
      '                   sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O'
      '            from REZERV_DOLOCILA,REZERVACIJA,DATUM'
      
        '            where REZERVACIJA.POGODBA_ID = (select distinct ZAKU' +
        'P.POGODBA_ID from zakup '
      
        #9#9#9#9'                            where ZAKUP.POGODBA_ID=REZERVACI' +
        'JA.POGODBA_ID '
      
        #9#9#9#9#9#9#9#9#9#9#9'  and DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DA' +
        'TUM_DO and ZAKUP.OBRAT_ID=REZERV_DOLOCILA.OBRAT_ID) and'
      
        '                  REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and'
      '                  REZERV_DOLOCILA.PARTNER_ID >= :OdKred and'
      '                  REZERV_DOLOCILA.PARTNER_ID <= :DoKred and'
      
        '                  REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :D' +
        'oObr and '
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '                  DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC ' +
        'AND REZERV_DOLOCILA.DATUM_KON-1 and'
      '                  REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      #9#9#9#9'  DATUM.datum >= :DOd and'
      '                  DATUM.datum <= :DDo'
      
        '            group by REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.POGODB' +
        'A_ID,REZERV_DOLOCILA.PARTNER_ID,'
      
        '                     REZERV_DOLOCILA.TIP_PROSTORA, DATUM.DATUM) ' +
        'REZ'
      '      where ZAK.DATUM = REZ.DATUM(+) AND'
      #9'        ZAK.OBRAT_ID = REZ.OBRAT_ID(+) AND'
      '            ZAK.PARTNER_ID = REZ.PARTNER_ID(+) AND'
      '            ZAK.TIP_PROSTOR_ID = REZ.TIP_PROSTORA(+) AND'
      '            ZAK.POGODBA_ID = REZ.POGODBA_ID(+)'
      '      group by ZAK.OBRAT_ID,ZAK.POGODBA_ID,ZAK.PARTNER_ID,'
      '               ZAK.TIP_PROSTOR_ID,ZAK.NAZIV,ZAK.KATEGORIJA_ID,'
      '               ZAK.OPCIJA, ZAK.DATUM'
      '    union '
      
        '      select REZ.DATUM, REZ.OBRAT_ID, REZ.POGODBA_ID, REZ.PARTNE' +
        'R_ID,'
      '             REZ.TIP_PROSTORA,REZ.NAZIV, REZ.KATEGORIJA_ID,'
      '             nvl(ZAK.OPCIJA,-1) as OPCIJA,'
      
        '             sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZA' +
        'K.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO,0))) AS ZAK_S' +
        ','
      
        '             sum(Decode(nvl(ZAK.OPCIJA,-1),-1,-1, Decode(Sign(ZA' +
        'K.DATUM-Trunc(SysDate)-ZAK.OPCIJA+1),1,ZAK.STEVILO*ZAK.ST_LEZISC' +
        ',0))) AS ZAK_O,'
      
        '             sum(nvl(REZ.REZ_S,0)) as REZ_S, sum(nvl(REZ.REZ_O,0' +
        ')) as REZ_O'
      
        '      from (select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERV' +
        'ACIJA.POGODBA_ID, REZERV_DOLOCILA.PARTNER_ID,'
      
        '                   REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZI' +
        'V as NAZIV, TIP_PROSTOR.KATEGORIJA_ID,'
      '                   sum(REZERV_DOLOCILA.KOLIKO_SOB) as REZ_S,'
      '                   sum(REZERV_DOLOCILA.KOLIKO_OSEB) as REZ_O'
      '            from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR'
      
        '            where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP' +
        '_PROSTOR_ID and'
      #9#9'          TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      
        '                  REZERVACIJA.POGODBA_ID = (select distinct ZAKU' +
        'P.POGODBA_ID from zakup '
      
        #9#9#9#9'                            where ZAKUP.POGODBA_ID=REZERVACI' +
        'JA.POGODBA_ID '
      
        #9#9#9#9#9#9#9#9#9#9#9'  and DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DA' +
        'TUM_DO and ZAKUP.OBRAT_ID=REZERV_DOLOCILA.OBRAT_ID) and'
      
        #9#9#9'      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJ' +
        'A_ID and'
      '                  REZERV_DOLOCILA.PARTNER_ID >= :OdKred and'
      '                  REZERV_DOLOCILA.PARTNER_ID <= :DoKred and'
      
        '                  REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :D' +
        'oObr and '
      '                  nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '                  DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC ' +
        'AND REZERV_DOLOCILA.DATUM_KON-1 and'
      '                  REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '                  REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      #9#9#9#9'  DATUM.datum >= :DOd and'
      '                  DATUM.datum <= :DDo'
      
        '            group by REZERV_DOLOCILA.OBRAT_ID,REZERVACIJA.POGODB' +
        'A_ID,REZERV_DOLOCILA.PARTNER_ID,'
      
        '                     REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NA' +
        'ZIV, TIP_PROSTOR.KATEGORIJA_ID,DATUM.DATUM) REZ,'
      
        '           (select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID' +
        ', ZAKUP.PARTNER_ID,'
      '                   ZAKUP.TIP_PROSTOR_ID,'
      '                   ZAKUP.OPCIJA, TIP_PROSTOR.ST_LEZISC,'
      '                   sum(ZAKUP.STEVILO) as STEVILO'
      '            from ZAKUP,DATUM,TIP_PROSTOR'
      
        '            where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR' +
        '_ID and'
      '            '#9'  TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '                  ZAKUP.PARTNER_ID >= :OdKred and'
      '                  ZAKUP.PARTNER_ID <= :DoKred and'
      '                  ZAKUP.OBRAT_ID between :OdObr AND :DoObr and '
      
        '                  DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.D' +
        'ATUM_DO-1 and'
      '                  ZAKUP.DATUM_DO >= :DOd and'
      '                  ZAKUP.DATUM_OD <= :DDo and'
      #9#9#9#9'  DATUM.DATUM >= :DOd and'
      '                  DATUM.DATUM <= :DDo'
      
        '            group by ZAKUP.OBRAT_ID, ZAKUP.POGODBA_ID,ZAKUP.PART' +
        'NER_ID,'
      '                     ZAKUP.TIP_PROSTOR_ID, DATUM.DATUM,'
      '                     ZAKUP.OPCIJA,TIP_PROSTOR.ST_LEZISC) ZAK'
      '      where REZ.DATUM = ZAK.DATUM(+) AND'
      '            REZ.OBRAT_ID = ZAK.OBRAT_ID(+) AND'
      '            REZ.PARTNER_ID = ZAK.PARTNER_ID(+) AND'
      '            REZ.TIP_PROSTORA = ZAK.TIP_PROSTOR_ID(+) AND'
      '            REZ.POGODBA_ID = ZAK.POGODBA_ID(+)'
      '      group by REZ.POGODBA_ID,REZ.OBRAT_ID, REZ.PARTNER_ID,'
      '               REZ.TIP_PROSTORA,REZ.NAZIV, REZ.KATEGORIJA_ID,'
      '               ZAK.OPCIJA, REZ.DATUM'
      
        '    ) group by DATUM, OBRAT_ID, PARTNER_ID, TIP_PROSTOR_ID, NAZI' +
        'V,KATEGORIJA_ID'
      ') A, STR_MESTO, PARTNER, KATEGORIJA'
      'where'
      '  A.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) '
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+)'
      
        'group by A.OBRAT_ID, A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'#39#729'IN' +
        'DIVIDUALNI'#39'),1,40),'
      
        '         A.TIP_PROSTOR_ID, A.NAZIV, A.KATEGORIJA_ID, KATEGORIJA.' +
        'NAZIV,'
      '         OZNAKA, DATUM')
    Left = 710
    Top = 10
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftUnknown
        Name = 'OpId'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftUnknown
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 37257d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 37288d
      end>
    object FloatField1: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object StringField1: TStringField
      FieldName = 'NAZIVPARTNER'
      Size = 40
    end
    object FloatField2: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
    end
    object StringField2: TStringField
      FieldName = 'NAZIV'
      Size = 30
    end
    object StringField3: TStringField
      FieldName = 'OZNAKA'
      Size = 5
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATUM'
    end
    object FloatField3: TFloatField
      FieldName = 'KOLIKO_S'
    end
    object FloatField4: TFloatField
      FieldName = 'KOLIKO_O'
    end
  end
  object dsPlanKred: TDataSource
    DataSet = sqlPlanKreditor
    Left = 562
    Top = 84
  end
  object sqlPK_HIT: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select A.OBRAT_ID, STR_MESTO.NAZIV as NazivObrat, A.PARTNER_ID, ' +
        'SUBSTR(NVL(PARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39'),1,40) as NazivPartner,'
      '       A.TIP_PROSTOR_ID, A.NAZIV,'
      '       A.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       OZNAKA, DATUM,'
      '       SUM(KOLIKO_S) as KOLIKO_S, SUM(KOLIKO_O) as KOLIKO_O'
      'from ('
      '  select DATUM.DATUM, ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '         ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, TIP_PR' +
        'OSTOR.KATEGORIJA_ID,'
      '         '#39' Z    '#39' as OZNAKA,'
      '         sum(ZAKUP.STEVILO) as KOLIKO_S,'
      '         sum(ZAKUP.STEVILO * TIP_PROSTOR.ST_LEZISC) as KOLIKO_O'
      '  from ZAKUP,DATUM,TIP_PROSTOR'
      '  where ZAKUP.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '        ZAKUP.PARTNER_ID >= :OdKred and'
      '        ZAKUP.PARTNER_ID <= :DoKred and'
      '        ZAKUP.OBRAT_ID between :OdObr AND :DoObr and'
      
        '        DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO-1 ' +
        'and'
      '        ZAKUP.DATUM_DO >= :DOd and'
      '        ZAKUP.DATUM_OD <= :DDo and'
      '        DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by ZAKUP.OBRAT_ID, ZAKUP.PARTNER_ID,'
      
        '           ZAKUP.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,TIP_PROSTOR.KA' +
        'TEGORIJA_ID,'
      '           DATUM.DATUM'
      'union all'
      '  select DATUM, OBRAT_ID, PARTNER_ID,'
      '         TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID,'
      '         OZNAKA,'
      '         sum(KOLIKO_S) as KOLIKO_S,'
      '         sum(KOLIKO_O) as KOLIKO_O'
      '  from ('
      
        '  select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.' +
        'PARTNER_ID,'
      
        '         REZERV_DOLOCILA.TIP_PROSTORA as TIP_PROSTOR_ID, TIP_PRO' +
        'STOR.NAZIV as NAZIV, TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39') as OZNAKA,'
      
        '         sum(REZERV_DOLOCILA.KOLIKO_SOB - round (decode(sign(REZ' +
        'ERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORISTI_OSEB ),'
      
        '                                                 -1, REZERV_DOLO' +
        'CILA.KOLIKO_OSEB, REZERV_DOLOCILA.KORISTI_OSEB )'
      
        '                                                 / (REZERV_DOLOC' +
        'ILA.KOLIKO_OSEB / REZERV_DOLOCILA.KOLIKO_SOB) ) ) KOLIKO_S,'
      
        '         sum(REZERV_DOLOCILA.KOLIKO_OSEB - REZERV_DOLOCILA.KORIS' +
        'TI_OSEB) as KOLIKO_O'
      '  from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR'
      
        '  where REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_I' +
        'D and'
      '        TIP_PROSTOR.VRSTA_PROSTORA = 0 and'
      '        ((0 = :OpId) OR'
      
        '         (REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.POGODB' +
        'A_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_ID AN' +
        'D DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO))'
      '         ) and'
      
        '        REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA' +
        '_ID and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred and'
      '        nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred and'
      '        REZERV_DOLOCILA.OBRAT_ID between :OdObr AND :DoObr and'
      '        nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      
        '        DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON-1 and'
      '        REZERV_DOLOCILA.DATUM_KON >= :DOd and'
      '        REZERV_DOLOCILA.DATUM_ZAC <= :DDo and'
      '        REZERV_DOLOCILA.DATUM_ZAC >= TRUNC(SYSDATE) and'
      '        DATUM.datum >= :DOd and'
      '        DATUM.datum <= :DDo'
      '  group by REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.PARTNER_ID,'
      
        '           Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39 +
        'n     '#39'),'
      
        '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV, TIP_P' +
        'ROSTOR.KATEGORIJA_ID,'
      '           DATUM.DATUM'
      '  union all'
      
        '  select DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPINA_ID a' +
        's PARTNER_ID,'
      
        '         PREMESTITEV.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, ' +
        'TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39') as OZNAKA,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PRIJAVA_ID )) as KOLIKO_O'
      '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR'
      
        '       where PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTO' +
        'R_ID and'
      
        '             PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROS' +
        'TORA and'
      '             ((0 = :OpId) OR'
      
        '              (REZERVACIJA.POGODBA_ID = (select distinct ZAKUP.P' +
        'OGODBA_ID from zakup where ZAKUP.POGODBA_ID=REZERVACIJA.POGODBA_' +
        'ID AND DATUM.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATUM_DO))'
      '              )'
      
        '         and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        '(+)'
      '         and PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      '         and (   (    PREMESTITEV.STATUS = '#39'N'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON - 1  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'B'#39
      
        '                  and (DATUM.DATUM between   TRUNC (PREMESTITEV.' +
        'DAT_ZAC) + 1'
      '                              and PREMESTITEV.DAT_KON  )  )'
      '              or (    PREMESTITEV.STATUS = '#39'A'#39
      
        '                  and (DATUM.DATUM between TRUNC (PREMESTITEV.DA' +
        'T_ZAC)'
      '                              and PREMESTITEV.DAT_KON  )  )  )'
      '         and PREMESTITEV.DAT_KON >= :DOd'
      '         and TRUNC(PREMESTITEV.DAT_ZAC) <= :DDo'
      '         and PREMESTITEV.PRIJAVLJEN IN ('#39'N'#39', '#39'D'#39')'
      '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      '         and PREMESTITEV.VRSTA_STORITVE = 3'
      '         and nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred'
      '         and nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred'
      '         and PREMESTITEV.OBRAT_ID between :OdObr AND :DoObr'
      '         and DATUM.DATUM >= :DOd'
      '         and DATUM.DATUM <= :DDo'
      
        '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID, PRIJAVA.SKUPIN' +
        'A_ID,'
      
        '         PREMESTITEV.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV, TIP_PROST' +
        'OR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39')'
      '      )'
      '      group by DATUM, OBRAT_ID, PARTNER_ID,'
      '         TIP_PROSTOR_ID, NAZIV, KATEGORIJA_ID,'
      '         OZNAKA'
      ') A, STR_MESTO, PARTNER, KATEGORIJA'
      'where'
      '  A.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '  A.PARTNER_ID = PARTNER.PARTNER_ID(+) and'
      '  A.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+)'
      
        'group by A.OBRAT_ID, STR_MESTO.NAZIV, A.PARTNER_ID, SUBSTR(NVL(P' +
        'ARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39'),1,40),'
      
        '         A.TIP_PROSTOR_ID, A.NAZIV, A.KATEGORIJA_ID, KATEGORIJA.' +
        'NAZIV,'
      '         OZNAKA, DATUM'
      'order by A.OBRAT_ID, STR_MESTO.NAZIV,'
      '         A.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      
        '         A.PARTNER_ID, SUBSTR(NVL(PARTNER.NAZIV,'#39#729'INDIVIDUALNI'#39')' +
        ',1,40),'
      '         A.TIP_PROSTOR_ID, A.NAZIV,'
      '         OZNAKA, DATUM'
      '')
    Left = 494
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
        Value = 999999
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
        Value = 1001011
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
        Value = 40590d
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
        Value = 40594d
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OpId'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OpId'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OdKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DoKred'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'OdObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'DoObr'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DDo'
        ParamType = ptUnknown
      end>
  end
end
