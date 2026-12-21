object frmPromet_tipi_gostov: TfrmPromet_tipi_gostov
  Left = 62
  Top = 7
  Caption = 'Promet'
  ClientHeight = 426
  ClientWidth = 919
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 407
    Width = 919
    Height = 19
    Panels = <>
    ExplicitTop = 406
    ExplicitWidth = 915
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 370
    Width = 919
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
      919
      37)
    object btnCancel: TBitBtn
      Left = 836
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
    object BitBtn1: TBitBtn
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
    Width = 919
    Height = 133
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 17
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 219
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 48
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label9: TLabel
      Left = 9
      Top = 105
      Width = 76
      Height = 16
      Caption = 'Oblika izpisa:'
    end
    object rgOblika: TRadioGroup
      Left = 91
      Top = 99
      Width = 314
      Height = 28
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'SINTETI'#268'NI'
        'ANALITI'#268'NI')
      TabOrder = 3
    end
    object EditDatumOd: TMaskEdit
      Left = 91
      Top = 69
      Width = 112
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
      TabOrder = 0
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 292
      Top = 69
      Width = 113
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
      OnExit = EditDatumDoExit
    end
    object EditObrat: TEdit
      Left = 91
      Top = 39
      Width = 314
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'EditObrat'
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 917
      Height = 32
      Align = alTop
      Caption = 'Promet Po Tipih Gostov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 4
      ExplicitWidth = 913
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 273
    Width = 919
    Height = 97
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 266
    ExplicitWidth = 915
    object Label2: TLabel
      Left = 152
      Top = 42
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupZnesek: TEdit
      Left = 699
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupDajatv: TEdit
      Left = 552
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupPopust: TEdit
      Left = 629
      Top = 38
      Width = 68
      Height = 24
      TabStop = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupProcent: TEdit
      Left = 776
      Top = 38
      Width = 58
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object SkupPovp: TEdit
      Left = 836
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object SkupNoci: TEdit
      Left = 264
      Top = 38
      Width = 49
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupPromH: TEdit
      Left = 322
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupPromD: TEdit
      Left = 399
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object SkupRacuni: TEdit
      Left = 214
      Top = 38
      Width = 49
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object SkupPromZ: TEdit
      Left = 475
      Top = 38
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
  end
  object grdPromet_tg: TwwDBGrid
    Left = 0
    Top = 133
    Width = 919
    Height = 140
    Selected.Strings = (
      'NAZIV'#9'26'#9'Tip gosta'#9'F'
      'OZNAKA'#9'5'#9'Dr'#382'ava'#9'F'
      'RACUNI'#9'8'#9#352't. ra'#269'.'#9'F'
      'NOCITEV'#9'8'#9'No'#269'itve'#9'F'
      'ZNESEK_H'#9'12'#9'Promet H'#9'F'
      'ZNESEK_D'#9'12'#9'Promet D'#9'F'
      'ZNESEK_T'#9'12'#9'Dajatve'#9'F'
      'POPUST'#9'11'#9'Popust'#9'F'
      'ZnesekRac'#9'12'#9'Zn. ra'#269'unov'#9'F'
      'ProcPop'#9'9'#9'% popusta'#9'F'
      'PovpProm'#9'12'#9'Povp. promet'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dsPromet_tg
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
    OnCalcCellColors = grdPromet_tgCalcCellColors
    OnEnter = grdPromet_tgEnter
    ExplicitTop = 145
    ExplicitWidth = 915
    ExplicitHeight = 121
  end
  object sqlPromet_tg: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'     '#39' as OZNAKA,TIP_GOST.NAZIV,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitev,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  11,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT,'
      
        '       '#9#9'  12,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)' +
        ') as Znesek_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      'from RACUNI,RACUN_STORITVE,PRIJAVA,TIP_GOST,GOST,DRZAVA'
      'where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      'group by TIP_GOST.NAZIV'
      'order by TIP_GOST.NAZIV'
      '')
    Left = 496
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36192d
      end>
  end
  object dsPromet_tg: TwwDataSource
    DataSet = sqlPromet
    Left = 664
    Top = 40
  end
  object sqlPromet_tg_drz: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DRZAVA.OZNAKA,TIP_GOST.NAZIV,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitev,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  11,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT,'
      
        '       '#9#9'  12,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)' +
        ') as Znesek_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      'from RACUNI,RACUN_STORITVE,PRIJAVA,TIP_GOST,GOST,DRZAVA'
      'where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      'group by DRZAVA.OZNAKA,TIP_GOST.NAZIV'
      'order by TIP_GOST.NAZIV,DRZAVA.OZNAKA'
      '')
    Left = 576
    Top = 40
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36192d
      end>
  end
  object sqlPromet_tp: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'     '#39' as OZNAKA,TIP_PROGRAM.NAZIV,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitev,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  11,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT,'
      
        '       '#9#9'  12,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)' +
        ') as Znesek_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      'from RACUNI,RACUN_STORITVE,PRIJAVA,TIP_PROGRAM,GOST,DRZAVA'
      'where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      'group by TIP_PROGRAM.NAZIV'
      'order by TIP_PROGRAM.NAZIV')
    Left = 496
    Top = 88
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36192d
      end>
  end
  object sqlPromet_tp_drz: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select DRZAVA.OZNAKA,TIP_PROGRAM.NAZIV,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitev,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '                  11,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA' +
        '_SIT,'
      
        '       '#9#9'  12,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0)' +
        ') as Znesek_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      'from RACUNI,RACUN_STORITVE,PRIJAVA,TIP_PROGRAM,GOST,DRZAVA'
      'where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      'group by DRZAVA.OZNAKA,TIP_PROGRAM.NAZIV'
      'order by TIP_PROGRAM.NAZIV,DRZAVA.OZNAKA')
    Left = 576
    Top = 88
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36192d
      end>
  end
  object sqlPromet: TFDQuery
    OnCalcFields = sqlPrometCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'     '#39' as OZNAKA,TIP_GOST.NAZIV,'
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitev,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Znesek_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Znesek_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as Z' +
        'nesek,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      'from RACUNI,RACUN_STORITVE,PRIJAVA,TIP_GOST,GOST,DRZAVA'
      'where RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.OBRAT_ID = :Obrat and'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      'group by TIP_GOST.NAZIV'
      '')
    Left = 436
    Top = 44
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        Value = 1102011
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        Value = 36161d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        Value = 36192d
      end>
    object sqlPrometNAZIV: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 26
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlPrometOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlPrometRACUNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. ra'#269'.'
      DisplayWidth = 8
      FieldName = 'RACUNI'
    end
    object sqlPrometNOCITEV: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'No'#269'itve'
      DisplayWidth = 8
      FieldName = 'NOCITEV'
    end
    object sqlPrometZNESEK_H: TFloatField
      DisplayLabel = 'Promet H'
      DisplayWidth = 12
      FieldName = 'ZNESEK_H'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometZNESEK_D: TFloatField
      DisplayLabel = 'Promet D'
      DisplayWidth = 12
      FieldName = 'ZNESEK_D'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometZNESEK_Z: TFloatField
      DisplayLabel = 'Promet Z'
      FieldName = 'ZNESEK_Z'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometZNESEK_T: TFloatField
      DisplayLabel = 'Dajatve'
      DisplayWidth = 12
      FieldName = 'ZNESEK_T'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometPOPUST: TFloatField
      DisplayLabel = 'Popust'
      DisplayWidth = 11
      FieldName = 'POPUST'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometZnesekRac: TFloatField
      DisplayLabel = 'Zn. ra'#269'unov'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'ZnesekRac'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometProcPop: TFloatField
      DisplayLabel = '% popusta'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'ProcPop'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometPovpProm: TFloatField
      DisplayLabel = 'Povp. promet'
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'PovpProm'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPrometZNESEK: TFloatField
      DisplayLabel = 'Zn. ra'#269'unov'
      DisplayWidth = 12
      FieldName = 'ZNESEK'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPrometPOPUST_R: TFloatField
      DisplayWidth = 10
      FieldName = 'POPUST_R'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
  end
end
