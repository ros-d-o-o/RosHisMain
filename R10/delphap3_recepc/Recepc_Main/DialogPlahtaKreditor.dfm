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
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1028
    Height = 163
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1024
    object Label1: TLabel
      Left = 510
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
      Visible = False
    end
    object Label3: TLabel
      Left = 660
      Top = 16
      Width = 37
      Height = 16
      Caption = 'Label3'
      Visible = False
    end
    object Label2: TLabel
      Left = 64
      Top = 14
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 33
      Top = 41
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 206
      Top = 41
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label6: TLabel
      Left = 21
      Top = 71
      Width = 80
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od kreditorja:'
    end
    object Label7: TLabel
      Left = 22
      Top = 100
      Width = 79
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do kreditorja:'
    end
    object Label8: TLabel
      Left = 374
      Top = 71
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 7
      Top = 134
      Width = 94
      Height = 16
      Alignment = taRightJustify
      Caption = 'Oblika pregleda:'
    end
    object rgOblika: TRadioGroup
      Left = 107
      Top = 128
      Width = 261
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vse rezervacije'
        'Samo alotmani')
      ParentFont = False
      TabOrder = 7
    end
    object cbObrat: TComboBox
      Left = 107
      Top = 8
      Width = 261
      Height = 24
      Style = csDropDownList
      TabOrder = 0
      OnChange = cbObratChange
      OnExit = cbObratExit
    end
    object edDatumOd: TwwDBDateTimePicker
      Left = 107
      Top = 38
      Width = 90
      Height = 24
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
      Left = 278
      Top = 38
      Width = 90
      Height = 24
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
      Left = 374
      Top = 129
      Width = 75
      Height = 25
      Caption = 'Prika'#382'i'
      ImageIndex = 22
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 8
      Visible = False
      OnClick = btnPrikazClick
    end
    object edOdKred: TEdit
      Left = 107
      Top = 68
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 158
      Top = 68
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 107
      Top = 98
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Text = 'edDoKred'
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 158
      Top = 98
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 6
      Text = 'NazivDoKred'
    end
    object cbVsiObrati: TCheckBox
      Left = 382
      Top = 12
      Width = 75
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 9
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 559
    Width = 1028
    Height = 19
    Panels = <>
    ExplicitTop = 558
    ExplicitWidth = 1024
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 523
    Width = 1028
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitTop = 525
    DesignSize = (
      1028
      36)
    object btnCancel: TBitBtn
      Left = 948
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkClose
      NumGlyphs = 2
      Spacing = 6
      TabOrder = 0
    end
    object btnGraf: TBitBtn
      Left = 107
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Obrat'
      ImageIndex = 115
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      Visible = False
      OnClick = btnGrafClick
    end
    object BitBtn1: TBitBtn
      Left = 188
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Partner'
      ImageIndex = 115
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      Visible = False
      OnClick = BitBtn1Click
    end
    object cbBarvaj: TCheckBox
      Left = 7
      Top = 6
      Width = 57
      Height = 17
      Caption = 'Barvaj'
      Color = 12910591
      ParentColor = False
      TabOrder = 3
      Visible = False
    end
    object btnTiskaj: TBitBtn
      Left = 278
      Top = 6
      Width = 90
      Height = 25
      Caption = 'Po kreditorjih'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 4
      Visible = False
      OnClick = btnTiskajClick
    end
    object BitBtn2: TBitBtn
      Left = 374
      Top = 6
      Width = 90
      Height = 25
      Caption = 'Po oznaki'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = BitBtn2Click
    end
  end
  object cxDBPivotGrid1: TcxDBPivotGrid
    Left = 0
    Top = 163
    Width = 1028
    Height = 360
    Align = alClient
    DataSource = dsPlanKred
    Groups = <
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 1'
        UniqueName = ''
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 2'
        UniqueName = ''
      end
      item
        IsCaptionAssigned = True
        Caption = 'FieldGroup 3'
        UniqueName = ''
      end>
    LookAndFeel.NativeStyle = False
    OptionsDataField.Width = 50
    OptionsView.ColumnFields = False
    OptionsView.ColumnGrandTotals = False
    OptionsView.ColumnTotals = False
    OptionsView.DataFields = False
    OptionsView.RowGrandTotals = False
    TabOrder = 2
    OnCustomDrawColumnHeader = cxDBPivotGrid1CustomDrawColumnHeader
    OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
    OnDblClick = cxDBPivotGrid1DblClick
    OnEnter = cxDBPivotGrid1Enter
    OnMouseDown = cxDBPivotGrid1MouseDown
    ExplicitWidth = 1024
    ExplicitHeight = 361
    object cxDBPivotGrid1KATEGORIJA: TcxDBPivotGridField
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Kategorija'
      DataBinding.FieldName = 'KATEGORIJA'
      GroupIndex = 0
      GroupExpanded = False
      Visible = True
      Width = 120
      UniqueName = 'Kategorija'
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
      UniqueName = 'Partner'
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
      UniqueName = 'Oznaka'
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
      UniqueName = 'Datum'
    end
    object cxDBPivotGrid1KOLIKO_S: TcxDBPivotGridField
      Area = faData
      AreaIndex = 0
      IsCaptionAssigned = True
      Caption = 'Sob'
      DataBinding.FieldName = 'KOLIKO_S'
      DisplayFormat = '###'
      Visible = True
      UniqueName = 'Sob'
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
      '  select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        '         case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 els' +
        'e coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end PARTNER_ID,'
      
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
      '  from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR,TIP_GOST'
      '  where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      
        '        REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_I' +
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
      '  group by REZERV_DOLOCILA.OBRAT_ID,'
      
        '           case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 e' +
        'lse coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end,'
      
        '           Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39 +
        'n     '#39'),'
      
        '           REZERV_DOLOCILA.TIP_PROSTORA,TIP_PROSTOR.NAZIV, TIP_P' +
        'ROSTOR.KATEGORIJA_ID,'
      '           DATUM.DATUM'
      '  union all'
      '  select DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '         case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then 0 els' +
        'e coalesce(PRIJAVA.SKUPINA_ID,0) end as PARTNER_ID,'
      
        '         PREMESTITEV.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NAZIV, ' +
        'TIP_PROSTOR.KATEGORIJA_ID,'
      
        '         Decode(REZERVACIJA.STATUS,'#39'A'#39','#39'A     '#39','#39'P'#39','#39'P     '#39','#39'n ' +
        '    '#39') as OZNAKA,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PROSTOR_ID )) as KOLIKO_S,'
      
        '         count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0,' +
        ' NULL, PREMESTITEV.PRIJAVA_ID )) as KOLIKO_O'
      
        '        from DATUM,PREMESTITEV,PRIJAVA,REZERVACIJA,TIP_PROSTOR, ' +
        'TIP_GOST'
      '       where PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      
        '             PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTO' +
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
      '      group by DATUM.DATUM, PREMESTITEV.OBRAT_ID,'
      
        '               case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 then' +
        ' 0 else coalesce(PRIJAVA.SKUPINA_ID,0) end,'
      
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
      
        '           Sum(Decode(ZAK_S,0,0,-1,-REZ_S,ZAK_S-REZ_S)) as KOLIK' +
        'O_S,'
      
        '           Sum(Decode(ZAK_O,0,0,-1,-REZ_O,ZAK_O-REZ_O)) as KOLIK' +
        'O_O'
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
      #9#9'    select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        #9#9'           coalesce(TIP_GOST.POGODBA_ID,REZERVACIJA.POGODBA_ID' +
        ') POGODBA_ID,'
      
        '                   case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 ' +
        'then 0 else coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end PARTNER_I' +
        'D,'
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
      '            from REZERV_DOLOCILA,REZERVACIJA,DATUM, TIP_GOST'
      
        'where            REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST' +
        '_ID and'
      
        '                  REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.R' +
        'EZERVACIJA_ID and'
      
        '                  nvl(REZERV_DOLOCILA.PARTNER_ID,0) >= :OdKred a' +
        'nd'
      
        '                  nvl(REZERV_DOLOCILA.PARTNER_ID,0) <= :DoKred a' +
        'nd'
      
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
      '            group by REZERV_DOLOCILA.OBRAT_ID,'
      
        '                     coalesce(TIP_GOST.POGODBA_ID,REZERVACIJA.PO' +
        'GODBA_ID),'
      
        '                     case when coalesce(TIP_GOST.POGODBA_ID,0)<>' +
        '0 then 0 else coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end,'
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
      #9'        select DATUM.DATUM, REZERV_DOLOCILA.OBRAT_ID,'
      
        #9'               coalesce(TIP_GOST.POGODBA_ID,REZERVACIJA.POGODBA' +
        '_ID) POGODBA_ID,'
      
        '                   case when coalesce(TIP_GOST.POGODBA_ID,0)<>0 ' +
        'then 0 else coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end PARTNER_I' +
        'D,'
      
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
      
        '            from REZERV_DOLOCILA,REZERVACIJA,DATUM,TIP_PROSTOR, ' +
        'TIP_GOST'
      
        '            where REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOS' +
        'T_ID and'
      
        '                  REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP' +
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
      '            group by REZERV_DOLOCILA.OBRAT_ID,'
      
        '                     coalesce(TIP_GOST.POGODBA_ID,REZERVACIJA.PO' +
        'GODBA_ID),'
      
        '                     case when coalesce(TIP_GOST.POGODBA_ID,0)<>' +
        '0 then 0 else coalesce(REZERV_DOLOCILA.PARTNER_ID,0) end,'
      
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
      '         OZNAKA, DATUM')
    Left = 476
    Top = 28
    ParamData = <
      item
        Name = 'OdKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        ParamType = ptInput
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 40594d
      end
      item
        Name = 'OpId'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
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
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'OpId'
      end
      item
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'OdKred'
      end
      item
        Name = 'DoKred'
      end
      item
        Name = 'OdObr'
      end
      item
        Name = 'DoObr'
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 37257d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 37288d
      end>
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
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
      end
      item
        Name = 'OpId'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
      end
      item
        Name = 'OpId'
        DataType = ftInteger
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
      end>
  end
  object sqlPlan_save: TFDQuery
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
    Left = 580
    Top = 28
    ParamData = <
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OpId'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OpId'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'OdKred'
        DataType = ftInteger
        Value = 0
      end
      item
        Name = 'DoKred'
        DataType = ftInteger
        Value = 999999
      end
      item
        Name = 'OdObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DoObr'
        DataType = ftInteger
        Value = 1001011
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end
      item
        Name = 'DOd'
        DataType = ftDateTime
        Value = 40590d
      end
      item
        Name = 'DDo'
        DataType = ftDateTime
        Value = 40594d
      end>
  end
end
