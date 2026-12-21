object frmPromet_TG_TP: TfrmPromet_TG_TP
  Left = 4
  Top = 97
  Caption = 'Promet'
  ClientHeight = 441
  ClientWidth = 1077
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
    Top = 422
    Width = 1077
    Height = 19
    Panels = <>
    ExplicitTop = 421
    ExplicitWidth = 1073
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 385
    Width = 1077
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 379
    DesignSize = (
      1077
      37)
    object btnCancel: TBitBtn
      Left = 997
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
      Left = 87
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
      Left = 6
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
    Width = 1077
    Height = 137
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label4: TLabel
      Left = 2
      Top = 72
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 188
      Top = 72
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label3: TLabel
      Left = 33
      Top = 42
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label7: TLabel
      Left = 29
      Top = 106
      Width = 42
      Height = 16
      Caption = 'Prika'#382'i:'
    end
    object EditDatumOd: TMaskEdit
      Left = 76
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
      Left = 261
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
      Left = 76
      Top = 39
      Width = 265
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
      Left = 353
      Top = 43
      Width = 72
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object Panel1: TPanel
      Left = 76
      Top = 99
      Width = 637
      Height = 31
      BevelOuter = bvLowered
      TabOrder = 4
      object cb_TG: TCheckBox
        Left = 222
        Top = 6
        Width = 75
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip gosta'
        Checked = True
        State = cbChecked
        TabOrder = 0
      end
      object cb_TP: TCheckBox
        Left = 314
        Top = 6
        Width = 95
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Tip programa'
        Checked = True
        State = cbChecked
        TabOrder = 1
      end
      object cb_Drz: TCheckBox
        Left = 538
        Top = 6
        Width = 59
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Dr'#382'ava'
        Checked = True
        State = cbChecked
        TabOrder = 2
      end
      object cb_PK: TCheckBox
        Left = 423
        Top = 6
        Width = 97
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Prodajni kanal'
        Checked = True
        State = cbChecked
        TabOrder = 3
      end
      object cb_Obrat: TCheckBox
        Left = 8
        Top = 6
        Width = 49
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Obrat'
        Checked = True
        State = cbChecked
        TabOrder = 4
      end
      object cb_Kat: TCheckBox
        Left = 69
        Top = 6
        Width = 71
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Kategorija'
        Checked = True
        State = cbChecked
        TabOrder = 5
      end
      object cbMeseci: TCheckBox
        Left = 155
        Top = 6
        Width = 54
        Height = 17
        TabStop = False
        Alignment = taLeftJustify
        Caption = 'Mesec'
        TabOrder = 6
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1075
      Height = 32
      Align = alTop
      Caption = 'Promet -  Tipi gostov - Tipi programov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 5
      ExplicitWidth = 1071
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 306
    Width = 1077
    Height = 79
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 299
    ExplicitWidth = 1073
    object Label2: TLabel
      Left = 159
      Top = 34
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupPromet: TEdit
      Left = 764
      Top = 30
      Width = 90
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object SkupProm_Z: TEdit
      Left = 506
      Top = 30
      Width = 90
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object SkupProm_T: TEdit
      Left = 599
      Top = 30
      Width = 90
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object SkupNoc: TEdit
      Left = 267
      Top = 30
      Width = 50
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object SkupProm_H: TEdit
      Left = 320
      Top = 30
      Width = 90
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object SkupProm_D: TEdit
      Left = 413
      Top = 30
      Width = 90
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object SkupPrij: TEdit
      Left = 213
      Top = 30
      Width = 50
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
    object SkupProcent: TEdit
      Left = 857
      Top = 30
      Width = 58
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
    object SkupPovp: TEdit
      Left = 917
      Top = 30
      Width = 75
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
    object SkupPopust: TEdit
      Left = 693
      Top = 30
      Width = 68
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object SkupCena: TEdit
      Left = 997
      Top = 30
      Width = 75
      Height = 24
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 137
    Width = 1077
    Height = 169
    Selected.Strings = (
      'STRMESTO'#9'20'#9'Obrat'#9'F'
      'TIPGOSTA'#9'30'#9'Tip gosta'#9'F'
      'TIPPROGRAMA'#9'30'#9'Tip programa'#9'F'
      'PRODKANAL'#9'30'#9'Prodajni kanal'#9'F'
      'DRZAVA'#9'8'#9'Dr~ava'#9'F'
      'NOCITVE'#9'8'#9'Nocitve'#9'F'
      'PROMET_H'#9'14'#9'Promet hotel.'#9'F'
      'PROMET_D'#9'14'#9'Promet dodat.'#9'F'
      'PROMET_Z'#9'14'#9'Promet zdrav.'#9'F'
      'PROMET_T'#9'14'#9'Dajatve'#9'F'
      'PROMET'#9'14'#9'Skupni promet'#9'F')
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dmObracun.dsPrometTG_TP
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
    ExplicitTop = 153
    ExplicitWidth = 1073
    ExplicitHeight = 146
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,RACUN_STORITVE' +
        '.KOLICINA,0)) as Nocitve,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,3,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Promet_H,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  5,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  8,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Promet_D,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,'
      
        '                  6,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_' +
        'SIT,'
      
        '       '#9#9'  7,RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT,0))' +
        ' as Promet_Z,'
      '       sum(decode(RACUN_STORITVE.VRSTA_STORITVE,4,'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T,0)) as Promet_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as P' +
        'romet,'
      '       sum(nvl(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(nvl(RACUNI.VR_PROC_POPUST_1,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_1,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_2,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_2,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_3,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_3,0)+'
      
        '           nvl(RACUNI.VR_PROC_POPUST_4,0)+nvl(RACUNI.ZNESEK_POPU' +
        'ST_4,0)) as Popust_R'
      
        'from RACUNI,RACUN_STORITVE,PRIJAVA,STR_MESTO,TIP_GOST,TIP_PROGRA' +
        'M,TIP_PRODKANAL,GOST,DRZAVA,PROSTOR,TIP_PROSTOR,KATEGORIJA'
      'where RACUNI.OBRAT_ID=STR_MESTO.STR_MESTO_ID AND'
      
        '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) an' +
        'd'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+) and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA(+) and'
      '      RACUNI.OBRAT_ID = PROSTOR.OBRAT_ID(+) and'
      '      RACUNI.PROSTOR_ID = PROSTOR.PROSTOR_ID(+) and'
      '      RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      
        '      nvl(PRIJAVA.TIP_GOST_ID,:Def_TG) = TIP_GOST.TIP_GOST_ID(+)' +
        ' and'
      
        '      nvl(PRIJAVA.TIP_PROGRAM_ID,:Def_TP) = TIP_PROGRAM.TIP_PROG' +
        'RAM_ID(+) and'
      
        '      nvl(PRIJAVA.TIP_PK_ID,:Def_PK) = TIP_PRODKANAL.TIP_PK_ID(+' +
        ') and'
      '      RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID(+) and'
      '      nvl(GOST.DRZAVA_ID,1) = DRZAVA.DRZAVA_ID(+) and'
      '      RACUNI.GOST_ID = GOST.GOST_ID(+) and'
      '      RACUNI.OBRAT_ID>=:OdObrat AND'
      '      RACUNI.OBRAT_ID<=:DoObrat AND'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      '')
    Left = 476
    Top = 40
    ParamData = <
      item
        Name = 'Def_TG'
      end
      item
        Name = 'Def_TP'
      end
      item
        Name = 'Def_PK'
      end
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'OdDatum'
      end
      item
        Name = 'DoDatum'
      end>
  end
  object sqlOsnova_MS: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       count(distinct RACUNI.RACUN_ID) as Racuni,'
      
        '       sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 3  THEN RACUN' +
        '_STORITVE.KOLICINA  ELSE 0 END ) as Nocitve,'
      '       sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 3  THEN'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T  ELSE 0 END ) as Promet_H,'
      '       sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN'
      
        '                  5 THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE.' +
        'CENA_SIT WHEN'
      
        '       '#9#9'  8  THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_S' +
        'IT  ELSE 0 END ) as Promet_D,'
      '       sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN'
      
        '                  6 THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE.' +
        'CENA_SIT WHEN'
      
        '                  7 THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE.' +
        'CENA_SIT WHEN'
      
        '                  11 THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE' +
        '.CENA_SIT WHEN'
      
        '       '#9#9'  12 THEN RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_S' +
        'IT  ELSE 0 END ) as Promet_Z,'
      '       sum(CASE RACUN_STORITVE.VRSTA_STORITVE WHEN 4  THEN'
      
        '                  RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SI' +
        'T  ELSE 0 END ) as Promet_T,'
      
        '       sum(RACUN_STORITVE.KOLICINA*RACUN_STORITVE.CENA_SIT) as P' +
        'romet,'
      '       sum(ISNULL(RACUN_STORITVE.VREDNOST_POPUSTA,0)) as Popust,'
      
        '       sum(ISNULL(RACUNI.VR_PROC_POPUST_1,0)+ISNULL(RACUNI.ZNESE' +
        'K_POPUST_1,0)+'
      
        '           ISNULL(RACUNI.VR_PROC_POPUST_2,0)+ISNULL(RACUNI.ZNESE' +
        'K_POPUST_2,0)+'
      
        '           ISNULL(RACUNI.VR_PROC_POPUST_3,0)+ISNULL(RACUNI.ZNESE' +
        'K_POPUST_3,0)+'
      
        '           ISNULL(RACUNI.VR_PROC_POPUST_4,0)+ISNULL(RACUNI.ZNESE' +
        'K_POPUST_4,0)) as Popust_R'
      
        'from   RACUNI  LEFT OUTER JOIN PROSTOR ON (RACUNI.OBRAT_ID=PROST' +
        'OR.OBRAT_ID AND RACUNI.PROSTOR_ID=PROSTOR.PROSTOR_ID)'
      
        '               LEFT OUTER JOIN TIP_PROSTOR ON (PROSTOR.TIP_PROST' +
        'OR_ID=TIP_PROSTOR.TIP_PROSTOR_ID AND PROSTOR.VRSTA_PROSTORA=TIP_' +
        'PROSTOR.VRSTA_PROSTORA)'
      
        '               LEFT OUTER JOIN KATEGORIJA ON TIP_PROSTOR.KATEGOR' +
        'IJA_ID=KATEGORIJA.KATEGORIJA_ID'
      
        '               LEFT OUTER JOIN PRIJAVA ON RACUNI.PRIJAVA_ID=PRIJ' +
        'AVA.PRIJAVA_ID'
      
        '               LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=T' +
        'IP_GOST.TIP_GOST_ID'
      
        '               LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGRA' +
        'M_ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '               LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_I' +
        'D=TIP_PRODKANAL.TIP_PK_ID'
      
        '               LEFT OUTER JOIN GOST ON RACUNI.GOST_ID = GOST.GOS' +
        'T_ID'
      
        '               LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.D' +
        'RZAVA_ID,'
      '               RACUN_STORITVE ,STR_MESTO'
      'where RACUNI.OBRAT_ID=STR_MESTO.STR_MESTO_ID      and'
      '      RACUNI.RACUN_ID = RACUN_STORITVE.RACUN_ID and'
      '      RACUNI.RACUN_ZAP = RACUN_STORITVE.RACUN_ZAP and'
      '      RACUNI.OBRAT_ID>=:OdObrat AND'
      '      RACUNI.OBRAT_ID<=:DoObrat AND'
      '      RACUNI.DATUM_RACUNA >= :OdDatum and'
      '      RACUNI.DATUM_RACUNA <= :DoDatum and'
      '      RACUNI.STATUS between 1 and 2'
      '')
    Left = 538
    Top = 36
    ParamData = <
      item
        Name = 'OdObrat'
      end
      item
        Name = 'DoObrat'
      end
      item
        Name = 'OdDatum'
      end
      item
        Name = 'DoDatum'
      end>
  end
end
