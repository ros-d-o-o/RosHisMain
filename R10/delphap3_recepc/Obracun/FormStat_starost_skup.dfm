object frmStat_starost_skupine: TfrmStat_starost_skupine
  Left = 33
  Top = 175
  Caption = 'Statistika po starostnih skupinah'
  ClientHeight = 426
  ClientWidth = 896
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object Label6: TLabel
    Left = 24
    Top = 112
    Width = 75
    Height = 16
    Caption = 'Od kreditorja'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 407
    Width = 896
    Height = 19
    Panels = <>
    ExplicitTop = 406
    ExplicitWidth = 892
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 370
    Width = 896
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 364
    DesignSize = (
      896
      37)
    object btnCancel: TBitBtn
      Left = 816
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
    end
    object btnTiskaj: TBitBtn
      Left = 90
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
    object BitBtn2: TBitBtn
      Left = 9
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
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 896
    Height = 101
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 9
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 176
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 40
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object EditDatumOd: TMaskEdit
      Left = 83
      Top = 69
      Width = 80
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
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 249
      Top = 69
      Width = 80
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 83
      Top = 39
      Width = 246
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Text = 'EditObrat'
    end
    object cbVsiObrati: TCheckBox
      Left = 335
      Top = 42
      Width = 74
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 894
      Height = 32
      Align = alTop
      Caption = 'Statistika po starostnih skupinah'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 890
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 292
    Width = 896
    Height = 78
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 267
    object Label2: TLabel
      Left = 134
      Top = 41
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object Label11: TLabel
      Left = 260
      Top = 13
      Width = 47
      Height = 16
      Caption = 'DOMA'#268'I'
    end
    object Label12: TLabel
      Left = 458
      Top = 13
      Width = 25
      Height = 16
      Caption = 'TUJI'
    end
    object Label13: TLabel
      Left = 640
      Top = 13
      Width = 43
      Height = 16
      Caption = 'SKUPAJ'
    end
    object SkupGosti_T: TEdit
      Left = 380
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupPrij_T: TEdit
      Left = 442
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupNoc_T: TEdit
      Left = 504
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupPrij: TEdit
      Left = 634
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object SkupNoc: TEdit
      Left = 696
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object SkupGosti: TEdit
      Left = 572
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object SkupPrij_D: TEdit
      Left = 250
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupNoc_D: TEdit
      Left = 312
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupGosti_D: TEdit
      Left = 188
      Top = 38
      Width = 60
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 101
    Width = 896
    Height = 191
    Selected.Strings = (
      'SKUPINA'#9'30'#9'Starostna skupina'#9'F'
      'GOSTOV_D'#9'10'#9'Gosti - dom.'#9'F'
      'PRIJAV_D'#9'10'#9'Prijave - dom.'#9'F'
      'NOCITEV_D'#9'10'#9'No'#269'itve - dom.'#9'F'
      'Gostov_T'#9'10'#9'Gosti - tuji'#9'F'
      'Prijav_T'#9'10'#9'Prijave - tuji'#9'F'
      'Nocitev_T'#9'10'#9'No'#269'itve - tuji'#9'F'
      'GOSTOV'#9'10'#9'Gosti'#9'F'
      'PRIJAV'#9'10'#9'Prijave'#9'F'
      'NOCITEV'#9'10'#9'No'#269'itve'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsStatSkup
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdPrij_RezCalcCellColors
    OnEnter = grdPrij_RezEnter
    ExplicitTop = 105
    ExplicitWidth = 892
    ExplicitHeight = 161
  end
  object sqlStatSkup: TFDQuery
    OnCalcFields = sqlStatSkupCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select decode(sign(Trunc((Trunc(SysDate)-GOST.DAT_ROJSTVA)/365) ' +
        '- 8), -1, '#39'Otroci do 7'#39', '
      
        #9'          decode(sign(Trunc((Trunc(SysDate)-GOST.DAT_ROJSTVA)/3' +
        '65) - 19), -1, '#39'Otroci od 7 do 18'#39', '
      
        '                  '#39'Odrasli                                 '#39')) a' +
        's Skupina,'
      '       count(PRIJAVA.PRIJAVA_ID) as Gostov,'
      '       sum(decode(GOST.DRZAVA_ID,1,1,0)) as Gostov_D,'
      
        '       sum(decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-to_date('#39'22.' +
        '07.2003'#39','#39'dd.mm.yyyy'#39')), -1, 0,'
      
        #9'              decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-to_date(' +
        #39'23.07.2003'#39','#39'dd.mm.yyyy'#39')), -1, 1, 0 )'
      #9#9#9#9'  )'
      #9#9'   ) as Prijav,'
      '       sum(decode(GOST.DRZAVA_ID,1,'
      
        #9'       decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-to_date('#39'22.07.' +
        '2003'#39','#39'dd.mm.yyyy'#39')), -1, 0,'
      
        #9'              decode(sign(Trunc(PRIJAVA.DATUM_PRIHODA)-to_date(' +
        #39'23.07.2003'#39','#39'dd.mm.yyyy'#39')), -1, 1, 0 )'
      #9#9#9#9'  )'
      #9#9'   ,0)) as Prijav_D,'
      
        '       sum(least(to_date('#39'23.07.2003'#39','#39'dd.mm.yyyy'#39'),PRIJAVA.DAT_' +
        'ODH)-'
      
        '           greatest(to_date('#39'22.07.2003'#39','#39'dd.mm.yyyy'#39'),trunc(PRI' +
        'JAVA.DAT_PRI))) as Nocitev,'
      '       sum(decode(GOST.DRZAVA_ID,1,'
      
        #9'       least(to_date('#39'23.07.2003'#39','#39'dd.mm.yyyy'#39'),PRIJAVA.DAT_ODH' +
        ')-'
      
        '           greatest(to_date('#39'22.07.2003'#39','#39'dd.mm.yyyy'#39'),trunc(PRI' +
        'JAVA.DAT_PRI)), 0)) as Nocitev_D'
      'from PRIJAVA,GOST,DRZAVA'
      'where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID'
      '  and PRIJAVA.GOST_ID=GOST.GOST_ID(+)'
      '  and PRIJAVA.PRIJAVLJEN<>'#39'S'#39
      '  and PRIJAVA.OBRAT_ID=1001011'
      '  and PRIJAVA.DAT_PRI < to_date('#39'23.07.2003'#39','#39'dd.mm.yyyy'#39')'
      '  and PRIJAVA.DAT_ODH > to_date('#39'22.07.2003'#39','#39'dd.mm.yyyy'#39')'
      
        'group by decode(sign(Trunc((Trunc(SysDate)-GOST.DAT_ROJSTVA)/365' +
        ') - 8), -1, '#39'Otroci do 7'#39','
      
        #9'          decode(sign(Trunc((Trunc(SysDate)-GOST.DAT_ROJSTVA)/3' +
        '65) - 19), -1, '#39'Otroci od 7 do 18'#39','
      '        '#9'  '#39'Odrasli                                 '#39'))')
    Left = 526
    Top = 44
    object sqlStatSkupSKUPINA: TStringField
      DisplayLabel = 'Starostna skupina'
      DisplayWidth = 30
      FieldName = 'SKUPINA'
      Size = 40
    end
    object sqlStatSkupGOSTOV_D: TFloatField
      DisplayLabel = 'Gosti - dom.'
      DisplayWidth = 10
      FieldName = 'GOSTOV_D'
    end
    object sqlStatSkupPRIJAV_D: TFloatField
      DisplayLabel = 'Prijave - dom.'
      DisplayWidth = 10
      FieldName = 'PRIJAV_D'
    end
    object sqlStatSkupNOCITEV_D: TFloatField
      DisplayLabel = 'No'#269'itve - dom.'
      DisplayWidth = 10
      FieldName = 'NOCITEV_D'
    end
    object sqlStatSkupGostov_T: TIntegerField
      DisplayLabel = 'Gosti - tuji'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Gostov_T'
      Calculated = True
    end
    object sqlStatSkupPrijav_T: TIntegerField
      DisplayLabel = 'Prijave - tuji'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Prijav_T'
      Calculated = True
    end
    object sqlStatSkupNocitev_T: TIntegerField
      DisplayLabel = 'No'#269'itve - tuji'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Nocitev_T'
      Calculated = True
    end
    object sqlStatSkupGOSTOV: TFloatField
      DisplayLabel = 'Gosti'
      DisplayWidth = 10
      FieldName = 'GOSTOV'
    end
    object sqlStatSkupPRIJAV: TFloatField
      DisplayLabel = 'Prijave'
      DisplayWidth = 10
      FieldName = 'PRIJAV'
    end
    object sqlStatSkupNOCITEV: TFloatField
      DisplayLabel = 'No'#269'itve'
      DisplayWidth = 10
      FieldName = 'NOCITEV'
    end
  end
  object dsStatSkup: TwwDataSource
    DataSet = sqlStatSkup
    Left = 602
    Top = 42
  end
  object sqlSS_MS: TFDQuery
    OnCalcFields = sqlStatSkupCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select STAROST_SKUPINE.NAZIV,'
      '      CAST(COUNT(PRIJAVA.PRIJAVA_ID) AS FLOAT ) as Gostov,'
      
        '      sum(CASE GOST.DRZAVA_ID WHEN 1  THEN 1  ELSE 0 END ) as Go' +
        'stov_D,'
      
        '      sum(CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FL' +
        'OAT),0,1) AS int) - cast(CONVERT(datetime,'#39'01.01.2003'#39',104) as i' +
        'nt) )'
      '  '#9#9'WHEN  -1'
      #9#9'THEN  0'
      
        #9#9'ELSE CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT' +
        '),0,1) AS int) - cast(CONVERT(datetime,'#39'01.01.2004'#39',104) as int)' +
        ' )'
      #9#9'     WHEN  -1  THEN  1'
      #9#9'     ELSE  0'
      #9#9'     END'
      '                END)  as Prijav,'
      '      sum( case gost.drzava_id'
      #9#9'when 1'
      
        #9#9'then CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS FLOAT' +
        '),0,1) AS int) - cast(CONVERT(datetime,'#39'01.01.2003'#39',104) as int)' +
        ' )'
      '  '#9#9'     WHEN  -1'
      #9#9'     THEN  0'
      
        #9#9'     ELSE CASE sign( CAST(ROUND(CAST(PRIJAVA.DATUM_PRIHODA AS ' +
        'FLOAT),0,1) AS int) - cast(CONVERT(datetime,'#39'01.01.2004'#39',104) as' +
        ' int) )'
      #9#9'      '#9'  WHEN  -1  THEN  1'
      #9#9'     '#9'  ELSE  0'
      '             '#9#9'  END'
      #9#9'     end'
      '                end) as Prijav_d,'
      
        '      sum ((case sign( cast(CONVERT(datetime,'#39'01.01.2004'#39',104) a' +
        's int) - CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int))'
      #9'        when -1'
      #9#9'then cast(CONVERT(datetime,'#39'01.01.2004'#39',104) as int)'
      #9#9'else CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int)'
      '             end) -'
      
        '            (case sign( cast(CONVERT(datetime,'#39'01.01.2003'#39',104) ' +
        'as int) - CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)' +
        ')'
      #9#9'when 1'
      #9#9'then cast(CONVERT(datetime,'#39'01.01.2003'#39',104) as int)'
      #9#9'else CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)'
      #9'     end)) as Nocitev,'
      '      sum(case gost.drzava_id when 1 then'
      
        #9'    (case sign( cast(CONVERT(datetime,'#39'01.01.2004'#39',104) as int)' +
        ' - CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int))'
      #9'        when -1'
      #9#9'then cast(CONVERT(datetime,'#39'01.01.2004'#39',104) as int)'
      #9#9'else CAST(ROUND(CAST(PRIJAVA.DAT_ODH AS FLOAT),0,1) AS int)'
      '             end) -'
      
        '            (case sign( cast(CONVERT(datetime,'#39'01.01.2003'#39',104) ' +
        'as int) - CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)' +
        ')'
      #9#9'when 1'
      #9#9'then cast(CONVERT(datetime,'#39'01.01.2003'#39',104) as int)'
      #9#9'else CAST(ROUND(CAST(PRIJAVA.DAT_PRI AS FLOAT),0,1) AS int)'
      #9'     end)'
      #9'end) as Nocitev_d'
      
        'from prijava left outer join gost on prijava.gost_id = gost.gost' +
        '_id, drzava, starost_skupine'
      
        'where gost.drzava_id = drzava.drzava_id and prijava.prijavljen<>' +
        #39'S'#39
      #9'and PRIJAVA.OBRAT_ID=1001011'
      #9'and PRIJAVA.DAT_PRI < CONVERT(datetime,'#39'01.01.2004'#39',104)'
      #9'and PRIJAVA.DAT_ODH > CONVERT(datetime,'#39'01.01.2003'#39',104)'
      
        #9'and cast((round(cast(CURRENT_TIMESTAMP as float),0,1)-cast(GOST' +
        '.DAT_ROJSTVA as int))/365 as int)'
      #9#9'BETWEEN STAROST_SKUPINE.LETO_OD AND STAROST_SKUPINE.LETO_DO'
      'group by STAROST_SKUPINE.NAZIV')
    Left = 674
    Top = 42
  end
  object sqlSS_rez: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select decode(STATUS,'#39'U'#39', '#39'Rezerv. - Ponudbe'#39','
      '                     '#39'V'#39', '#39'Rezerv. - Ponudbe'#39','
      '                     '#39'W'#39', '#39'Rezerv. - Ponudbe'#39','
      '                     '#39'I'#39', '#39'Rezerv. - Ponudbe'#39','
      '                     '#39'O'#39', '#39'Rezerv. - Ponudbe'#39','
      '                     '#39'N'#39', '#39'Rezerv. - Nepotrjene'#39','
      '                     '#39'Rezerv. - Potrjene'#39') || '#39' - '#39' ||'
      #9'   decode(O_O, 1, '#39'otroci'#39', '#39'odrasli'#39') as SKUPINA,'
      #9'   sum(OSEB) as GOSTOV,'
      #9'   sum(decode(D_T, 1,OSEB, 0)) as GOSTOV_D,'
      #9'   sum(OSEB) as PRIJAV,'
      #9'   sum(decode(D_T, 1,OSEB, 0)) as PRIJAV_D,'
      #9'   sum(OSEB*DNI) as NOCITEV,'
      #9'   sum(decode(D_T, 1,OSEB*DNI, 0)) as NOCITEV_D'
      'from ('
      'select REZERVACIJA.STATUS, 0 as O_O,'
      
        '       decode(REZERV_DOLOCILA.DRZAVA_ID, :Dom_Drzava, 1, 0) as D' +
        '_T,'
      '       least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '       greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC) as Dni,'
      #9'   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '                 (nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK' +
        '_2,0)) -'
      '                 REZERV_DOLOCILA.KORISTI_OSEB),'
      '                  -1,0,'
      '                 REZERV_DOLOCILA.KOLIKO_OSEB -'
      
        '                 (nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK' +
        '_2,0)) -'
      '                 REZERV_DOLOCILA.KORISTI_OSEB) as Oseb'
      'from REZERV_DOLOCILA, REZERVACIJA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      'union all'
      'select REZERVACIJA.STATUS, 1 as O_O,'
      
        '       decode(REZERV_DOLOCILA.DRZAVA_ID, :Dom_Drzava, 1, 0) as D' +
        '_T,'
      '       least(:DoDatum,REZERV_DOLOCILA.DATUM_KON)-'
      '       greatest(:OdDatum,REZERV_DOLOCILA.DATUM_ZAC) as Dni,'
      
        #9'   decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORI' +
        'STI_OSEB),'
      '                  -1,0,'
      
        '                  nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK' +
        '_2,0)) as Oseb'
      'from REZERV_DOLOCILA, REZERVACIJA'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      
        '      nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0) + nvl(REZERV_DOLOCILA.' +
        'KOLIKO_OTROK_1,0) + nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0) <> 0 a' +
        'nd'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON > :OdDatum and'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatumR and'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      ')'
      'group by decode(STATUS,'#39'U'#39', '#39'Rezerv. - Ponudbe'#39','
      '                       '#39'V'#39', '#39'Rezerv. - Ponudbe'#39','
      '                       '#39'W'#39', '#39'Rezerv. - Ponudbe'#39','
      '                       '#39'I'#39', '#39'Rezerv. - Ponudbe'#39','
      '                       '#39'O'#39', '#39'Rezerv. - Ponudbe'#39','
      '                       '#39'N'#39', '#39'Rezerv. - Nepotrjene'#39','
      '                       '#39'Rezerv. - Potrjene'#39') || '#39' - '#39' ||'
      #9' decode(O_O, 1, '#39'otroci'#39', '#39'odrasli'#39')'
      '')
    Left = 750
    Top = 44
    ParamData = <
      item
        Name = 'Dom_Drzava'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoDatumR'
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
end
