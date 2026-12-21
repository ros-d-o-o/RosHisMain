object frmFlash: TfrmFlash
  Left = 187
  Top = 119
  Caption = 'Manager Flash'
  ClientHeight = 606
  ClientWidth = 1005
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1005
    Height = 101
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1001
    object Label2: TLabel
      Left = 45
      Top = 42
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 40
      Top = 72
      Width = 42
      Height = 16
      Caption = 'Datum:'
    end
    object cbObrat: TComboBox
      Left = 88
      Top = 39
      Width = 258
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratChange
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 69
      Width = 121
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object cbVsiObrati: TCheckBox
      Left = 352
      Top = 43
      Width = 73
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 2
    end
    object cbIzlociHotele: TCheckBox
      Left = 456
      Top = 43
      Width = 129
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Izlo'#269'i zaprte obrate'
      TabOrder = 3
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1003
      Height = 32
      Align = alTop
      Caption = 'Manager - Flash'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 999
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 587
    Width = 1005
    Height = 19
    Panels = <>
    ExplicitTop = 586
    ExplicitWidth = 1001
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 550
    Width = 1005
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 549
    ExplicitWidth = 1001
    DesignSize = (
      1005
      37)
    object btnCancel: TBitBtn
      Left = 924
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 920
    end
    object btnTiskaj: TBitBtn
      Left = 88
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TBitBtn
      Left = 7
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 101
    Width = 1005
    Height = 449
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsFlash
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = PostaviPregled
    Columns = <
      item
        Expanded = False
        FieldName = 'OPIS'
        Width = 400
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAN'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MESEC'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LETO'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAN_LANI'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MESEC_LANI'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LETO_LANI'
        Title.Alignment = taCenter
        Width = 90
        Visible = True
      end>
  end
  object sqlFlash: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'with'
      'KAP as'
      '('
      'select P.OBRAT_ID, I.DATUM,'
      '       P.KAPACITETA as KAPACITETA,'
      '       I.KAPACITETA_DAN,'
      '       P.KAPACITETA -I.KAPACITETA_DAN as NEUPORABNE'
      'from'
      '(select OBRAT_ID, count(PROSTOR_ID) KAPACITETA'
      '   from PROSTOR'
      '  where VRSTA_PROSTORA=0'
      ' group by OBRAT_ID) P,'
      '(select OBRAT_ID, DATUM, sum(KAPACITETA) KAPACITETA_DAN'
      '   from INVERTI'
      '  where INVERTI.PROSTOR_ID = 0'
      ' group by OBRAT_ID, DATUM) I'
      'where P.OBRAT_ID = I.OBRAT_ID'
      '  and (I.OBRAT_ID = :Obrat OR :Obrat = 0)'
      '--  and P.OBRAT_ID not in (IzlociHotele)'
      
        '  and I.DATUM between add_months(trunc(:Dan,'#39'year'#39'),-12) and :Da' +
        'n'
      '),'
      'NAP as'
      '('
      'select OBRAT_ID,'
      '       DATUM,'
      '       TIP_GOST_ID, TIP_GOST_NAZIV,'
      '       sum(ST_SOB) as ST_SOB,'
      '       sum(PRIH_SOB) as PRIH_SOB,'
      '       sum(ODH_SOB) as ODH_SOB,'
      '       sum(decode(TIP_PK_ID,22,ST_SOB,0)) as COMP,'
      '       sum(decode(TIP_GOST_ID,215,ST_SOB,0)) as HOUSE_USE,'
      '       sum(decode(TIP_GOST_ID,100,ST_SOB,0)) as ST_SOB_IND,'
      
        '       sum(case when TIP_PROGRAM_ID=104 OR TIP_PK_ID=14 then PRI' +
        'H_SOB else 0 end) as PRIH_SOB_WALK_IN,'
      
        '       sum(case when TIP_PROGRAM_ID=104 OR TIP_PK_ID=14 then PRI' +
        'H_OSEB else 0 end) as PRIH_OSEB_WALK_IN,'
      '       sum(ST_NOCITEV) as ST_NOCITEV,'
      '       sum(OTROK_NOCITEV) as OTROK_NOCITEV,'
      '       sum(ROJSTNI_DAN) as ROJSTNI_DAN,'
      '       sum(PRIH_OSEB) as PRIH_OSEB,'
      '       sum(ODH_OSEB) as ODH_OSEB,'
      '       sum(OSNOVA) as NETO_PROMET'
      'from HIS_REALIZACIJA'
      'where (OBRAT_ID = :Obrat OR :Obrat = 0)'
      '--  and OBRAT_ID not in (IzlociHotele)'
      '  and DATUM between add_months(trunc(:Dan,'#39'year'#39'),-12) and :Dan'
      'group by OBRAT_ID,'
      '         DATUM, TIP_GOST_ID, TIP_GOST_NAZIV'
      ')'
      'select 1 as ID,'
      '       '#39'Total Rooms in Hotel'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then KAPACITETA else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen KAPACITETA else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then KAPACITE' +
        'TA else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA else 0 end) as L' +
        'ETO_LANI'
      'from KAP'
      'union all'
      'select 2 as ID,'
      '       '#39'Rooms Occupied'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB e' +
        'lse 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as MESE' +
        'C_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as LETO_' +
        'LANI'
      'from NAP'
      'union all'
      'select 3 as ID, '
      '       '#39'Total Rooms in Hotel minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA_DAN else 0 end' +
        ') as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then KAPACITETA_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen KAPACITETA_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then KAPACITE' +
        'TA_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA_DAN else 0 end)' +
        ' as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA_DAN else 0 end) ' +
        'as LETO_LANI'
      'from KAP '
      'union all'
      'select 4 as ID, '
      '       '#39'Available Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA - nvl(' +
        'NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39') and :' +
        'Dan then KAP.KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as MESEC' +
        ','
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') and :D' +
        'an then KAP.KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) then KAP.' +
        'KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'mo' +
        'nth'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA - nvl(N' +
        'AP.ST_SOB,0) else 0 end) as MESEC_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'ye' +
        'ar'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA - nvl(NA' +
        'P.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 5 as ID, '
      '       '#39'Available Rooms minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_DAN - ' +
        'nvl(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39') and :' +
        'Dan then KAP.KAPACITETA_DAN - nvl(NAP.ST_SOB,0) else 0 end) as M' +
        'ESEC,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') and :D' +
        'an then KAP.KAPACITETA_DAN - nvl(NAP.ST_SOB,0) else 0 end) as LE' +
        'TO,'
      
        '       sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) then KAP.' +
        'KAPACITETA_DAN - NAP.ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'mo' +
        'nth'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DAN - n' +
        'vl(NAP.ST_SOB,0) else 0 end) as MESEC_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'ye' +
        'ar'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DAN - nv' +
        'l(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 6 as ID, '
      '       '#39'Complimentary Rooms'#39' as OPIS,'
      '       sum(case when DATUM = :Dan then COMP else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then COMP els' +
        'e 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then COMP else 0 end) as MESEC_' +
        'LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then COMP else 0 end) as LETO_LA' +
        'NI'
      'from NAP'
      'union all'
      'select 7 as ID, '
      '       '#39'House Use Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then HOUSE_USE else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then HOUSE_US' +
        'E else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then HOUSE_USE else 0 end) as M' +
        'ESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then HOUSE_USE else 0 end) as LE' +
        'TO_LANI'
      'from NAP '
      'union all'
      'select 8 as ID, '
      '       '#39'Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP - HOUSE_USE' +
        ' else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - COMP - HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - COMP - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' COMP - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE_USE ' +
        'else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE_USE e' +
        'lse 0 end) as LETO_LANI'
      'from NAP '
      'union all'
      'select 9 as ID, '
      '       '#39'Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE else 0' +
        ' end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE else 0 ' +
        'end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE else 0 e' +
        'nd) as LETO_LANI'
      'from NAP '
      'union all'
      'select 10 as ID, '
      '       '#39'Rooms Occupied minus Comp'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 end) ' +
        'as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 end) a' +
        's LETO_LANI'
      'from NAP '
      'union all'
      'select 12 as ID, '
      '       '#39'OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NEUPORABNE else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NEUPORABNE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NEUPORABNE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NEUPORAB' +
        'NE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NEUPORABNE else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NEUPORABNE else 0 end) as L' +
        'ETO_LANI'
      'from KAP '
      'union all'
      'select 14 as ID, '
      '       '#39'In-Hous FDults'#39' as OPIS,  --  - otroci'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV-OTROK_NOCITEV ' +
        'else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV-OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV-OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV-OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV-OTROK_NOCITEV e' +
        'lse 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV-OTROK_NOCITEV el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 15 as ID, '
      '       '#39'In-Hous Children'#39' as OPIS, '
      
        '       sum(case when DATUM = :Dan then OTROK_NOCITEV else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then OTROK_NO' +
        'CITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then OTROK_NOCITEV else 0 end) ' +
        'as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then OTROK_NOCITEV else 0 end) a' +
        's LETO_LANI'
      'from NAP'
      'union all'
      'select 16 as ID,'
      '       '#39'Total In-Hous Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as L' +
        'ETO_LANI'
      'from NAP'
      'union all'
      'select 17 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Persons In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as L' +
        'ETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 18 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Rooms In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB e' +
        'lse 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as MESE' +
        'C_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as LETO_' +
        'LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 19 as ID,'
      '       '#39'Birthdays In-Hous'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ROJSTNI_DAN else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ROJSTNI_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ROJSTNI_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ROJSTNI_' +
        'DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ROJSTNI_DAN else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ROJSTNI_DAN else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'union all'
      'select 20 as ID,'
      '       '#39'% Rooms Occupied'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else' +
        ' 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else ' +
        '0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else 0' +
        ' end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 21 as ID,'
      '       '#39'% Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) ' +
        '* 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 22 as ID,'
      '       '#39'% Rooms Occupied minus Comp, House Use and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) ' +
        '* 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 23 as ID, '
      '       '#39'% Rooms Occupied minus Comp'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 24 as ID, '
      '       '#39'% Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.HOUSE_USE else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 25 as ID, '
      '       '#39'% Rooms Occupied minus Comp and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 26 as ID, '
      '       '#39'% Rooms Occupied minus House Use and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.HOUSE_USE else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 27 as ID, '
      '       '#39'% Rooms Occupied minus OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else' +
        ' 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else ' +
        '0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else 0' +
        ' end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 28 as ID, '
      '       '#39'Arrival Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_SOB' +
        ' else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB else 0 end) as ME' +
        'SEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB else 0 end) as LET' +
        'O_LANI'
      'from NAP'
      'union all'
      'select 29 as ID, '
      '       '#39'Arrival Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_OSE' +
        'B else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB else 0 end) as M' +
        'ESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB else 0 end) as LE' +
        'TO_LANI'
      'from NAP'
      'union all'
      'select 32 as ID, '
      '       '#39'Walk-in Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB_WALK_IN else 0 e' +
        'nd) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_SOB_WALK_IN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_SOB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_SOB' +
        '_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB_WALK_IN else 0 en' +
        'd) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB_WALK_IN else 0 end' +
        ') as LETO_LANI'
      'from NAP'
      'union all'
      'select 33 as ID, '
      '       '#39'Walk-in Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB_WALK_IN else 0 ' +
        'end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_OSEB_WALK_IN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_OSEB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_OSE' +
        'B_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB_WALK_IN else 0 e' +
        'nd) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB_WALK_IN else 0 en' +
        'd) as LETO_LANI'
      'from NAP'
      'union all'
      'select 36 as ID,'
      '       '#39'Departure Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_SOB else 0 end) as DA' +
        'N,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ODH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ODH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ODH_SOB ' +
        'else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ODH_SOB else 0 end) as MES' +
        'EC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ODH_SOB else 0 end) as LETO' +
        '_LANI'
      'from NAP'
      'union all'
      'select 37 as ID, '
      '       '#39'Departure Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_OSEB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ODH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ODH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ODH_OSEB' +
        ' else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ODH_OSEB else 0 end) as ME' +
        'SEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ODH_OSEB else 0 end) as LET' +
        'O_LANI'
      'from NAP'
      'union all'
      'select 101 as ID,'
      '       '#39'FDR'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB else ' +
        '0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end)  /'
      
        '             sum(case when DATUM = :Dan then ST_SOB else 0 end))' +
        ',2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB else 0 end),0,0,'
      
        '         sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Da' +
        'n then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB else 0 end),0,0,'
      
        '         sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan' +
        ' then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0' +
        ' end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end)),' +
        '2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 ' +
        'end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end)),2' +
        ') as LETO_LANI'
      'from NAP'
      'union all'
      'select 102 as ID,'
      '       '#39'FDR minus Comp'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - COM' +
        'P else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP else ' +
        '0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - COMP else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - COMP else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - COMP else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP' +
        ' else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0' +
        ' end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP ' +
        'else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 ' +
        'end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 103 as ID,'
      '       '#39'FDR minus House'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - HOU' +
        'SE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE ' +
        'else 0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - HOUSE_USE else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - HOUSE_USE else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - HOUSE_USE else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUS' +
        'E_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE e' +
        'lse 0 end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE' +
        '_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE el' +
        'se 0 end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 104 as ID,'
      '       '#39'FDR minus Comp and House'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - COM' +
        'P - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP - HOU' +
        'SE_USE else 0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - COMP - HOUSE_USE else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - COMP - HOUSE_USE else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - COMP - HOUSE_USE else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP' +
        ' - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUS' +
        'E_USE else 0 end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP ' +
        '- HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE' +
        '_USE else 0 end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 105 as ID,'
      '       '#39'Average Person Rate'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_NOCITEV e' +
        'lse 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_NOCITEV else 0 e' +
        'nd)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_NOCITEV else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_NOCITEV else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_NOCITEV else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV el' +
        'se 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 en' +
        'd)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV els' +
        'e 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end' +
        ')),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 110 as ID, '
      '       '#39'Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NETO_PRO' +
        'MET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'union all'
      'select 115 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NETO_PRO' +
        'MET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV')
    Left = 654
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dan'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlFlashID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object sqlFlashOPIS: TStringField
      FieldName = 'OPIS'
      Origin = 'OPIS'
      Size = 49
    end
    object sqlFlashDAN: TFloatField
      FieldName = 'DAN'
      Origin = 'DAN'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlFlashMESEC: TFloatField
      FieldName = 'MESEC'
      Origin = 'MESEC'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlFlashLETO: TFloatField
      FieldName = 'LETO'
      Origin = 'LETO'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlFlashDAN_LANI: TFloatField
      FieldName = 'DAN_LANI'
      Origin = 'DAN_LANI'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlFlashMESEC_LANI: TFloatField
      FieldName = 'MESEC_LANI'
      Origin = 'MESEC_LANI'
      DisplayFormat = '##,###,##0.##'
    end
    object sqlFlashLETO_LANI: TFloatField
      FieldName = 'LETO_LANI'
      Origin = 'LETO_LANI'
      DisplayFormat = '##,###,##0.##'
    end
  end
  object dsFlash: TDataSource
    DataSet = cdsFlash
    Left = 602
    Top = 28
  end
  object cdsFlash: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'Provider1'
    Left = 838
    Top = 34
    object cdsFlashID: TFloatField
      FieldName = 'ID'
      Visible = False
    end
    object cdsFlashOPIS: TStringField
      DisplayLabel = ' '
      FieldName = 'OPIS'
      Size = 60
    end
    object cdsFlashDAN: TFloatField
      FieldName = 'DAN'
      DisplayFormat = '##,###,##0.##'
    end
    object cdsFlashMESEC: TFloatField
      FieldName = 'MESEC'
      DisplayFormat = '##,###,##0.##'
    end
    object cdsFlashLETO: TFloatField
      FieldName = 'LETO'
      DisplayFormat = '##,###,##0.##'
    end
    object cdsFlashDAN_LANI: TFloatField
      DisplayLabel = 'DAN - lani'
      FieldName = 'DAN_LANI'
      DisplayFormat = '##,###,##0.##'
    end
    object cdsFlashMESEC_LANI: TFloatField
      DisplayLabel = 'MESEC - lani'
      FieldName = 'MESEC_LANI'
      DisplayFormat = '##,###,##0.##'
    end
    object cdsFlashLETO_LANI: TFloatField
      DisplayLabel = 'LETO - lani'
      FieldName = 'LETO_LANI'
      DisplayFormat = '##,###,##0.##'
    end
  end
  object sql_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      'KAP as'
      '('
      'select P.OBRAT_ID, I.DATUM, '
      '       P.KAPACITETA as KAPACITETA, '
      '       I.KAPACITETA_DAN,'
      '       P.KAPACITETA -I.KAPACITETA_DAN as NEUPORABNE '
      'from '
      '(select OBRAT_ID, count(PROSTOR_ID) KAPACITETA '
      '   from PROSTOR'
      '  where VRSTA_PROSTORA=0'
      ' group by OBRAT_ID) P, '
      '(select OBRAT_ID, DATUM, sum(KAPACITETA) KAPACITETA_DAN'
      '   from INVERTI'
      '  where INVERTI.PROSTOR_ID = 0'
      ' group by OBRAT_ID, DATUM) I'
      'where P.OBRAT_ID = I.OBRAT_ID'
      '  and (I.OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and P.OBRAT_ID not in (IzlociHotele)'
      
        '  and I.DATUM between add_months(trunc(:Dan,'#39'year'#39'),-12) and :Da' +
        'n'
      '),'
      'NAP as'
      '('
      'select OBRAT_ID,'
      '       DATUM,'
      '       TIP_GOST_ID, TIP_GOST_NAZIV,'
      '       sum(ST_SOB) as ST_SOB,'
      '       sum(PRIH_SOB) as PRIH_SOB,'
      '       sum(ODH_SOB) as ODH_SOB,'
      '       sum(decode(TIP_PK_ID,22,ST_SOB,0)) as COMP,'
      '       sum(decode(TIP_GOST_ID,215,ST_SOB,0)) as HOUSE_USE,'
      '       sum(decode(TIP_GOST_ID,100,ST_SOB,0)) as ST_SOB_IND,'
      
        '       sum(case when TIP_PROGRAM_ID=104 OR TIP_PK_ID=14 then PRI' +
        'H_SOB else 0 end) as PRIH_SOB_WALK_IN,'
      
        '       sum(case when TIP_PROGRAM_ID=104 OR TIP_PK_ID=14 then PRI' +
        'H_OSEB else 0 end) as PRIH_OSEB_WALK_IN,'
      '       sum(ST_NOCITEV) as ST_NOCITEV,'
      '       sum(OTROK_NOCITEV) as OTROK_NOCITEV,'
      '       sum(ROJSTNI_DAN) as ROJSTNI_DAN,'
      '       sum(PRIH_OSEB) as PRIH_OSEB,'
      '       sum(ODH_OSEB) as ODH_OSEB,'
      '       sum(OSNOVA) as NETO_PROMET'
      'from HIS_REALIZACIJA'
      'where (OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and OBRAT_ID not in (IzlociHotele)'
      '  and DATUM between add_months(trunc(:Dan,'#39'year'#39'),-12) and :Dan'
      'group by OBRAT_ID,'
      '         DATUM, TIP_GOST_ID, TIP_GOST_NAZIV'
      ')'
      'select 1 as ID,'
      '       '#39'Total Rooms in Hotel'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then KAPACITETA else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen KAPACITETA else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then KAPACITE' +
        'TA else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA else 0 end) as L' +
        'ETO_LANI'
      'from KAP'
      'union all'
      'select 2 as ID, '
      '       '#39'Rooms Occupied'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB e' +
        'lse 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as MESE' +
        'C_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as LETO_' +
        'LANI'
      'from NAP '
      'union all'
      'select 3 as ID, '
      '       '#39'Total Rooms in Hotel minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA_DAN else 0 end' +
        ') as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then KAPACITETA_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen KAPACITETA_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then KAPACITE' +
        'TA_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA_DAN else 0 end)' +
        ' as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then KAPACITETA_DAN else 0 end) ' +
        'as LETO_LANI'
      'from KAP '
      'union all'
      'select 4 as ID, '
      '       '#39'Available Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA - nvl(' +
        'NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39') and :' +
        'Dan then KAP.KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as MESEC' +
        ','
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') and :D' +
        'an then KAP.KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) then KAP.' +
        'KAPACITETA - nvl(NAP.ST_SOB,0) else 0 end) as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'mo' +
        'nth'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA - nvl(N' +
        'AP.ST_SOB,0) else 0 end) as MESEC_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'ye' +
        'ar'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA - nvl(NA' +
        'P.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 5 as ID, '
      '       '#39'Available Rooms minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_DAN - ' +
        'nvl(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39') and :' +
        'Dan then KAP.KAPACITETA_DAN - nvl(NAP.ST_SOB,0) else 0 end) as M' +
        'ESEC,'
      
        '       sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') and :D' +
        'an then KAP.KAPACITETA_DAN - nvl(NAP.ST_SOB,0) else 0 end) as LE' +
        'TO,'
      
        '       sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) then KAP.' +
        'KAPACITETA_DAN - NAP.ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'mo' +
        'nth'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DAN - n' +
        'vl(NAP.ST_SOB,0) else 0 end) as MESEC_LANI,'
      
        '       sum(case when KAP.DATUM between add_months(trunc(:Dan,'#39'ye' +
        'ar'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DAN - nv' +
        'l(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 6 as ID, '
      '       '#39'Complimentary Rooms'#39' as OPIS,'
      '       sum(case when DATUM = :Dan then COMP else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then COMP els' +
        'e 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then COMP else 0 end) as MESEC_' +
        'LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then COMP else 0 end) as LETO_LA' +
        'NI'
      'from NAP'
      'union all'
      'select 7 as ID, '
      '       '#39'House Use Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then HOUSE_USE else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then HOUSE_US' +
        'E else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then HOUSE_USE else 0 end) as M' +
        'ESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then HOUSE_USE else 0 end) as LE' +
        'TO_LANI'
      'from NAP '
      'union all'
      'select 8 as ID, '
      '       '#39'Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP - HOUSE_USE' +
        ' else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - COMP - HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - COMP - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' COMP - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE_USE ' +
        'else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE_USE e' +
        'lse 0 end) as LETO_LANI'
      'from NAP '
      'union all'
      'select 9 as ID, '
      '       '#39'Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE else 0' +
        ' end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE else 0 ' +
        'end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE else 0 e' +
        'nd) as LETO_LANI'
      'from NAP '
      'union all'
      'select 10 as ID, '
      '       '#39'Rooms Occupied minus Comp'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB - COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB - COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB -' +
        ' COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 end) ' +
        'as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 end) a' +
        's LETO_LANI'
      'from NAP '
      'union all'
      'select 12 as ID, '
      '       '#39'OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NEUPORABNE else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NEUPORABNE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NEUPORABNE else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NEUPORAB' +
        'NE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NEUPORABNE else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NEUPORABNE else 0 end) as L' +
        'ETO_LANI'
      'from KAP '
      'union all'
      'select 14 as ID, '
      '       '#39'In-Hous FDults'#39' as OPIS,  --  - otroci'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV-OTROK_NOCITEV ' +
        'else 0 end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV-OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV-OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV-OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV-OTROK_NOCITEV e' +
        'lse 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV-OTROK_NOCITEV el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 15 as ID, '
      '       '#39'In-Hous Children'#39' as OPIS, '
      
        '       sum(case when DATUM = :Dan then OTROK_NOCITEV else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then OTROK_NO' +
        'CITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then OTROK_NOCITEV else 0 end) ' +
        'as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then OTROK_NOCITEV else 0 end) a' +
        's LETO_LANI'
      'from NAP'
      'union all'
      'select 16 as ID,'
      '       '#39'Total In-Hous Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as L' +
        'ETO_LANI'
      'from NAP'
      'union all'
      'select 17 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Persons In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_NOCIT' +
        'EV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as ' +
        'MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end) as L' +
        'ETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 18 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Rooms In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST_SOB e' +
        'lse 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as MESE' +
        'C_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end) as LETO_' +
        'LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 19 as ID,'
      '       '#39'Birthdays In-Hous'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ROJSTNI_DAN else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ROJSTNI_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ROJSTNI_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ROJSTNI_' +
        'DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ROJSTNI_DAN else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ROJSTNI_DAN else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'union all'
      'select 20 as ID,'
      '       '#39'% Rooms Occupied'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else' +
        ' 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else ' +
        '0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else 0' +
        ' end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 21 as ID,'
      '       '#39'% Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) ' +
        '* 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 22 as ID,'
      '       '#39'% Rooms Occupied minus Comp, House Use and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) ' +
        '* 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 23 as ID, '
      '       '#39'% Rooms Occupied minus Comp'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 24 as ID, '
      '       '#39'% Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.HOUSE_USE else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA e' +
        'lse 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA el' +
        'se 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 25 as ID, '
      '       '#39'% Rooms Occupied minus Comp and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.COMP else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 26 as ID, '
      '       '#39'% Rooms Occupied minus House Use and OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NA' +
        'P.HOUSE_USE else 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP' +
        '.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB - NAP.' +
        'HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+) '
      'union all'
      'select 27 as ID, '
      '       '#39'% Rooms Occupied minus OOO'#39' as OPIS,'
      
        '       Round(sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else' +
        ' 0 end)  * 100 / '
      
        '               sum(case when KAP.DATUM = :Dan then KAP.KAPACITET' +
        'A_DAN else 0 end),2) as DAN,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then NAP.ST_SOB else 0 end) * 100 / '
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'month'#39')' +
        ' and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as MESEC,'
      
        '       Round(sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between trunc(:Dan,'#39'year'#39') ' +
        'and :Dan then KAP.KAPACITETA_DAN else 0 end),2) as LETO,'
      
        '       Round(sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = ADD_MONTHS(:Dan, -12) the' +
        'n KAP.KAPACITETA_DAN else 0 end),2) as DAN_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else ' +
        '0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_D' +
        'AN else 0 end),2) as MESEC_LANI,'
      
        '       Round(sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NAP.ST_SOB else 0' +
        ' end) * 100 /'
      
        '             sum(case when KAP.DATUM between add_months(trunc(:D' +
        'an,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then KAP.KAPACITETA_DA' +
        'N else 0 end),2) as LETO_LANI'
      'from KAP,'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP '
      '      group by OBRAT_ID,DATUM) NAP'
      'where KAP.DATUM = NAP.DATUM(+) '
      '  and KAP.OBRAT_ID = NAP.OBRAT_ID(+)'
      'union all'
      'select 28 as ID, '
      '       '#39'Arrival Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_SOB' +
        ' else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB else 0 end) as ME' +
        'SEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB else 0 end) as LET' +
        'O_LANI'
      'from NAP'
      'union all'
      'select 29 as ID, '
      '       '#39'Arrival Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_OSE' +
        'B else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB else 0 end) as M' +
        'ESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB else 0 end) as LE' +
        'TO_LANI'
      'from NAP'
      'union all'
      'select 32 as ID, '
      '       '#39'Walk-in Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB_WALK_IN else 0 e' +
        'nd) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_SOB_WALK_IN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_SOB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_SOB' +
        '_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB_WALK_IN else 0 en' +
        'd) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_SOB_WALK_IN else 0 end' +
        ') as LETO_LANI'
      'from NAP'
      'union all'
      'select 33 as ID, '
      '       '#39'Walk-in Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB_WALK_IN else 0 ' +
        'end) as DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then PRIH_OSEB_WALK_IN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen PRIH_OSEB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then PRIH_OSE' +
        'B_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB_WALK_IN else 0 e' +
        'nd) as MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then PRIH_OSEB_WALK_IN else 0 en' +
        'd) as LETO_LANI'
      'from NAP'
      'union all'
      'select 36 as ID,'
      '       '#39'Departure Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_SOB else 0 end) as DA' +
        'N,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ODH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ODH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ODH_SOB ' +
        'else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ODH_SOB else 0 end) as MES' +
        'EC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ODH_SOB else 0 end) as LETO' +
        '_LANI'
      'from NAP'
      'union all'
      'select 37 as ID, '
      '       '#39'Departure Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_OSEB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then ODH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen ODH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ODH_OSEB' +
        ' else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then ODH_OSEB else 0 end) as ME' +
        'SEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then ODH_OSEB else 0 end) as LET' +
        'O_LANI'
      'from NAP'
      'union all'
      'select 101 as ID,'
      '       '#39'FDR'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB else ' +
        '0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end)  /'
      
        '             sum(case when DATUM = :Dan then ST_SOB else 0 end))' +
        ',2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB else 0 end),0,0,'
      
        '         sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Da' +
        'n then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB else 0 end),0,0,'
      
        '         sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan' +
        ' then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0' +
        ' end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end)),' +
        '2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 ' +
        'end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB else 0 end)),2' +
        ') as LETO_LANI'
      'from NAP'
      'union all'
      'select 102 as ID,'
      '       '#39'FDR minus Comp'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - COM' +
        'P else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP else ' +
        '0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - COMP else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - COMP else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - COMP else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - COMP else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP' +
        ' else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0' +
        ' end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP ' +
        'else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP else 0 ' +
        'end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 103 as ID,'
      '       '#39'FDR minus House'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - HOU' +
        'SE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE ' +
        'else 0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - HOUSE_USE else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - HOUSE_USE else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - HOUSE_USE else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUS' +
        'E_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE e' +
        'lse 0 end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE' +
        '_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - HOUSE_USE el' +
        'se 0 end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 104 as ID,'
      '       '#39'FDR minus Comp and House'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_SOB - COM' +
        'P - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP - HOU' +
        'SE_USE else 0 end)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_SOB - COMP - HOUSE_USE else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_SOB - COMP - HOUSE_USE else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_SOB - COMP - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_SOB - COMP - HOUSE_USE else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP' +
        ' - HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUS' +
        'E_USE else 0 end)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP ' +
        '- HOUSE_USE else 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_SOB - COMP - HOUSE' +
        '_USE else 0 end)),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 105 as ID,'
      '       '#39'Average Person Rate'#39' as OPIS,'
      
        '       Round(decode(sum(case when DATUM = :Dan then ST_NOCITEV e' +
        'lse 0 end),0,0,'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_NOCITEV else 0 e' +
        'nd)),2) as DAN,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'mont' +
        'h'#39') and :Dan then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'month'#39') and' +
        ' :Dan then ST_NOCITEV else 0 end)),2) as MESEC,'
      
        '       Round(decode(sum(case when DATUM between trunc(:Dan,'#39'year' +
        #39') and :Dan then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between trunc(:Dan,'#39'year'#39') and ' +
        ':Dan then ST_NOCITEV else 0 end)),2) as LETO,'
      
        '       Round(decode(sum(case when DATUM = ADD_MONTHS(:Dan, -12) ' +
        'then ST_NOCITEV else 0 end),0,0,'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NE' +
        'TO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = ADD_MONTHS(:Dan, -12) then ST' +
        '_NOCITEV else 0 end)),2) as DAN_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV el' +
        'se 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 e' +
        'nd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'month'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 en' +
        'd)),2) as MESEC_LANI,'
      
        '       Round(decode(sum(case when DATUM between add_months(trunc' +
        '(:Dan,'#39'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV els' +
        'e 0 end),0,0,'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 en' +
        'd) /'
      
        '             sum(case when DATUM between add_months(trunc(:Dan,'#39 +
        'year'#39'),-12) and ADD_MONTHS(:Dan, -12) then ST_NOCITEV else 0 end' +
        ')),2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 110 as ID, '
      '       '#39'Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NETO_PRO' +
        'MET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'union all'
      'select 115 as ID,'
      '       TIP_GOST_NAZIV || '#39' - Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'month'#39') and :Dan ' +
        'then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between trunc(:Dan,'#39'year'#39') and :Dan t' +
        'hen NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = ADD_MONTHS(:Dan, -12) then NETO_PRO' +
        'MET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'month'#39 +
        '),-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as' +
        ' MESEC_LANI,'
      
        '       sum(case when DATUM between add_months(trunc(:Dan,'#39'year'#39')' +
        ',-12) and ADD_MONTHS(:Dan, -12) then NETO_PROMET else 0 end) as ' +
        'LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      '')
    Left = 716
    Top = 32
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Dan'
        DataType = ftDate
        ParamType = ptInput
      end>
  end
  object Provider1: TDataSetProvider
    DataSet = sqlFlash
    Left = 772
    Top = 32
  end
  object sql_osnLEK: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      'KAP as'
      '('
      'select P.OBRAT_ID, I.DATUM,'
      '       P.KAPACITETA as KAPACITETA,'
      '       I.KAPACITETA_DAN,'
      '       P.KAPACITETA -I.KAPACITETA_DAN as NEUPORABNE'
      'from'
      '(select OBRAT_ID, count(PROSTOR_ID) KAPACITETA'
      '   from PROSTOR'
      '  where VRSTA_PROSTORA=0'
      ' group by OBRAT_ID) P,'
      '(select OBRAT_ID, DATUM, sum(KAPACITETA) KAPACITETA_DAN'
      '   from INVERTI'
      '  where INVERTI.PROSTOR_ID = 0'
      ' group by OBRAT_ID, DATUM) I'
      'where P.OBRAT_ID = I.OBRAT_ID'
      '  and (I.OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and P.OBRAT_ID not in (0)'
      '  and I.DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1, 1) and :Dan'
      '),'
      'NAP as'
      '('
      'select OBRAT_ID,'
      '       DATUM,'
      '       TIP_GOST_ID, TIP_GOST_NAZIV,'
      '       sum(ST_SOB) as ST_SOB,'
      '       sum(PRIH_SOB) as PRIH_SOB,'
      '       sum(ODH_SOB) as ODH_SOB,'
      
        '       sum(case when TIP_PK_ID=999 then ST_SOB else 0 end) as CO' +
        'MP,'
      
        '       sum(case when TIP_GOST_ID=999 then ST_SOB else 0 end) as ' +
        'HOUSE_USE,'
      
        '       sum(case when TIP_GOST_ID=11 then ST_SOB else 0 end) as S' +
        'T_SOB_IND,'
      
        '       sum(case when TIP_PK_ID=17 then PRIH_SOB else 0 end) as P' +
        'RIH_SOB_WALK_IN,'
      
        '       sum(case when TIP_PK_ID=17 then PRIH_OSEB else 0 end) as ' +
        'PRIH_OSEB_WALK_IN,'
      '       sum(ST_NOCITEV) as ST_NOCITEV,'
      '       sum(OTROK_NOCITEV) as OTROK_NOCITEV,'
      '       sum(ROJSTNI_DAN) as ROJSTNI_DAN,'
      '       sum(PRIH_OSEB) as PRIH_OSEB,'
      '       sum(ODH_OSEB) as ODH_OSEB,'
      '       sum(OSNOVA) as NETO_PROMET'
      'from HIS_REALIZACIJA'
      'where (OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and OBRAT_ID not in (0)'
      '  and DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1, 1) and :Dan'
      'group by OBRAT_ID,'
      '         DATUM, TIP_GOST_ID, TIP_GOST_NAZIV'
      ')'
      'select 1.0 as ID,'
      '       '#39'Skupno '#353'tevilo sob v hotelu'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then KAPACITETA else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then KAPACITETA else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAPACITETA else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'PACITETA else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAPACITETA e' +
        'lse 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 2.0 as ID,'
      '       '#39'Zasedene sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB else ' +
        '0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 3.0 as ID,'
      '       '#39'Skupno '#353'tevilo sob v hotelu minus blokirane'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA_DAN else 0 end' +
        ') as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then KAPACITETA_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then KAPACITETA_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAPACITETA_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'PACITETA_DAN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAPACITETA_D' +
        'AN else 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 4.0 as ID,'
      '       '#39'Razpolo'#382'ljive sobe'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA - coal' +
        'esce(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA - coalesce(NAP.ST_' +
        'SOB,0) else 0 end) as MESEC,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' 1, 1) and :Dan then KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) els' +
        'e 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) else 0 end) ' +
        'as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) else 0 end) as MESEC_L' +
        'ANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAP.KAPA' +
        'CITETA - coalesce(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 5.0 as ID,'
      '       '#39'Razpolo'#382'ljive sobe minus blokirane sobe'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_DAN - ' +
        'coalesce(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN - coalesce(NAP' +
        '.ST_SOB,0) else 0 end) as MESEC,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' 1, 1) and :Dan then KAP.KAPACITETA_DAN - coalesce(NAP.ST_SOB,0)' +
        ' else 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN - NAP.ST_SOB else 0 end) as DAN_L' +
        'ANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN - coalesce(NAP.ST_SOB,0) else 0 end) as MES' +
        'EC_LANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAP.KAPA' +
        'CITETA_DAN - coalesce(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 6.0 as ID,'
      '       '#39'Brezpla'#269'ne sobe'#39' as OPIS,'
      '       sum(case when DATUM = :Dan then COMP else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then CO' +
        'MP else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then COMP else 0 ' +
        'end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 7.0 as ID,'
      '       '#39'Sobe v lastni uporabi'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then HOUSE_USE else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then HO' +
        'USE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then HOUSE_USE el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 8.0 as ID,'
      '       '#39'Zasedene sobe minus Brezpla'#269'ne in lastne rabe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP - HOUSE_USE' +
        ' else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end)' +
        ' as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP - HOUSE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - COM' +
        'P - HOUSE_USE else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 9.0 as ID,'
      '       '#39'Zasedene sobe minus lastna uporaba'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE else 0' +
        ' end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) as MES' +
        'EC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - HOUSE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - HOU' +
        'SE_USE else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 10.0 as ID,'
      '       '#39'Zasedene sobe minus brezpla'#269'ne sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - COM' +
        'P else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 12.0 as ID,'
      '       '#39'Blokirane sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NEUPORABNE else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NEUPORABNE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NEUPORABNE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NEUPORABNE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'UPORABNE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NEUPORABNE e' +
        'lse 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 14.0 as ID,'
      '       '#39'Prijavljeni gostje - odrasli'#39' as OPIS,  --  - otroci'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV-OTROK_NOCITEV ' +
        'else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV-OTROK_NOCITEV else 0 end) ' +
        'as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV-OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV-OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV-OTROK_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV-O' +
        'TROK_NOCITEV else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 15.0 as ID,'
      '       '#39'Prijavljeni gostje - otroci'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then OTROK_NOCITEV else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OT' +
        'ROK_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OTROK_NOCITE' +
        'V else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 16.0 as ID,'
      '       '#39'Prijavljeni gostje - skupaj'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV e' +
        'lse 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 17.0 as ID,'
      '       '#39'Prijavljeni gostje - '#39' + TIP_GOST_NAZIV as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV e' +
        'lse 0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 18.0 as ID,'
      '       '#39'Zasedene sobe - '#39' + TIP_GOST_NAZIV as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB else ' +
        '0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 19.0 as ID,'
      '       '#39'Rojstni dnevi gostov'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ROJSTNI_DAN else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ROJSTNI_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ROJSTNI_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ROJSTNI_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then RO' +
        'JSTNI_DAN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ROJSTNI_DAN ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 20.0 as ID,'
      '       '#39'% zasedenih sob'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else 0 ' +
        'end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=0 then' +
        ' 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end as LET' +
        'O,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 21.0 as ID,'
      
        '       '#39'% zasedenih sob minus brezpla'#269'ne in lastne rabe'#39' as OPIS' +
        ','
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HO' +
        'USE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=0 then' +
        ' 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE el' +
        'se 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end as LET' +
        'O,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 22.0 as ID,'
      
        '       '#39'% zasedenih sob minus brezpla'#269'ne, lastna uporaba in blok' +
        'irane'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else' +
        ' 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HO' +
        'USE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end)=0 ' +
        'then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE el' +
        'se 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end as' +
        ' LETO,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 el' +
        'se'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end as DAN_LANI' +
        ','
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 23.0 as ID,'
      '       '#39'% zasedenih sob minus brepla'#269'ne'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 e' +
        'nd) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=0 then' +
        ' 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 ' +
        '/'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end as LET' +
        'O,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 24.0 as ID,'
      '       '#39'% zasedenih sob lastna uporaba'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.H' +
        'OUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE els' +
        'e 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=0 then' +
        ' 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) *' +
        ' 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end as LET' +
        'O,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 25.0 as ID,'
      '       '#39'% zasedenih sob brezpla'#269'ne in blokirane'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else' +
        ' 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 e' +
        'nd) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end)=0 ' +
        'then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 ' +
        '/'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end as' +
        ' LETO,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 el' +
        'se'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end as DAN_LANI' +
        ','
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 26.0 as ID,'
      
        '       '#39'% zasedenih sob minus lastna uporaba in blokirane'#39' as OP' +
        'IS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.H' +
        'OUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else' +
        ' 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE els' +
        'e 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end)=0 ' +
        'then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) *' +
        ' 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end as' +
        ' LETO,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 el' +
        'se'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end as DAN_LANI' +
        ','
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on  KAP.DATUM = NAP.DATUM'
      
        '                                   and KAP.OBRAT_ID = NAP.OBRAT_' +
        'ID'
      'union all'
      'select 27.0 as ID,'
      '       '#39'% zasedenih sob minus blokirane'#39' as OPIS,'
      
        '       case when sum(case when KAP.DATUM = :Dan then KAP.KAPACIT' +
        'ETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else 0 ' +
        'end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end as DAN,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else' +
        ' 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end as MESEC,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end)=0 ' +
        'then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end as' +
        ' LETO,'
      
        '       case when sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1' +
        ', :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 el' +
        'se'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end as DAN_LANI' +
        ','
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when KAP.DATUM between DATEFROMPARTS(Y' +
        'EAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      #9'                              and KAP.OBRAT_ID = NAP.OBRAT_ID'
      'union all'
      'select 28.0 as ID,'
      '       '#39'Prihodi sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_SOB els' +
        'e 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 29.0 as ID,'
      '       '#39'Prihodi osebe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_OSEB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_OSEB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_OSEB el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 32.0 as ID,'
      '       '#39'Brez rezervacije sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB_WALK_IN else 0 e' +
        'nd) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_SOB_WALK_IN else 0 end) as MESEC' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_SOB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_SOB_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_SOB_WALK_IN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_SOB_WAL' +
        'K_IN else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 33.0 as ID,'
      '       '#39'Brez rezervacije osebe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB_WALK_IN else 0 ' +
        'end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_OSEB_WALK_IN else 0 end) as MESE' +
        'C,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_OSEB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_OSEB_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_OSEB_WALK_IN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_OSEB_WA' +
        'LK_IN else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 36.0 as ID,'
      '       '#39'Odhodi sobe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_SOB else 0 end) as DA' +
        'N,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ODH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ODH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ODH_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OD' +
        'H_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ODH_SOB else' +
        ' 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 37.0 as ID,'
      '       '#39'Odhodi osebe'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_OSEB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ODH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ODH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ODH_OSEB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OD' +
        'H_OSEB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ODH_OSEB els' +
        'e 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 101.0 as ID,'
      '       '#39'Povpre'#269'ni prihodek sobe'#39' as OPIS,'
      
        '       case when sum(case when DATUM = :Dan then ST_SOB else 0 e' +
        'nd)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end)  /'
      
        '             sum(case when DATUM = :Dan then ST_SOB else 0 end) ' +
        'end as DAN,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then ST_SOB else 0 end)=0 then 0' +
        ' else'
      
        '         sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), M' +
        'ONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB else 0 end) end as MESEC' +
        ','
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then ST_SOB else 0 end)=0 then 0 else'
      
        '         sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1' +
        ', 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB else 0 end) end as LETO,'
      
        '       case when sum(case when DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then ST_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' else 0 end) end as LETO_LANI'
      'from NAP'
      'union all'
      'select 102.0 as ID,'
      '       '#39'Povpre'#269'ni prihodek sobe minus brezpla'#269'ne'#39' as OPIS,'
      
        '       case when sum(case when DATUM = :Dan then ST_SOB - COMP e' +
        'lse 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP else ' +
        '0 end) end as DAN,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 end)=0' +
        ' then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 end) end a' +
        's MESEC,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then ST_SOB - COMP else 0 end)=0 then 0 el' +
        'se'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - COMP else 0 end) end as LETO,'
      
        '       case when sum(case when DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then ST_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - COMP else 0 end) end as LETO_LANI'
      'from NAP'
      'union all'
      'select 103.0 as ID,'
      '       '#39'Povpre'#269'ni prihodek sobe minus lastna uporaba'#39' as OPIS,'
      
        '       case when sum(case when DATUM = :Dan then ST_SOB - HOUSE_' +
        'USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE ' +
        'else 0 end) end as DAN,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE else 0 e' +
        'nd)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) ' +
        'end as MESEC,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then ST_SOB - HOUSE_USE else 0 end)=0 then' +
        ' 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) end as LET' +
        'O,'
      
        '       case when sum(case when DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then ST_SOB - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - HOUSE_USE else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - HOUSE_USE else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - HOUSE_USE else 0 end) end as LETO_LANI'
      'from NAP'
      'union all'
      'select 104.0 as ID,'
      
        '       '#39'Povpre'#269'ni prihodek sobe minus brezpla'#269'ne in lastna upora' +
        'ba'#39' as OPIS,'
      
        '       case when sum(case when DATUM = :Dan then ST_SOB - COMP -' +
        ' HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP - HOU' +
        'SE_USE else 0 end) end as DAN,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE_USE e' +
        'lse 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE_USE else ' +
        '0 end) end as MESEC,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end)' +
        '=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end) end' +
        ' as LETO,'
      
        '       case when sum(case when DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then ST_SOB - COMP - HOUSE_USE else 0 end)=0 then 0' +
        ' else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP - HOUSE_USE else 0 end) end as DAN_L' +
        'ANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP - HOUSE_USE else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - COMP - HOUSE_USE else 0 end) end as LETO_LANI'
      'from NAP'
      'union all'
      'select 105.0 as ID,'
      '       '#39'Povpre'#269'na cena no'#269'itve'#39' as OPIS,'
      
        '       case when sum(case when DATUM = :Dan then ST_NOCITEV else' +
        ' 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_NOCITEV else 0 e' +
        'nd) end as DAN,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end)=0 th' +
        'en 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) end as M' +
        'ESEC,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_NOCITEV else 0 end) end as LETO,'
      
        '       case when sum(case when DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_NOCITEV else 0 end) end as DAN_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_NOCITEV else 0 end) end as MESEC_LANI,'
      
        '       case when sum(case when DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOC' +
        'ITEV else 0 end) end as LETO_LANI'
      'from NAP'
      'union all'
      'select 110.0 as ID,'
      '       '#39'Prihodek sob'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NETO_PROMET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'TO_PROMET else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_PROMET ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 115.0 as ID,'
      '       '#39'Prihodek sob - '#39' + TIP_GOST_NAZIV as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NETO_PROMET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'TO_PROMET else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_PROMET ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      '')
    Left = 828
    Top = 108
    ParamData = <
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DAN'
        ParamType = ptInput
      end>
  end
  object FDQuery1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      'HIS_REALIZACIJA as'
      '('
      '   select ID_OPIS,'
      
        '           case ID_OPIS when 1 then '#39'Opravljeno'#39' when  2 then '#39'N' +
        'apoved'#39' end'
      '               as OPIS,'
      '           case STATUS'
      '               when '#39'o'#39
      '               then'
      '                   '#39'Opravljeno'#39
      '               when '#39'N'#39
      '               then'
      '                   '#39'Nepotrjena'#39
      '               when '#39'R'#39
      '               then'
      '                   '#39'Avans'#39
      '               when '#39'A'#39
      '               then'
      '                   '#39'Seminar'#39
      '               when '#39'I'#39
      '               then'
      '                   '#39'Informativna'#39
      '               when '#39'U'#39
      '               then'
      '                   '#39'Ponudba'#39
      '               when '#39'O'#39
      '               then'
      '                   '#39'Opcija'#39
      '               else'
      '                   '#39'Potrjena'#39
      '           end'
      '               STATUS,'
      '           A.KATEGORIJA_ID,'
      '           KATEGORIJA.NAZIV'
      '               as KATEGORIJA_NAZIV,'
      '           A.OBRAT_ID,'
      '           STR_MESTO.NAZIV'
      '               as STR_MESTO_NAZIV,'
      '           A.STR_MESTO_ID,'
      '           A.KONTO_ID,'
      '           A.DATUM,'
      '           A.TIP_GOST_ID,'
      '           TIP_GOST.NAZIV'
      '               as TIP_GOST_NAZIV,'
      '           A.TIP_PROGRAM_ID,'
      '           TIP_PROGRAM.NAZIV'
      '               as TIP_PROGRAM_NAZIV,'
      '           A.TIP_PK_ID,'
      '           TIP_PRODKANAL.NAZIV'
      '               as PROD_KANAL_NAZIV,'
      '           A.SKUPINA_ID,'
      '           PARTNER.NAZIV'
      '               as SKUPINA_NAZIV,'
      '           A.GOSTI,'
      '           A.DRZAVA_ID,'
      '           DRZAVA.OZNAKA'
      '               as DRZAVA_OZNAKA,'
      '           DRZAVA.NAZIV'
      '               as DRZAVA_NAZIV,'
      '           REGIJA.NAZIV'
      '               as REGIJA_NAZIV,'
      '           A.ID_CENIK,'
      '           A.NAZIV_CENIKA,'
      '           A.KRITERIJ_ID,'
      '           A.KRITERIJ_NAZIV,'
      '           A.VRSTA_STORITVE,'
      '           A.VRSTA_STORITVE_NAZIV,'
      '           A.STORITEV_ID,'
      '           A.STORITEV_NAZIV,'
      '           A.PROMET_DA_NE,'
      '           A.DAVEK_PROC,'
      '           A.ST_NOCITEV,'
      '           A.OTROK_NOCITEV,'
      '           A.ROJSTNI_DAN,'
      '           A.PRIH_OSEB,'
      '           A.ODH_OSEB,'
      '           A.ST_SOB,'
      '           A.PRIH_SOB,'
      '           A.ODH_SOB,'
      '           A.ST_NOCITEV_PLAN,'
      '           A.KOLICINA,'
      '           A.ZNESEK,'
      '           A.POPUST,'
      '           A.PROMET,'
      '           A.OSNOVA,'
      '           A.DAVEK'
      '      from (select *'
      
        '              from (  select 1.0                            as I' +
        'D_OPIS,'
      
        '                             '#39'o'#39'                            as S' +
        'TATUS,'
      '                             KATEGORIJA_ID,'
      '                             OBRAT_ID,'
      '                             STR_MESTO_ID,'
      '                             KONTO_ID,'
      '                             DATUM,'
      '                             TIP_GOST_ID,'
      '                             TIP_PROGRAM_ID,'
      '                             TIP_PK_ID,'
      '                             SKUPINA_ID,'
      '                             GOSTI,'
      '                             DRZAVA_ID,'
      '                             ID_CENIK,'
      '                             NAZIV_CENIKA,'
      '                             KRITERIJ_ID,'
      '                             KRITERIJ_NAZIV,'
      '                             VRSTA_STORITVE,'
      '                             VRSTA_STORITVE_NAZIV,'
      '                             STORITEV_ID,'
      '                             STORITEV_NAZIV,'
      '                             PROMET_DA_NE,'
      '                             REALIZACIJA,'
      '                             DAVEK_PROC,'
      
        '                             SUM (ST_NOCITEV)               as S' +
        'T_NOCITEV,'
      
        '                             SUM (OTROK_NOCITEV)            as O' +
        'TROK_NOCITEV,'
      
        '                             SUM (ROJSTNI_DAN)              as R' +
        'OJSTNI_DAN,'
      
        '                             SUM (PRIH_OSEB)                as P' +
        'RIH_OSEB,'
      
        '                             SUM (ODH_OSEB)                 as O' +
        'DH_OSEB,'
      
        '                             SUM (ST_SOB)                   as S' +
        'T_SOB,'
      
        '                             SUM (PRIH_SOB)                 as P' +
        'RIH_SOB,'
      
        '                             SUM (ODH_SOB)                  as O' +
        'DH_SOB,'
      
        '                             0                              as S' +
        'T_NOCITEV_PLAN,'
      
        '                             SUM (KOLICINA)                 as K' +
        'OLICINA,'
      
        '                             SUM (ZNESEK)                   as Z' +
        'NESEK,'
      
        '                             SUM (POPUST)                   as P' +
        'OPUST,'
      
        '                             SUM (ZNESEK) - SUM (POPUST)    as P' +
        'ROMET,'
      '                             ROUND ('
      '                                   (SUM (ZNESEK) - SUM (POPUST))'
      '                                 / ((100 + DAVEK_PROC) / 100),'
      
        '                                 2)                         as O' +
        'SNOVA,'
      '                               (SUM (ZNESEK) - SUM (POPUST))'
      '                             - ROUND ('
      
        '                                     (SUM (ZNESEK) - SUM (POPUST' +
        '))'
      '                                   / ((100 + DAVEK_PROC) / 100),'
      
        '                                   2)                       as D' +
        'AVEK'
      
        '                        from (  select SINT_STORITVE.KATEGORIJA_' +
        'ID,'
      '                                       SINT_STORITVE.OBRAT_ID,'
      
        '                                       case when coalesce (STORI' +
        'TEV_KRITERIJ.STR_MESTO_ID,0) = 0 then SINT_STORITVE.STR_MESTO_ID' +
        ' else STORITEV_KRITERIJ.STR_MESTO_ID end'
      '                                           as STR_MESTO_ID,'
      
        '                                       STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      '                                       SINT_STORITVE.DATUM,'
      
        '                                       SINT_STORITVE.TIP_GOST_ID' +
        ','
      
        '                                       SINT_STORITVE.TIP_PROGRAM' +
        '_ID,'
      '                                       SINT_STORITVE.TIP_PK_ID,'
      '                                       SINT_STORITVE.SKUPINA_ID,'
      
        '                                       case when SINT_STORITVE.D' +
        'OMACI_TUJ=0 then '#39'Domaci'#39' else '#39'Tuji'#39' end'
      '                                           as GOSTI,'
      '                                       SINT_STORITVE.DRZAVA_ID,'
      '                                       SINT_STORITVE.POGODBA_ID'
      '                                           as ID_CENIK,'
      '                                       VRSTA_CENIKA.NAZIV'
      '                                           as NAZIV_CENIKA,'
      
        '                                       STORITEV_KRITERIJ.KRITERI' +
        'J_ID,'
      '                                       STORITEV_KRITERIJ.NAZIV'
      '                                           as KRITERIJ_NAZIV,'
      
        '                                       SINT_STORITVE.VRSTA_STORI' +
        'TVE,'
      '                                       VRSTA_STORITVE.NAZIV'
      
        '                                           as VRSTA_STORITVE_NAZ' +
        'IV,'
      
        '                                       SINT_STORITVE.STORITEV_ID' +
        ','
      '                                       STORITEV.NAZIV'
      '                                           as STORITEV_NAZIV,'
      
        '                                       STORITEV_KRITERIJ.PROMET_' +
        'DA_NE,'
      
        '                                       STORITEV_KRITERIJ.REALIZA' +
        'CIJA,'
      '                                       SINT_STORITVE.DAVEK_PROC,'
      '                                       SUM ('
      
        '                                           case when STORITEV.VR' +
        'STA_STORITVE = 1 then SINT_STORITVE.KOLICINA else 0 end'
      #9#9#9#9#9#9#9#9#9#9'   )'
      '                                           as ST_NOCITEV,'
      '                                       0.0'
      '                                           as OTROK_NOCITEV,'
      '                                       0.0'
      '                                           as ROJSTNI_DAN,'
      '                                       0.0'
      '                                           as PRIH_OSEB,'
      '                                       0.0'
      '                                           as ODH_OSEB,'
      '                                       0.0'
      '                                           as ST_SOB,'
      '                                       0.0'
      '                                           as PRIH_SOB,'
      '                                       0.0'
      '                                           as ODH_SOB,'
      
        '                                       SUM (SINT_STORITVE.KOLICI' +
        'NA)'
      '                                           as KOLICINA,'
      
        '                                       SUM (SINT_STORITVE.ZNESEK' +
        ')'
      '                                           as ZNESEK,'
      '                                       0.0'
      '                                           as POPUST,'
      
        '                                       SUM (SINT_STORITVE.ZNESEK' +
        ')'
      '                                           as PROMET,'
      '                                       ROUND ('
      
        '                                             SUM (SINT_STORITVE.' +
        'ZNESEK)'
      
        '                                           / (  (100 + SINT_STOR' +
        'ITVE.DAVEK_PROC)'
      '                                              / 100),'
      '                                           2)'
      '                                           as OSNOVA,'
      
        '                                       (  SUM (SINT_STORITVE.ZNE' +
        'SEK)'
      '                                        - ROUND ('
      
        '                                                SUM (SINT_STORIT' +
        'VE.ZNESEK)'
      '                                              / (  (  100'
      
        '                                                    + SINT_STORI' +
        'TVE.DAVEK_PROC)'
      '                                                 / 100),'
      '                                              2))'
      '                                           as DAVEK'
      '                                  from SINT_STORITVE'
      
        '                                       join STORITEV on STORITEV' +
        '.VRSTA_STORITVE = SINT_STORITVE.VRSTA_STORITVE'
      
        '                                                    and STORITEV' +
        '.STORITEV_ID = SINT_STORITVE.STORITEV_ID'
      
        '                                       join VRSTA_STORITVE on VR' +
        'STA_STORITVE.VRSTA_STORITVE = SINT_STORITVE.VRSTA_STORITVE'
      
        '                                       left outer join STORITEV_' +
        'KRITERIJ on STORITEV_KRITERIJ.KRITERIJ_ID = STORITEV.KRITERIJ_ID' +
        '_1'
      
        '                                                                ' +
        '        and coalesce (STORITEV_KRITERIJ.SKUPINA_ID, 1) =  1'
      
        '                                                                ' +
        '        and (coalesce (STORITEV_KRITERIJ.OBRAT_ID, 0) = 0 or STO' +
        'RITEV_KRITERIJ.OBRAT_ID =  SINT_STORITVE.OBRAT_ID)'
      
        '                                       left outer join VRSTA_CEN' +
        'IKA on VRSTA_CENIKA.CENIK_ID = case when 999000 < SINT_STORITVE.' +
        'POGODBA_ID then 999000 else SINT_STORITVE.POGODBA_ID end'
      
        '                                                                ' +
        '   and coalesce (VRSTA_CENIKA.REC_ZDR, 1) = 1'
      
        '                              group by SINT_STORITVE.KATEGORIJA_' +
        'ID,'
      '                                       SINT_STORITVE.OBRAT_ID,'
      
        '                                       case when coalesce (STORI' +
        'TEV_KRITERIJ.STR_MESTO_ID,0) = 0 then SINT_STORITVE.STR_MESTO_ID' +
        ' else STORITEV_KRITERIJ.STR_MESTO_ID end,'
      
        '                                       STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      '                                       SINT_STORITVE.DATUM,'
      
        '                                       SINT_STORITVE.TIP_GOST_ID' +
        ','
      
        '                                       SINT_STORITVE.TIP_PROGRAM' +
        '_ID,'
      '                                       SINT_STORITVE.TIP_PK_ID,'
      '                                       SINT_STORITVE.SKUPINA_ID,'
      
        '                                       case when SINT_STORITVE.D' +
        'OMACI_TUJ=0 then '#39'Domaci'#39' else '#39'Tuji'#39' end,'
      '                                       SINT_STORITVE.DRZAVA_ID,'
      '                                       SINT_STORITVE.POGODBA_ID,'
      '                                       VRSTA_CENIKA.NAZIV,'
      
        '                                       STORITEV_KRITERIJ.KRITERI' +
        'J_ID,'
      '                                       STORITEV_KRITERIJ.NAZIV,'
      
        '                                       SINT_STORITVE.VRSTA_STORI' +
        'TVE,'
      '                                       VRSTA_STORITVE.NAZIV,'
      
        '                                       SINT_STORITVE.STORITEV_ID' +
        ','
      '                                       STORITEV.NAZIV,'
      
        '                                       STORITEV_KRITERIJ.PROMET_' +
        'DA_NE,'
      
        '                                       STORITEV_KRITERIJ.REALIZA' +
        'CIJA,'
      '                                       SINT_STORITVE.DAVEK_PROC'
      '                              union'
      '                                select PLACANE_STOR.KATEGORIJA'
      '                                           as KATEGORIJA_ID,'
      '                                       PLACANE_STOR.OBRAT_ID,'
      
        '                                       case when coalesce (STORI' +
        'TEV_KRITERIJ.STR_MESTO_ID,0) = 0 then PLACANE_STOR.STR_MESTO_ID ' +
        'else STORITEV_KRITERIJ.STR_MESTO_ID end'
      '                                           as STR_MESTO_ID,'
      
        '                                       STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      '                                       PLACANE_STOR.DATUM,'
      '                                       PLACANE_STOR.TIP_GOST_ID,'
      
        '                                       PLACANE_STOR.TIP_PROGRAM_' +
        'ID,'
      '                                       PLACANE_STOR.TIP_PK_ID,'
      '                                       PLACANE_STOR.SKUPINA_ID,'
      
        '                                       case when PLACANE_STOR.DR' +
        'ZAVA_ID = 1 then '#39'Domaci'#39' else '#39'Tuji'#39' end'
      '                                           as GOSTI,'
      '                                       PLACANE_STOR.DRZAVA_ID,'
      '                                       PLACANE_STOR.POGODBA_ID'
      '                                           as ID_CENIK,'
      '                                       VRSTA_CENIKA.NAZIV'
      '                                           as NAZIV_CENIKA,'
      
        '                                       STORITEV_KRITERIJ.KRITERI' +
        'J_ID,'
      '                                       STORITEV_KRITERIJ.NAZIV'
      '                                           as KRITERIJ_NAZIV,'
      
        '                                       PLACANE_STOR.VRSTA_STORIT' +
        'VE,'
      '                                       VRSTA_STORITVE.NAZIV'
      
        '                                           as VRSTA_STORITVE_NAZ' +
        'IV,'
      '                                       PLACANE_STOR.STORITEV_ID,'
      '                                       STORITEV.NAZIV'
      '                                           as STORITEV_NAZIV,'
      
        '                                       STORITEV_KRITERIJ.PROMET_' +
        'DA_NE,'
      
        '                                       STORITEV_KRITERIJ.REALIZA' +
        'CIJA,'
      '                                       PLACANE_STOR.DAVEK,'
      '                                       0.0'
      '                                           as ST_NOCITEV,'
      '                                       0.0'
      '                                           as OTROK_NOCITEV,'
      '                                       0.0'
      '                                           as ROJSTNI_DAN,'
      '                                       0.0'
      '                                           as PRIH_OSEB,'
      '                                       0.0'
      '                                           as ODH_OSEB,'
      '                                       0.0'
      '                                           as ST_SOB,'
      '                                       0.0'
      '                                           as PRIH_SOB,'
      '                                       0.0'
      '                                           as ODH_SOB,'
      '                                       0.0'
      '                                           as KOLICINA,'
      '                                       0.0'
      '                                           as STORITVE,'
      '                                       SUM (PLACANE_STOR.POPUST)'
      '                                           as POPUST,'
      '                                       0.0'
      '                                           as PROMET,'
      '                                       0.0'
      '                                           as OSNOVA,'
      '                                       0.0'
      '                                           as DAVEK'
      '                                  from PLACANE_STOR'
      
        '                                       join STORITEV on STORITEV' +
        '.VRSTA_STORITVE = PLACANE_STOR.VRSTA_STORITVE'
      
        '                                                    and STORITEV' +
        '.STORITEV_ID = PLACANE_STOR.STORITEV_ID'
      
        '                                       join VRSTA_STORITVE on VR' +
        'STA_STORITVE.VRSTA_STORITVE = PLACANE_STOR.VRSTA_STORITVE'
      
        '                                       left outer join STORITEV_' +
        'KRITERIJ on STORITEV_KRITERIJ.KRITERIJ_ID = STORITEV.KRITERIJ_ID' +
        '_1'
      
        '                                                                ' +
        '        and coalesce (STORITEV_KRITERIJ.SKUPINA_ID, 1) =  1'
      
        '                                                                ' +
        '        and (coalesce (STORITEV_KRITERIJ.OBRAT_ID, 0) = 0 or STO' +
        'RITEV_KRITERIJ.OBRAT_ID =  PLACANE_STOR.OBRAT_ID)'
      
        '                                       left outer join VRSTA_CEN' +
        'IKA on VRSTA_CENIKA.CENIK_ID = case when 999000 < PLACANE_STOR.P' +
        'OGODBA_ID then 999000 else PLACANE_STOR.POGODBA_ID end'
      
        '                                                                ' +
        '   and coalesce (VRSTA_CENIKA.REC_ZDR, 1) = 1'
      '                              group by PLACANE_STOR.KATEGORIJA,'
      '                                       PLACANE_STOR.OBRAT_ID,'
      
        '                                       case when coalesce (STORI' +
        'TEV_KRITERIJ.STR_MESTO_ID,0) = 0 then PLACANE_STOR.STR_MESTO_ID ' +
        'else STORITEV_KRITERIJ.STR_MESTO_ID end,'
      
        '                                       STORITEV_KRITERIJ.KONTO_I' +
        'D,'
      '                                       PLACANE_STOR.DATUM,'
      '                                       PLACANE_STOR.TIP_GOST_ID,'
      
        '                                       PLACANE_STOR.TIP_PROGRAM_' +
        'ID,'
      '                                       PLACANE_STOR.TIP_PK_ID,'
      '                                       PLACANE_STOR.SKUPINA_ID,'
      
        '                                       case when PLACANE_STOR.DR' +
        'ZAVA_ID = 1 then '#39'Domaci'#39' else '#39'Tuji'#39' end,'
      '                                       PLACANE_STOR.DRZAVA_ID,'
      '                                       PLACANE_STOR.POGODBA_ID,'
      '                                       VRSTA_CENIKA.NAZIV,'
      
        '                                       STORITEV_KRITERIJ.KRITERI' +
        'J_ID,'
      '                                       STORITEV_KRITERIJ.NAZIV,'
      
        '                                       PLACANE_STOR.VRSTA_STORIT' +
        'VE,'
      '                                       VRSTA_STORITVE.NAZIV,'
      '                                       PLACANE_STOR.STORITEV_ID,'
      '                                       STORITEV.NAZIV,'
      
        '                                       STORITEV_KRITERIJ.PROMET_' +
        'DA_NE,'
      
        '                                       STORITEV_KRITERIJ.REALIZA' +
        'CIJA,'
      '                                       PLACANE_STOR.DAVEK'
      '                              union all'
      '                                select KATEGORIJA_ID,'
      '                                       OBRAT_ID,'
      '                                       STR_MESTO_ID,'
      '                                       KONTO_ID,'
      '                                       DATUM,'
      '                                       TIP_GOST_ID,'
      '                                       TIP_PROGRAM_ID,'
      '                                       TIP_PK_ID,'
      '                                       SKUPINA_ID,'
      '                                       GOSTI,'
      '                                       DRZAVA_ID,'
      '                                       ID_CENIK,'
      '                                       NAZIV_CENIKA,'
      '                                       KRITERIJ_ID,'
      '                                       KRITERIJ_NAZIV,'
      '                                       VRSTA_STORITVE,'
      '                                       VRSTA_STORITVE_NAZIV,'
      '                                       STORITEV_ID,'
      '                                       STORITEV_NAZIV,'
      '                                       PROMET_DA_NE,'
      '                                       REALIZACIJA,'
      '                                       DAVEK_PROC,'
      
        '                                       0                       a' +
        's ST_NOCITEV,'
      
        '                                       SUM (OTROK_NOCITEV)     a' +
        's OTROK_NOCITEV,'
      
        '                                       SUM (ROJSTNI_DAN)       a' +
        's ROJSTNI_DAN,'
      
        '                                       SUM (PRIH_OSEB)         a' +
        's PRIH_OSEB,'
      
        '                                       SUM (ODH_OSEB)          a' +
        's ODH_OSEB,'
      
        '                                       SUM (ST_SOB)            a' +
        's ST_SOB,'
      
        '                                       SUM (PRIH_SOB)          a' +
        's PRIH_SOB,'
      
        '                                       SUM (ODH_SOB)           a' +
        's ODH_SOB,'
      
        '                                       0.0                     a' +
        's KOLICINA,'
      
        '                                       0.0                     a' +
        's STORITVE,'
      
        '                                       0.0                     a' +
        's POPUST,'
      
        '                                       0.0                     a' +
        's PROMET,'
      
        '                                       0.0                     a' +
        's OSNOVA,'
      
        '                                       0.0                     a' +
        's DAVEK'
      '                                  from (select distinct'
      '                                               KATEGORIJA_ID,'
      '                                               OBRAT_ID,'
      '                                               STR_MESTO_ID,'
      '                                               MIN (KONTO_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as KONTO_ID,'
      '                                               DATUM,'
      '                                               MIN (TIP_GOST_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as TIP_GOST_I' +
        'D,'
      
        '                                               MIN (TIP_PROGRAM_' +
        'ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as TIP_PROGRA' +
        'M_ID,'
      '                                               MIN (TIP_PK_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as TIP_PK_ID,'
      '                                               MIN (SKUPINA_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as SKUPINA_ID' +
        ','
      '                                               MIN (GOSTI)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as GOSTI,'
      '                                               MIN (DRZAVA_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as DRZAVA_ID,'
      '                                               MIN (ID_CENIK)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as ID_CENIK,'
      
        '                                               MIN (NAZIV_CENIKA' +
        ')'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as NAZIV_CENI' +
        'KA,'
      '                                               MIN (KRITERIJ_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as KRITERIJ_I' +
        'D,'
      
        '                                               MIN (KRITERIJ_NAZ' +
        'IV)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as KRITERIJ_N' +
        'AZIV,'
      '                                               VRSTA_STORITVE,'
      
        '                                               VRSTA_STORITVE_NA' +
        'ZIV,'
      '                                               MIN (STORITEV_ID)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as STORITEV_I' +
        'D,'
      
        '                                               MIN (STORITEV_NAZ' +
        'IV)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as STORITEV_N' +
        'AZIV,'
      
        '                                               MIN (PROMET_DA_NE' +
        ')'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as PROMET_DA_' +
        'NE,'
      '                                               MIN (REALIZACIJA)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as REALIZACIJ' +
        'A,'
      '                                               MIN (DAVEK_PROC)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as DAVEK_PROC' +
        ','
      
        '                                               SUM (OTROK_NOCITE' +
        'V)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as OTROK_NOCI' +
        'TEV,'
      '                                               SUM (ROJSTNI_DAN)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      
        '                                                   as ROJSTNI_DA' +
        'N,'
      '                                               SUM (PRIH_OSEB)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as PRIH_OSEB,'
      '                                               SUM (ODH_OSEB)'
      '                                                   over ('
      
        '                                                       partition' +
        ' by KATEGORIJA_ID,'
      
        '                                                                ' +
        '    OBRAT_ID,'
      
        '                                                                ' +
        '    STR_MESTO_ID,'
      
        '                                                                ' +
        '    DATUM,'
      
        '                                                                ' +
        '    VRSTA_STORITVE,'
      
        '                                                                ' +
        '    VRSTA_STORITVE_NAZIV,'
      
        '                                                                ' +
        '    PROSTOR_ID,'
      
        '                                                                ' +
        '    ST_SOB,'
      
        '                                                                ' +
        '    PRIH_SOB,'
      
        '                                                                ' +
        '    ODH_SOB)'
      '                                                   as ODH_OSEB,'
      '                                               PROSTOR_ID,'
      '                                               ST_SOB,'
      '                                               PRIH_SOB,'
      '                                               ODH_SOB'
      '                                          from ('
      
        '                                                  select TIP_PRO' +
        'STOR.KATEGORIJA_ID,'
      
        '                                                         PREMEST' +
        'ITEV.OBRAT_ID,'
      
        '                                                         case wh' +
        'en coalesce (STORITEV_KRITERIJ.STR_MESTO_ID,0) = 0 then PREMESTI' +
        'TEV.OSEBA_ID else STORITEV_KRITERIJ.STR_MESTO_ID end'
      
        '                                                             as ' +
        'STR_MESTO_ID,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.KONTO_ID,'
      
        '                                                         DATUM.D' +
        'ATUM,'
      
        '                                                         PRIJAVA' +
        '.TIP_GOST_ID,'
      
        '                                                         PRIJAVA' +
        '.TIP_PROGRAM_ID,'
      
        '                                                         PRIJAVA' +
        '.TIP_PK_ID,'
      
        '                                                         coalesc' +
        'e (PRIJAVA.SKUPINA_ID,'
      '                                                              0)'
      
        '                                                             as ' +
        'SKUPINA_ID,'
      
        '                                                         case wh' +
        'en GOST.DRZAVA_ID in (1,705) then '#39'Domaci'#39' else '#39'Tuji'#39' end'
      
        '                                                             as ' +
        'GOSTI,'
      
        '                                                         GOST.DR' +
        'ZAVA_ID,'
      
        '                                                         VRSTA_C' +
        'ENIKA.CENIK_ID'
      
        '                                                             as ' +
        'ID_CENIK,'
      
        '                                                         VRSTA_C' +
        'ENIKA.NAZIV'
      
        '                                                             as ' +
        'NAZIV_CENIKA,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.KRITERIJ_ID,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.NAZIV'
      
        '                                                             as ' +
        'KRITERIJ_NAZIV,'
      
        '                                                         PREMEST' +
        'ITEV.VRSTA_STORITVE,'
      
        '                                                         VRSTA_S' +
        'TORITVE.NAZIV'
      
        '                                                             as ' +
        'VRSTA_STORITVE_NAZIV,'
      
        '                                                         PREMEST' +
        'ITEV.STORITEV_ID,'
      
        '                                                         STORITE' +
        'V.NAZIV'
      
        '                                                             as ' +
        'STORITEV_NAZIV,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.PROMET_DA_NE,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.REALIZACIJA,'
      
        '                                                         TARIFA.' +
        'DAVEK_PROC,'
      
        '                                                         PREMEST' +
        'ITEV.PROSTOR_ID,'
      '                                                         0'
      
        '                                                             as ' +
        'ST_NOCITEV,'
      '                                                         SUM ('
      
        '                                                             cas' +
        'e when DATUM.DATUM = PRIJAVA.DAT_ODH then 0 else'
      
        '                                                                ' +
        ' case'
      
        '                                                                ' +
        '     when DATUM.DATUM <'
      #9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9'      DATEADD(month, 18*12, GOST.DAT_ROJSTVA)'
      
        '                                                                ' +
        '     then'
      
        '                                                                ' +
        '         1'
      
        '                                                                ' +
        '     else'
      
        '                                                                ' +
        '         0'
      
        '                                                                ' +
        ' end end)'
      
        '                                                             as ' +
        'OTROK_NOCITEV,'
      '                                                         SUM ('
      
        '                                                             cas' +
        'e when DATUM.DATUM = PRIJAVA.DAT_ODH then 0 else'
      
        '                                                                ' +
        ' case'
      
        '                                                                ' +
        '     when DAY(DATUM.DATUM)*100+ MONTH(DATUM.DATUM) = DAY(GOST.DA' +
        'T_ROJSTVA)*100+ MONTH(GOST.DAT_ROJSTVA)'
      
        '                                                                ' +
        '     then'
      
        '                                                                ' +
        '         1'
      
        '                                                                ' +
        '     else'
      
        '                                                                ' +
        '         0'
      
        '                                                                ' +
        ' end end)'
      
        '                                                             as ' +
        'ROJSTNI_DAN,'
      '                                                         SUM ('
      
        '                                                             cas' +
        'e when DATUM.DATUM = cast(PRIJAVA.DAT_PRI as date) then 1 else 0' +
        ' end'
      '                                                             )'
      
        '                                                             as ' +
        'PRIH_OSEB,'
      '                                                         SUM ('
      
        '                                                             cas' +
        'e when DATUM.DATUM = PRIJAVA.DAT_ODH then 1 else 0 end'
      '                                                             )'
      
        '                                                             as ' +
        'ODH_OSEB,'
      '                                                         COUNT ('
      
        '                                                             dis' +
        'tinct'
      
        '                                                                ' +
        ' case when DATUM.DATUM = PRIJAVA.DAT_ODH then null else PREMESTI' +
        'TEV.PROSTOR_ID end'
      
        '                                                                ' +
        ' )'
      
        '                                                             as ' +
        'ST_SOB,'
      '                                                         COUNT ('
      
        '                                                             dis' +
        'tinct'
      
        '                                                                ' +
        ' case when DATUM.DATUM = cast(PRIJAVA.DAT_PRI as date) then PREM' +
        'ESTITEV.PROSTOR_ID else null end'
      
        '                                                                ' +
        ' )'
      
        '                                                             as ' +
        'PRIH_SOB,'
      '                                                         COUNT ('
      
        '                                                             dis' +
        'tinct'
      
        '                                                                ' +
        ' case when DATUM.DATUM = PRIJAVA.DAT_ODH then PREMESTITEV.PROSTO' +
        'R_ID else null end'
      
        '                                                                ' +
        ' )'
      
        '                                                             as ' +
        'ODH_SOB,'
      '                                                         0.0'
      
        '                                                             as ' +
        'KOLICINA,'
      '                                                         0.0'
      
        '                                                             as ' +
        'STORITVE,'
      '                                                         0.0'
      
        '                                                             as ' +
        'POPUST,'
      '                                                         0.0'
      
        '                                                             as ' +
        'PROMET,'
      '                                                         0.0'
      
        '                                                             as ' +
        'OSNOVA,'
      '                                                         0.0'
      
        '                                                             as ' +
        'DAVEK'
      '                                                    from DATUM'
      
        '                                                         join PR' +
        'EMESTITEV on  (DATUM.DATUM between cast(PREMESTITEV.DAT_ZAC as d' +
        'ate) and PREMESTITEV.DAT_KON)'
      
        '                                                                ' +
        '         and not (    PREMESTITEV.STATUS =  '#39'N'#39' and DATUM.DATUM ' +
        '= PREMESTITEV.DAT_KON)'
      
        '                                                                ' +
        '         and PREMESTITEV.PRIJAVLJEN in ('#39'N'#39', '#39'D'#39')'
      
        '                                                                ' +
        '         and PREMESTITEV.VRSTA_PROSTORA = 0'
      
        '                                                                ' +
        '         and PREMESTITEV.VRSTA_STORITVE = 3'
      
        '                                                         join PR' +
        'IJAVA on PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID'
      
        '                                                         left ou' +
        'ter join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '                                                         join TI' +
        'P_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PREMESTITEV.TIP_PROSTO' +
        'R_ID'
      
        '                                                         join VR' +
        'STA_STORITVE on VRSTA_STORITVE.VRSTA_STORITVE = PREMESTITEV.VRST' +
        'A_STORITVE'
      
        '                                                         join ST' +
        'ORITEV on STORITEV.VRSTA_STORITVE = PREMESTITEV.VRSTA_STORITVE'
      
        '                                                                ' +
        '      and STORITEV.STORITEV_ID = PREMESTITEV.STORITEV_ID'
      
        '                                                         left ou' +
        'ter join STORITEV_KRITERIJ on STORITEV_KRITERIJ.KRITERIJ_ID = ST' +
        'ORITEV.KRITERIJ_ID_1'
      
        '                                                                ' +
        '                          and coalesce (STORITEV_KRITERIJ.SKUPIN' +
        'A_ID, 1) =  1'
      
        '                                                                ' +
        '                          and (coalesce (STORITEV_KRITERIJ.OBRAT' +
        '_ID, 0) = 0 or STORITEV_KRITERIJ.OBRAT_ID =  PREMESTITEV.OBRAT_I' +
        'D)'
      
        '                                                         left ou' +
        'ter join VRSTA_CENIKA on VRSTA_CENIKA.CENIK_ID = case when PREME' +
        'STITEV.POGODBA_ID < 999000 then 999000 else PREMESTITEV.POGODBA_' +
        'ID end'
      
        '                                                                ' +
        '                     and coalesce (VRSTA_CENIKA.REC_ZDR, 1) = 1'
      
        '                                                         join TA' +
        'RIFA on TARIFA.TARIFA_ID = STORITEV.TARIFA_ID'
      
        '                                                   where DATUM.D' +
        'ATUM < cast(GETDATE() as date)'
      
        '                                                group by TIP_PRO' +
        'STOR.KATEGORIJA_ID,'
      
        '                                                         PREMEST' +
        'ITEV.OBRAT_ID,'
      
        '                                                         case wh' +
        'en coalesce (STORITEV_KRITERIJ.STR_MESTO_ID,0) = 0 then PREMESTI' +
        'TEV.OSEBA_ID else STORITEV_KRITERIJ.STR_MESTO_ID end,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.KONTO_ID,'
      
        '                                                         DATUM.D' +
        'ATUM,'
      
        '                                                         PRIJAVA' +
        '.TIP_GOST_ID,'
      
        '                                                         PRIJAVA' +
        '.TIP_PROGRAM_ID,'
      
        '                                                         PRIJAVA' +
        '.TIP_PK_ID,'
      
        '                                                         coalesc' +
        'e (PRIJAVA.SKUPINA_ID,'
      
        '                                                              0)' +
        ','
      
        '                                                         GOST.DR' +
        'ZAVA_ID,'
      
        '                                                         VRSTA_C' +
        'ENIKA.CENIK_ID,'
      
        '                                                         VRSTA_C' +
        'ENIKA.NAZIV,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.KRITERIJ_ID,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.NAZIV,'
      
        '                                                         PREMEST' +
        'ITEV.VRSTA_STORITVE,'
      
        '                                                         VRSTA_S' +
        'TORITVE.NAZIV,'
      
        '                                                         PREMEST' +
        'ITEV.STORITEV_ID,'
      
        '                                                         STORITE' +
        'V.NAZIV,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.PROMET_DA_NE,'
      
        '                                                         STORITE' +
        'V_KRITERIJ.REALIZACIJA,'
      
        '                                                         TARIFA.' +
        'DAVEK_PROC,'
      
        '                                                         PREMEST' +
        'ITEV.PROSTOR_ID'
      '                                                         ) P) P'
      '                              group by KATEGORIJA_ID,'
      '                                       OBRAT_ID,'
      '                                       STR_MESTO_ID,'
      '                                       KONTO_ID,'
      '                                       DATUM,'
      '                                       TIP_GOST_ID,'
      '                                       TIP_PROGRAM_ID,'
      '                                       TIP_PK_ID,'
      '                                       SKUPINA_ID,'
      '                                       GOSTI,'
      '                                       DRZAVA_ID,'
      '                                       ID_CENIK,'
      '                                       NAZIV_CENIKA,'
      '                                       KRITERIJ_ID,'
      '                                       KRITERIJ_NAZIV,'
      '                                       VRSTA_STORITVE,'
      '                                       VRSTA_STORITVE_NAZIV,'
      '                                       STORITEV_ID,'
      '                                       STORITEV_NAZIV,'
      '                                       PROMET_DA_NE,'
      '                                       REALIZACIJA,'
      '                                       DAVEK_PROC) A'
      '                    group by KATEGORIJA_ID,'
      '                             OBRAT_ID,'
      '                             STR_MESTO_ID,'
      '                             KONTO_ID,'
      '                             DATUM,'
      '                             TIP_GOST_ID,'
      '                             TIP_PROGRAM_ID,'
      '                             TIP_PK_ID,'
      '                             SKUPINA_ID,'
      '                             GOSTI,'
      '                             DRZAVA_ID,'
      '                             ID_CENIK,'
      '                             NAZIV_CENIKA,'
      '                             KRITERIJ_ID,'
      '                             KRITERIJ_NAZIV,'
      '                             VRSTA_STORITVE,'
      '                             VRSTA_STORITVE_NAZIV,'
      '                             STORITEV_ID,'
      '                             STORITEV_NAZIV,'
      '                             PROMET_DA_NE,'
      '                             REALIZACIJA,'
      '                             DAVEK_PROC'
      '                      having    SUM (ST_NOCITEV) <> 0'
      '                             or SUM (OTROK_NOCITEV) <> 0'
      '                             or SUM (ROJSTNI_DAN) <> 0'
      '                             or SUM (ST_SOB) <> 0'
      '                             or SUM (PRIH_OSEB) <> 0'
      '                             or SUM (ODH_OSEB) <> 0'
      '                             or SUM (PRIH_SOB) <> 0'
      '                             or SUM (ODH_SOB) <> 0'
      '                             or SUM (KOLICINA) <> 0'
      '                             or SUM (ZNESEK) <> 0'
      '                             or SUM (POPUST) <> 0) S ) A'
      
        '           left outer join KATEGORIJA on KATEGORIJA.KATEGORIJA_I' +
        'D = A.KATEGORIJA_ID'
      '           join STR_MESTO on STR_MESTO.STR_MESTO_ID = A.OBRAT_ID'
      
        '           left outer join TIP_GOST on TIP_GOST.TIP_GOST_ID = A.' +
        'TIP_GOST_ID'
      
        '           left outer join TIP_PROGRAM on TIP_PROGRAM.TIP_PROGRA' +
        'M_ID = A.TIP_PROGRAM_ID'
      
        '           left outer join TIP_PRODKANAL on TIP_PRODKANAL.TIP_PK' +
        '_ID = A.TIP_PK_ID'
      
        '           left outer join PARTNER on PARTNER.PARTNER_ID = A.SKU' +
        'PINA_ID'
      
        '           left outer join DRZAVA on DRZAVA.DRZAVA_ID = A.DRZAVA' +
        '_ID'
      
        '           left outer join REGIJA on REGIJA.REGIJA_ID = DRZAVA.R' +
        'EGIJA_ID'
      '     where A.REALIZACIJA = 1'
      
        '       and A.DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1, 1) and' +
        ' :Dan'
      '),'
      'KAP as'
      '('
      'select P.OBRAT_ID, I.DATUM,'
      '       P.KAPACITETA as KAPACITETA,'
      '       I.KAPACITETA_DAN,'
      '       P.KAPACITETA -I.KAPACITETA_DAN as NEUPORABNE'
      'from'
      '(select OBRAT_ID, count(PROSTOR_ID) KAPACITETA'
      '   from PROSTOR'
      '  where VRSTA_PROSTORA=0'
      ' group by OBRAT_ID) P,'
      '(select OBRAT_ID, DATUM, sum(KAPACITETA) KAPACITETA_DAN'
      '   from INVERTI'
      '  where INVERTI.PROSTOR_ID = 0'
      ' group by OBRAT_ID, DATUM) I'
      'where P.OBRAT_ID = I.OBRAT_ID'
      '  and (I.OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and P.OBRAT_ID not in (0)'
      '  and I.DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1, 1) and :Dan'
      '),'
      'NAP as'
      '('
      'select OBRAT_ID,'
      '       DATUM,'
      '       TIP_GOST_ID, TIP_GOST_NAZIV,'
      '       sum(ST_SOB) as ST_SOB,'
      '       sum(PRIH_SOB) as PRIH_SOB,'
      '       sum(ODH_SOB) as ODH_SOB,'
      
        '       sum(case when TIP_PK_ID=999 then ST_SOB else 0 end) as CO' +
        'MP,'
      
        '       sum(case when TIP_GOST_ID=999 then ST_SOB else 0 end) as ' +
        'HOUSE_USE,'
      
        '       sum(case when TIP_GOST_ID=11 then ST_SOB else 0 end) as S' +
        'T_SOB_IND,'
      
        '       sum(case when TIP_PK_ID=17 then PRIH_SOB else 0 end) as P' +
        'RIH_SOB_WALK_IN,'
      
        '       sum(case when TIP_PK_ID=17 then PRIH_OSEB else 0 end) as ' +
        'PRIH_OSEB_WALK_IN,'
      '       sum(ST_NOCITEV) as ST_NOCITEV,'
      '       sum(OTROK_NOCITEV) as OTROK_NOCITEV,'
      '       sum(ROJSTNI_DAN) as ROJSTNI_DAN,'
      '       sum(PRIH_OSEB) as PRIH_OSEB,'
      '       sum(ODH_OSEB) as ODH_OSEB,'
      '       sum(OSNOVA) as NETO_PROMET'
      'from HIS_REALIZACIJA'
      'where (OBRAT_ID = :Obrat OR :Obrat = 0)'
      '  and OBRAT_ID not in (0)'
      '  and DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1, 1) and :Dan'
      'group by OBRAT_ID,'
      '         DATUM, TIP_GOST_ID, TIP_GOST_NAZIV'
      ')'
      'select 1.0 as ID,'
      '       '#39'Total Rooms in Hotel'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then KAPACITETA else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then KAPACITETA else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAPACITETA else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'PACITETA else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAPACITETA e' +
        'lse 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 2.0 as ID,'
      '       '#39'Rooms Occupied'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB else ' +
        '0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 3.0 as ID,'
      '       '#39'Total Rooms in Hotel minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then KAPACITETA_DAN else 0 end' +
        ') as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then KAPACITETA_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then KAPACITETA_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAPACITETA_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'PACITETA_DAN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAPACITETA_D' +
        'AN else 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 4.0 as ID,'
      '       '#39'Available Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA - coal' +
        'esce(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA - coalesce(NAP.ST_' +
        'SOB,0) else 0 end) as MESEC,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' 1, 1) and :Dan then KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) els' +
        'e 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) else 0 end) ' +
        'as DAN_LANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA - coalesce(NAP.ST_SOB,0) else 0 end) as MESEC_L' +
        'ANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAP.KAPA' +
        'CITETA - coalesce(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 5.0 as ID,'
      '       '#39'Available Rooms minus OOO Rooms'#39' as OPIS,'
      
        '       sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_DAN - ' +
        'coalesce(NAP.ST_SOB,0) else 0 end) as DAN,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN - coalesce(NAP' +
        '.ST_SOB,0) else 0 end) as MESEC,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan),' +
        ' 1, 1) and :Dan then KAP.KAPACITETA_DAN - coalesce(NAP.ST_SOB,0)' +
        ' else 0 end) as LETO,'
      
        '       sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan) as' +
        ' date) then KAP.KAPACITETA_DAN - NAP.ST_SOB else 0 end) as DAN_L' +
        'ANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) the' +
        'n KAP.KAPACITETA_DAN - coalesce(NAP.ST_SOB,0) else 0 end) as MES' +
        'EC_LANI,'
      
        '       sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Dan)-' +
        '1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KAP.KAPA' +
        'CITETA_DAN - coalesce(NAP.ST_SOB,0) else 0 end) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 6.0 as ID,'
      '       '#39'Complimentary Rooms'#39' as OPIS,'
      '       sum(case when DATUM = :Dan then COMP else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then CO' +
        'MP else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then COMP else 0 ' +
        'end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 7.0 as ID,'
      '       '#39'House Use Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then HOUSE_USE else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then HOUSE_USE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then HO' +
        'USE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then HOUSE_USE el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 8.0 as ID,'
      '       '#39'Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP - HOUSE_USE' +
        ' else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end)' +
        ' as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP - HOUSE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - COM' +
        'P - HOUSE_USE else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 9.0 as ID,'
      '       '#39'Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE else 0' +
        ' end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) as MES' +
        'EC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - HOUSE_USE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - HOUSE_USE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - HOUSE_USE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - HOU' +
        'SE_USE else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 10.0 as ID,'
      '       '#39'Rooms Occupied minus Comp'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB - COMP else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB - COMP else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB - COMP else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB - COMP else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB - COM' +
        'P else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 12.0 as ID,'
      '       '#39'OOO Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NEUPORABNE else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NEUPORABNE else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NEUPORABNE else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NEUPORABNE else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'UPORABNE else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NEUPORABNE e' +
        'lse 0 end) as LETO_LANI'
      'from KAP'
      'union all'
      'select 14.0 as ID,'
      '       '#39'In-Hous FDults'#39' as OPIS,  --  - otroci'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV-OTROK_NOCITEV ' +
        'else 0 end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV-OTROK_NOCITEV else 0 end) ' +
        'as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV-OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV-OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV-OTROK_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV-O' +
        'TROK_NOCITEV else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 15.0 as ID,'
      '       '#39'In-Hous Children'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then OTROK_NOCITEV else 0 end)' +
        ' as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then OTROK_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then OTROK_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then OTROK_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OT' +
        'ROK_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OTROK_NOCITE' +
        'V else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 16.0 as ID,'
      '       '#39'Total In-Hous Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV e' +
        'lse 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 17.0 as ID,'
      '       TIP_GOST_NAZIV + '#39' - Persons In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_NOCITEV else 0 end) as' +
        ' DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_NOCITEV else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_NOCITEV else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_NOCITEV else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOCITEV e' +
        'lse 0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 18.0 as ID,'
      '       TIP_GOST_NAZIV + '#39' - Rooms In-House'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ST_SOB else 0 end) as DAN' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ST_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ST_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ST_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST' +
        '_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB else ' +
        '0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV'
      'union all'
      'select 19.0 as ID,'
      '       '#39'Birthdays In-Hous'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ROJSTNI_DAN else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ROJSTNI_DAN else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ROJSTNI_DAN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ROJSTNI_DAN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then RO' +
        'JSTNI_DAN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ROJSTNI_DAN ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 20.0 as ID,'
      '       '#39'% Rooms Occupied'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else 0 ' +
        'end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA el' +
        'se 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=' +
        '0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end,2) as ' +
        'LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 ' +
        'else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 21.0 as ID,'
      '       '#39'% Rooms Occupied minus Comp and House Use'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA el' +
        'se 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HO' +
        'USE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=' +
        '0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE el' +
        'se 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end,2) as ' +
        'LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 ' +
        'else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 22.0 as ID,'
      '       '#39'% Rooms Occupied minus Comp, House Use and OOO'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP - NAP.HOUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DA' +
        'N else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HO' +
        'USE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE el' +
        'se 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end,2)' +
        ' as LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 the' +
        'n 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end)' +
        ' * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end,2) as DAN_L' +
        'ANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 23.0 as ID,'
      '       '#39'% Rooms minus Comp'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA el' +
        'se 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 e' +
        'nd) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=' +
        '0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 ' +
        '/'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end,2) as ' +
        'LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 ' +
        'else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 24.0 as ID,'
      '       '#39'% Rooms Occupied minus House Use'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.H' +
        'OUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA ' +
        'else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA el' +
        'se 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE els' +
        'e 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA else 0 end) ' +
        'end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end)=' +
        '0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) *' +
        ' 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA else 0 end) end,2) as ' +
        'LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA else 0 end)=0 then 0 ' +
        'else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 25.0 as ID,'
      '       '#39'% Rooms Occupied minus Comp and OOO'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.C' +
        'OMP else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DA' +
        'N else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 e' +
        'nd) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.COMP else 0 end) * 100 ' +
        '/'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end,2)' +
        ' as LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 the' +
        'n 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end,2) as DAN_L' +
        'ANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.COMP else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      
        '                                  and KAP.OBRAT_ID = NAP.OBRAT_I' +
        'D'
      'union all'
      'select 26.0 as ID,'
      '       '#39'% Rooms Occupied minus House Use and OOO'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB - NAP.H' +
        'OUSE_USE else 0 end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DA' +
        'N else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE els' +
        'e 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) *' +
        ' 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end,2)' +
        ' as LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 the' +
        'n 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end,2) as DAN_L' +
        'ANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB - NAP.HOUSE_USE else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on  KAP.DATUM = NAP.DATUM'
      
        '                                   and KAP.OBRAT_ID = NAP.OBRAT_' +
        'ID'
      'union all'
      'select 27.0 as ID,'
      '       '#39'% Rooms Occupied minus OOO'#39' as OPIS,'
      
        '       Round(case when sum(case when KAP.DATUM = :Dan then KAP.K' +
        'APACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM = :Dan then NAP.ST_SOB else 0 ' +
        'end)  * 100 /'
      
        '             sum(case when KAP.DATUM = :Dan then KAP.KAPACITETA_' +
        'DAN else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DA' +
        'N else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), MONTH(:Dan), 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), MONTH(:Dan), 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd) end,2) as MESEC,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 e' +
        'nd)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n), 1, 1) and :Dan then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan), 1, 1) and :Dan then KAP.KAPACITETA_DAN else 0 end) end,2)' +
        ' as LETO,'
      
        '       Round(case when sum(case when KAP.DATUM = cast(DATEADD(YE' +
        'AR, -1, :Dan) as date) then KAP.KAPACITETA_DAN else 0 end)=0 the' +
        'n 0 else'
      
        #9'         sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :Dan)' +
        ' as date) then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM = cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end) end,2) as DAN_L' +
        'ANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :D' +
        'an) as date) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) ' +
        'then NAP.ST_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when KAP.DATUM between DATEFROMP' +
        'ARTS(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then KAP.KAPACITETA_DAN else 0 end)=0 then 0 else'
      
        #9'         sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(:Da' +
        'n)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NAP.S' +
        'T_SOB else 0 end) * 100 /'
      
        '             sum(case when KAP.DATUM between DATEFROMPARTS(YEAR(' +
        ':Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then KA' +
        'P.KAPACITETA_DAN else 0 end) end,2) as LETO_LANI'
      'from KAP'
      '     left outer join'
      '     (select OBRAT_ID, DATUM,'
      '             sum(ST_SOB) as ST_SOB,'
      '             sum(COMP) as COMP,'
      '             sum(HOUSE_USE) as HOUSE_USE'
      '      from NAP'
      '      group by OBRAT_ID,DATUM) NAP on KAP.DATUM = NAP.DATUM'
      #9'                              and KAP.OBRAT_ID = NAP.OBRAT_ID'
      'union all'
      'select 28.0 as ID,'
      '       '#39'Arrival Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_SOB els' +
        'e 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 29.0 as ID,'
      '       '#39'Arrival Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB else 0 end) as ' +
        'DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_OSEB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_OSEB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_OSEB el' +
        'se 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 32.0 as ID,'
      '       '#39'Walk-in Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_SOB_WALK_IN else 0 e' +
        'nd) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_SOB_WALK_IN else 0 end) as MESEC' +
        ','
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_SOB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_SOB_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_SOB_WALK_IN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_SOB_WAL' +
        'K_IN else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 33.0 as ID,'
      '       '#39'Walk-in Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then PRIH_OSEB_WALK_IN else 0 ' +
        'end) as DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then PRIH_OSEB_WALK_IN else 0 end) as MESE' +
        'C,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then PRIH_OSEB_WALK_IN else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then PRIH_OSEB_WALK_IN else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PR' +
        'IH_OSEB_WALK_IN else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then PRIH_OSEB_WA' +
        'LK_IN else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 36.0 as ID,'
      '       '#39'Departure Rooms'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_SOB else 0 end) as DA' +
        'N,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ODH_SOB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ODH_SOB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ODH_SOB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OD' +
        'H_SOB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ODH_SOB else' +
        ' 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 37.0 as ID,'
      '       '#39'Departure Persons'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then ODH_OSEB else 0 end) as D' +
        'AN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then ODH_OSEB else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then ODH_OSEB else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then ODH_OSEB else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then OD' +
        'H_OSEB else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ODH_OSEB els' +
        'e 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 101.0 as ID,'
      '       '#39'FDR'#39' as OPIS,'
      
        '       Round(case when sum(case when DATUM = :Dan then ST_SOB el' +
        'se 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end)  /'
      
        '             sum(case when DATUM = :Dan then ST_SOB else 0 end) ' +
        'end,2) as DAN,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then ST_SOB else 0 end)=0 ' +
        'then 0 else'
      
        '         sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), M' +
        'ONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB else 0 end) end,2) as ME' +
        'SEC,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), 1, 1) and :Dan then ST_SOB else 0 end)=0 then 0 els' +
        'e'
      
        '         sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1' +
        ', 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB else 0 end) end,2) as LETO,'
      
        '       Round(case when sum(case when DATUM = cast(DATEADD(YEAR, ' +
        '-1, :Dan) as date) then ST_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' else 0 end) end,2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 102.0 as ID,'
      '       '#39'FDR minus Comp'#39' as OPIS,'
      
        '       Round(case when sum(case when DATUM = :Dan then ST_SOB - ' +
        'COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP else ' +
        '0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 ' +
        'end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP else 0 end) end,2' +
        ') as MESEC,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), 1, 1) and :Dan then ST_SOB - COMP else 0 end)=0 the' +
        'n 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - COMP else 0 end) end,2) as LETO,'
      
        '       Round(case when sum(case when DATUM = cast(DATEADD(YEAR, ' +
        '-1, :Dan) as date) then ST_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - COMP else 0 end) end,2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 103.0 as ID,'
      '       '#39'FDR minus House'#39' as OPIS,'
      
        '       Round(case when sum(case when DATUM = :Dan then ST_SOB - ' +
        'HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - HOUSE_USE ' +
        'else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE el' +
        'se 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) ' +
        'end,2) as MESEC,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), 1, 1) and :Dan then ST_SOB - HOUSE_USE else 0 end)=' +
        '0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - HOUSE_USE else 0 end) end,2) as ' +
        'LETO,'
      
        '       Round(case when sum(case when DATUM = cast(DATEADD(YEAR, ' +
        '-1, :Dan) as date) then ST_SOB - HOUSE_USE else 0 end)=0 then 0 ' +
        'else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - HOUSE_USE else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - HOUSE_USE else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - HOUSE_USE else 0 end) end,2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 104.0 as ID,'
      '       '#39'FDR minus Comp and House'#39' as OPIS,'
      
        '       Round(case when sum(case when DATUM = :Dan then ST_SOB - ' +
        'COMP - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_SOB - COMP - HOU' +
        'SE_USE else 0 end) end,2) as DAN,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE' +
        '_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_SOB - COMP - HOUSE_USE else ' +
        '0 end) end,2) as MESEC,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), 1, 1) and :Dan then ST_SOB - COMP - HOUSE_USE else ' +
        '0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_SOB - COMP - HOUSE_USE else 0 end) end' +
        ',2) as LETO,'
      
        '       Round(case when sum(case when DATUM = cast(DATEADD(YEAR, ' +
        '-1, :Dan) as date) then ST_SOB - COMP - HOUSE_USE else 0 end)=0 ' +
        'then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP - HOUSE_USE else 0 end) end,2) as DA' +
        'N_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_SOB - COMP - HOUSE_USE else 0 end)=0 then 0 els' +
        'e'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP - HOUSE_USE else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_SOB - COMP - HOUSE_USE else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_SOB' +
        ' - COMP - HOUSE_USE else 0 end) end,2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 105.0 as ID,'
      '       '#39'Average Person Rate'#39' as OPIS,'
      
        '       Round(case when sum(case when DATUM = :Dan then ST_NOCITE' +
        'V else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = :Dan then NETO_PROMET else 0 ' +
        'end) /'
      
        '             sum(case when DATUM = :Dan then ST_NOCITEV else 0 e' +
        'nd) end,2) as DAN,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), MONTH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end' +
        ')=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), MONTH(:Dan), 1) and :Dan then ST_NOCITEV else 0 end) end,2) a' +
        's MESEC,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan), 1, 1) and :Dan then ST_NOCITEV else 0 end)=0 then 0' +
        ' else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        '), 1, 1) and :Dan then ST_NOCITEV else 0 end) end,2) as LETO,'
      
        '       Round(case when sum(case when DATUM = cast(DATEADD(YEAR, ' +
        '-1, :Dan) as date) then ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_NOCITEV else 0 end) end,2) as DAN_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) ' +
        'as date) then ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen NETO_PROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, MONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_NOCITEV else 0 end) end,2) as MESEC_LANI,'
      
        '       Round(case when sum(case when DATUM between DATEFROMPARTS' +
        '(YEAR(:Dan)-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) t' +
        'hen ST_NOCITEV else 0 end)=0 then 0 else'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_P' +
        'ROMET else 0 end) /'
      
        '             sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan' +
        ')-1, 1, 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then ST_NOC' +
        'ITEV else 0 end) end,2) as LETO_LANI'
      'from NAP'
      'union all'
      'select 110.0 as ID,'
      '       '#39'Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NETO_PROMET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'TO_PROMET else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_PROMET ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'union all'
      'select 115.0 as ID,'
      '       TIP_GOST_NAZIV + '#39' - Room Revenue'#39' as OPIS,'
      
        '       sum(case when DATUM = :Dan then NETO_PROMET else 0 end) a' +
        's DAN,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), MON' +
        'TH(:Dan), 1) and :Dan then NETO_PROMET else 0 end) as MESEC,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan), 1, ' +
        '1) and :Dan then NETO_PROMET else 0 end) as LETO,'
      
        '       sum(case when DATUM = cast(DATEADD(YEAR, -1, :Dan) as dat' +
        'e) then NETO_PROMET else 0 end) as DAN_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, M' +
        'ONTH(:Dan), 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NE' +
        'TO_PROMET else 0 end) as MESEC_LANI,'
      
        '       sum(case when DATUM between DATEFROMPARTS(YEAR(:Dan)-1, 1' +
        ', 1) and cast(DATEADD(YEAR, -1, :Dan) as date) then NETO_PROMET ' +
        'else 0 end) as LETO_LANI'
      'from NAP'
      'group by TIP_GOST_ID,TIP_GOST_NAZIV')
    Left = 932
    Top = 108
    ParamData = <
      item
        Name = 'DAN'
        ParamType = ptInput
      end
      item
        Name = 'OBRAT'
        ParamType = ptInput
      end>
  end
end
