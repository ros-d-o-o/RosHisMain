object frmNuc_tukaj_TG_TP: TfrmNuc_tukaj_TG_TP
  Left = 40
  Top = 105
  Caption = 'Na'#269'rtovane no'#269'itve'
  ClientHeight = 472
  ClientWidth = 1138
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
    Top = 453
    Width = 1138
    Height = 19
    Panels = <>
    ExplicitTop = 452
    ExplicitWidth = 1134
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 416
    Width = 1138
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 415
    ExplicitWidth = 1134
    DesignSize = (
      1138
      37)
    object btnCancel: TBitBtn
      Left = 1056
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1052
    end
    object btnTiskaj: TBitBtn
      Left = 84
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
      Left = 3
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
    Width = 1138
    Height = 193
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1134
    object Label4: TLabel
      Left = 11
      Top = 103
      Width = 67
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 220
      Top = 103
      Width = 62
      Height = 16
      Caption = 'Do datuma'
    end
    object Label3: TLabel
      Left = 18
      Top = 72
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Obrat:'
    end
    object Label7: TLabel
      Left = 18
      Top = 166
      Width = 60
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prika'#382'i:'
    end
    object Label26: TLabel
      Left = 11
      Top = 42
      Width = 67
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Destinacija:'
    end
    object Label16: TLabel
      Left = 28
      Top = 132
      Width = 50
      Height = 16
      Alignment = taRightJustify
      Caption = 'Skupina:'
    end
    object Label17: TLabel
      Left = 393
      Top = 132
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object EditDatumOd: TMaskEdit
      Left = 84
      Top = 99
      Width = 109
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 288
      Top = 99
      Width = 99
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
      TabOrder = 4
      Text = '  .  .    '
      OnExit = EditDatumDoExit
    end
    object cbVsiObrati: TCheckBox
      Left = 392
      Top = 73
      Width = 73
      Height = 17
      TabStop = False
      Alignment = taLeftJustify
      Caption = 'Vsi obrati'
      TabOrder = 2
      OnClick = cbVsiObratiClick
    end
    object Panel1: TPanel
      Left = 84
      Top = 160
      Width = 953
      Height = 31
      BevelOuter = bvLowered
      TabOrder = 7
      object Panel3: TPanel
        Left = 87
        Top = 1
        Width = 865
        Height = 29
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object cb_Obrat: TCheckBox
          Left = 6
          Top = 6
          Width = 46
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Obrat'
          Checked = True
          State = cbChecked
          TabOrder = 0
        end
        object cb_Kat: TCheckBox
          Left = 68
          Top = 6
          Width = 73
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Kategorija'
          Checked = True
          State = cbChecked
          TabOrder = 1
        end
        object cbMeseci: TCheckBox
          Left = 162
          Top = 6
          Width = 54
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Mesec'
          TabOrder = 2
        end
        object cb_TG: TCheckBox
          Left = 237
          Top = 6
          Width = 68
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Tip gosta'
          Checked = True
          State = cbChecked
          TabOrder = 3
        end
        object cb_TP: TCheckBox
          Left = 320
          Top = 6
          Width = 93
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Tip programa'
          Checked = True
          State = cbChecked
          TabOrder = 4
        end
        object cb_PK: TCheckBox
          Left = 432
          Top = 6
          Width = 95
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Prodajni kanal'
          Checked = True
          State = cbChecked
          TabOrder = 5
        end
        object cb_Drz: TCheckBox
          Left = 615
          Top = 6
          Width = 58
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Dr'#382'ava'
          Checked = True
          State = cbChecked
          TabOrder = 7
        end
        object cb_Cenik: TCheckBox
          Left = 689
          Top = 6
          Width = 85
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Vrsta cenika'
          Checked = True
          State = cbChecked
          TabOrder = 8
        end
        object cb_Promet: TCheckBox
          Left = 794
          Top = 6
          Width = 58
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Promet'
          TabOrder = 9
        end
        object cb_Reg: TCheckBox
          Left = 547
          Top = 6
          Width = 54
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Regija'
          Checked = True
          State = cbChecked
          TabOrder = 6
        end
      end
      object Panel2: TPanel
        Left = 1
        Top = 1
        Width = 86
        Height = 29
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object cb_Dest: TCheckBox
          Left = 6
          Top = 6
          Width = 80
          Height = 17
          TabStop = False
          Alignment = taLeftJustify
          Caption = 'Destinacija'
          TabOrder = 0
        end
      end
    end
    object cbDestinac: TComboBox
      Left = 84
      Top = 39
      Width = 200
      Height = 24
      Style = csDropDownList
      DropDownCount = 10
      TabOrder = 0
      OnChange = cbDestinacChange
    end
    object cbObrat: TComboBox
      Left = 84
      Top = 69
      Width = 302
      Height = 24
      Style = csDropDownList
      DropDownCount = 45
      TabOrder = 1
      OnChange = cbObratChange
    end
    object edOdKred: TEdit
      Left = 84
      Top = 129
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 135
      Top = 129
      Width = 252
      Height = 24
      Enabled = False
      TabOrder = 6
      Text = 'NazivOdKred'
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1136
      Height = 32
      Align = alTop
      Caption = 'Na'#269'rtovane no'#269'itve - Tipi gostov - Tipi programov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 8
      ExplicitWidth = 1132
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 364
    Width = 1138
    Height = 52
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 363
    ExplicitWidth = 1134
    object Label2: TLabel
      Left = 338
      Top = 18
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object Skup_D: TEdit
      Left = 392
      Top = 14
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
      TabOrder = 0
      Text = 'Skup_D'
    end
    object Skup_T: TEdit
      Left = 458
      Top = 14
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
      TabOrder = 1
      Text = 'Skup_T'
    end
    object Skup_P: TEdit
      Left = 524
      Top = 14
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
      TabOrder = 2
      Text = 'Skup_P'
    end
    object Skup_R: TEdit
      Left = 794
      Top = 14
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
      TabOrder = 3
      Text = 'Skup_R'
    end
    object Skupaj: TEdit
      Left = 860
      Top = 14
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
      TabOrder = 4
      Text = 'Skupaj'
    end
    object Skup_Proc: TEdit
      Left = 927
      Top = 14
      Width = 60
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Text = 'Skup_Proc'
    end
    object Skup_NR: TEdit
      Left = 660
      Top = 14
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
      Text = 'Skup_NR'
    end
    object Skup_PR: TEdit
      Left = 726
      Top = 14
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
      Text = 'Skup_PR'
    end
    object Skup_UR: TEdit
      Left = 594
      Top = 14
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
      Text = 'Skup_UR'
    end
    object Skup_Prom: TEdit
      Left = 993
      Top = 14
      Width = 88
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      Text = 'Skup_Prom'
    end
  end
  object grdPrij_Rez: TwwDBGrid
    Left = 0
    Top = 193
    Width = 1138
    Height = 171
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmObracun.dsNoci_tukaj_TG_TP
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
    ExplicitWidth = 1134
    ExplicitHeight = 170
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(PRIHODI) as Prihodi,'
      #9'   sum(Prom) as Prom'
      'from ('
      'select N.OBRAT_ID, STR_MESTO.NAZIV as StrMesto,'
      #9'   N.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       REGIJA.NAZIV as Regija,'
      '       N.CENIK,'
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(ST_GOSTOV) as Prihodi,'
      #9'   sum(Prom) as Prom'
      'from ('
      'select OBRAT_ID,  '
      '       KATEGORIJA_ID, '
      '       TIP_GOST_ID, '
      '       TIP_PROGRAM_ID, '
      '       TIP_PK_ID, '
      '       DRZAVA_ID, '
      '       CENIK,'
      '       sum(decode(STATUS,'#39'D'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_D,'
      '       sum(decode(STATUS,'#39'T'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_T,'
      
        '       sum(decode(STATUS,'#39'U'#39',S_oseb+P_oseb-O_oseb,'#39'V'#39',S_oseb+P_o' +
        'seb-O_oseb,'#39'W'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_U,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0,'#39'I'#39',0,'#39'N' +
        #39',0,'#39't'#39',0,'#39'O'#39',0, S_oseb+P_oseb-O_oseb)) as Noc_P,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, S_oseb+' +
        'P_oseb-O_oseb)) as Noc_R,'
      
        '       sum(decode(STATUS, '#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, P_oseb)) as Prihodi' +
        ','
      #9'   0.0 as Prom,'
      '       0 as ST_GOSTOV'
      'from ('
      'select DATUM.DATUM,'
      '       PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       GOST.TIP_GOST as STATUS,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'S_oseb,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'P_oseb,'
      '       sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R'
      
        'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         PRIJAVA.OBRAT_ID,  '
      #9#9' TIP_PROSTOR.KATEGORIJA_ID, '
      '         PRIJAVA.TIP_GOST_ID,'
      '         PRIJAVA.TIP_PROGRAM_ID,'
      '         PRIJAVA.TIP_PK_ID,'
      '         GOST.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, GOST.TIP_GOST'
      'union'
      'select DATUM.DATUM,'
      '       REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       decode(REZERVACIJA.STATUS,'#39'T'#39','#39't'#39',REZERVACIJA.STATUS) as ' +
        'STATUS,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb'
      
        'from DATUM, REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_' +
        'STORITVE where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORIT' +
        'VE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND'
      '      DATUM.DATUM >= :OdDatum AND'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         REZERV_DOLOCILA.OBRAT_ID, '
      #9#9' TIP_PROSTOR.KATEGORIJA_ID, '
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         REZERV_DOLOCILA.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ')'
      'group by OBRAT_ID, '
      '         KATEGORIJA_ID, '
      '         TIP_GOST_ID, '
      '         TIP_PROGRAM_ID, '
      '         TIP_PK_ID, '
      '         DRZAVA_ID, '
      '         CENIK'
      'union all'
      '('
      'select PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        #9'   count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL' +
        ', PREMESTITEV.PRIJAVA_ID )) as ST_GOSTOV'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R'
      
        'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) ST_GOSTOV'
      
        'from REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_STORITV' +
        'E where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORITVE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >  :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      'group by REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV'
      ')'
      
        ') N, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, RE' +
        'GIJA, KATEGORIJA'
      'where N.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '      N.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      N.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      N.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      N.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      N.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+)'
      'group by'
      '       N.OBRAT_ID, STR_MESTO.NAZIV,'
      #9'     N.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA,'
      '       REGIJA.NAZIV,'
      '       N.CENIK'
      ') N'
      '')
    Left = 692
    Top = 40
    ParamData = <
      item
        Name = 'MaxPogCenik'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end
      item
        Name = 'Kred'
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
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
  object sqlOsn_MsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(Prihodi) as Prihodi, 0.0 as Prom'
      'from'
      '('
      'select DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija,'
      '       TIP_GOST_ID, TipGosta,'
      '       TIP_PROGRAM_ID, TipPrograma,'
      '       TIP_PK_ID, ProdKanal,'
      '       DRZAVA_ID, Drzava,'
      #9'     Regija,'
      '       CENIK,'
      '       sum(case STATUS when '#39'D'#39' then S_oseb+P_oseb-O_oseb'
      '                       else 0 end) as Noc_D,'
      '       sum(case STATUS when '#39'T'#39' then S_oseb+P_oseb-O_oseb'
      '                       else 0 end) as Noc_T,'
      '       sum(case STATUS when '#39'U'#39' then S_oseb+P_oseb-O_oseb'
      '                       when '#39'V'#39' then S_oseb+P_oseb-O_oseb'
      '                       when '#39'W'#39' then S_oseb+P_oseb-O_oseb'
      '                       else 0 end) as Noc_U,'
      '       sum(case STATUS when '#39'D'#39' then 0'
      '                       when '#39'T'#39' then 0'
      '                       when '#39'U'#39' then 0'
      '                       when '#39'V'#39' then 0'
      '                       when '#39'W'#39' then 0'
      '                       when '#39'I'#39' then 0'
      '                       when '#39'N'#39' then 0'
      '                       when '#39't'#39' then 0'
      '                       when '#39'O'#39' then 0'
      '                       else S_oseb+P_oseb-O_oseb end) as Noc_P,'
      '       sum(case STATUS when '#39'D'#39' then 0'
      '                       when '#39'T'#39' then 0'
      '                       when '#39'U'#39' then 0'
      '                       when '#39'V'#39' then 0'
      '                       when '#39'W'#39' then 0'
      '                       else S_oseb+P_oseb-O_oseb end) as Noc_R,'
      '       sum(case STATUS when '#39'U'#39' then 0'
      '                       when '#39'V'#39' then 0'
      '                       when '#39'W'#39' then 0'
      '                       else P_oseb end) as Prihodi'
      'from ('
      'select DATUM.DATUM,'
      
        '       PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KATEGORIJA' +
        '.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       GOST.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      #9'     REGIJA.NAZIV as Regija,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       GOST.TIP_GOST as STATUS,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(CASE CAST(DATUM.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.' +
        'DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as S_oseb,'
      
        '       sum(CASE CAST(DATUM.DATUM AS FLOAT) - ROUND(CAST(PRIJAVA.' +
        'DAT_PRI AS FLOAT),0,1) WHEN 0 THEN 1 ELSE 0 END) as P_oseb,'
      
        '       sum(CASE CAST(DATUM.DATUM AS FLOAT) - CAST(PRIJAVA.DAT_OD' +
        'H AS FLOAT) WHEN 0 THEN 1 ELSE 0 END) as O_oseb'
      'from DATUM,'
      
        '     PRIJAVA LEFT OUTER JOIN GOST ON PRIJAVA.GOST_ID=GOST.GOST_I' +
        'D'
      
        '             LEFT OUTER JOIN TIP_GOST ON PRIJAVA.TIP_GOST_ID=TIP' +
        '_GOST.TIP_GOST_ID'
      
        '             LEFT OUTER JOIN TIP_PROGRAM ON PRIJAVA.TIP_PROGRAM_' +
        'ID=TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '             LEFT OUTER JOIN TIP_PRODKANAL ON PRIJAVA.TIP_PK_ID=' +
        'TIP_PRODKANAL.TIP_PK_ID'
      
        '             LEFT OUTER JOIN DRZAVA ON GOST.DRZAVA_ID=DRZAVA.DRZ' +
        'AVA_ID'
      
        '             LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID=REGIJA.R' +
        'EGIJA_ID,'
      '     PREMESTITEV'
      
        '             LEFT OUTER JOIN VRSTA_CENIKA ON case when :MaxPogCe' +
        'nik > PREMESTITEV.POGODBA_ID then :MaxPogCenik else PREMESTITEV.' +
        'POGODBA_ID end = VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_ZDR ' +
        '= 1'
      '    ,STR_MESTO, TIP_PROSTOR,KATEGORIJA'
      'where PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND P' +
        'REMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME)+1 AND' +
        ' PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN CAST(' +
        'ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATETIME) AND P' +
        'REMESTITEV.DAT_KON)) ) AND'
      '      PREMESTITEV.DAT_KON >= :OdDatum AND'
      
        '      CAST(ROUND(CAST(PREMESTITEV.DAT_ZAC AS FLOAT),0,1) AS DATE' +
        'TIME) <= :DoDatum AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (IsNull(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      
        '         PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.KATEGORIJ' +
        'A_ID, KATEGORIJA.NAZIV,'
      '         PRIJAVA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         PRIJAVA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         PRIJAVA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,'
      #9#9' REGIJA.NAZIV,'
      '         VRSTA_CENIKA.NAZIV, GOST.TIP_GOST'
      'union'
      'select DATUM.DATUM,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KA' +
        'TEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipP' +
        'rograma,'
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKan' +
        'al,'
      '       REZERV_DOLOCILA.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      #9'     REGIJA.NAZIV as Regija,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       CASE REZERVACIJA.STATUS when '#39'T'#39' then '#39't'#39' else REZERVACIJ' +
        'A.STATUS end as STATUS,'
      '       sum('
      
        '         CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZ' +
        'ERV_DOLOCILA.KORISTI_OSEB END -'
      '         CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN'
      
        '           CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-R' +
        'EZERV_DOLOCILA.KORISTI_OSEB END'
      '         ELSE 0 END) as S_oseb,'
      '       sum('
      '         CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC WHEN 0 THEN'
      
        '           CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-R' +
        'EZERV_DOLOCILA.KORISTI_OSEB END'
      '         ELSE 0 END) as P_oseb,'
      '       sum('
      '        CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 THEN'
      
        '         CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB) WHEN -1 THEN 0 ELSE REZERV_DOLOCILA.KOLIKO_OSEB-REZ' +
        'ERV_DOLOCILA.KORISTI_OSEB END'
      '        ELSE 0 END) as O_oseb'
      'from DATUM,'
      
        '     REZERV_DOLOCILA  LEFT OUTER JOIN TIP_GOST ON REZERV_DOLOCIL' +
        'A.TIP_GOST_ID=TIP_GOST.TIP_GOST_ID'
      
        '                      LEFT OUTER JOIN TIP_PROGRAM ON REZERV_DOLO' +
        'CILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID'
      
        '                      LEFT OUTER JOIN TIP_PRODKANAL ON REZERV_DO' +
        'LOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID'
      
        '                      LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.' +
        'DRZAVA_ID=DRZAVA.DRZAVA_ID'
      
        '                      LEFT OUTER JOIN REGIJA ON DRZAVA.REGIJA_ID' +
        '=REGIJA.REGIJA_ID'
      
        '                      LEFT OUTER JOIN REZERV_STORITVE ON REZERV_' +
        'DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACIJA_ID and'
      
        '                                                         REZERV_' +
        'DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID and'
      
        '                                                         REZERV_' +
        'STORITVE.VRSTA_STORITVE = 3'
      
        '                      LEFT OUTER JOIN VRSTA_CENIKA ON case when ' +
        ':MaxPogCenik > isnull(REZERV_STORITVE.POGODBA_ID,999999) then :M' +
        'axPogCenik else isnull(REZERV_STORITVE.POGODBA_ID,999999) end = ' +
        'VRSTA_CENIKA.CENIK_ID AND VRSTA_CENIKA.REC_ZDR = 1'
      '    ,REZERVACIJA, STR_MESTO, TIP_PROSTOR,KATEGORIJA'
      'where REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      '      ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      ISNULL(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRS' +
        'TA_PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      isnull(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND'
      '      DATUM.DATUM >= :OdDatum AND'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      
        '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.K' +
        'ATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,'
      #9#9' REGIJA.NAZIV,'
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ') P'
      'group by DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija,'
      '         TIP_GOST_ID, TipGosta,'
      '         TIP_PROGRAM_ID, TipPrograma,'
      '         TIP_PK_ID, ProdKanal,'
      '         DRZAVA_ID, Drzava,'
      #9#9'     Regija,'
      '         CENIK'
      ') N')
    Left = 766
    Top = 38
    ParamData = <
      item
        Name = 'MaxPogCenik'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end
      item
        Name = 'Kred'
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
        Name = 'Danes'
        ParamType = ptInput
      end>
  end
  object sqlOsn_Prom: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(PRIHODI) as Prihodi,'
      '       sum(Prom) as Prom'
      'from ('
      'select N.OBRAT_ID, STR_MESTO.NAZIV as StrMesto,'
      '       N.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       REGIJA.NAZIV as Regija,'
      '       N.CENIK,'
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(ST_GOSTOV) as Prihodi,'
      '       sum(Prom) as Prom'
      'from ('
      'select OBRAT_ID,'
      '       KATEGORIJA_ID,'
      '       TIP_GOST_ID,'
      '       TIP_PROGRAM_ID,'
      '       TIP_PK_ID,'
      '       DRZAVA_ID,'
      '       CENIK,'
      '       sum(decode(STATUS,'#39'D'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_D,'
      '       sum(decode(STATUS,'#39'T'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_T,'
      
        '       sum(decode(STATUS,'#39'U'#39',S_oseb+P_oseb-O_oseb,'#39'V'#39',S_oseb+P_o' +
        'seb-O_oseb,'#39'W'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_U,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0,'#39'I'#39',0,'#39'N' +
        #39',0,'#39't'#39',0,'#39'O'#39',0, S_oseb+P_oseb-O_oseb)) as Noc_P,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, S_oseb+' +
        'P_oseb-O_oseb)) as Noc_R,'
      
        '       sum(decode(STATUS, '#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, P_oseb)) as Prihodi' +
        ','
      '       sum(decode(STATUS, '#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, Prom)) as Prom,'
      '       0 as ST_GOSTOV'
      'from ('
      'select DATUM.DATUM,'
      '       PRIJAVA.OBRAT_ID,'
      '       TIP_PROSTOR.KATEGORIJA_ID,'
      '       PRIJAVA.TIP_GOST_ID,'
      '       PRIJAVA.TIP_PROGRAM_ID,'
      '       PRIJAVA.TIP_PK_ID,'
      '       GOST.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       GOST.TIP_GOST as STATUS,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'S_oseb,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'P_oseb,'
      '       sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb,'
      '       sum(decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, 0,'
      
        '                     (decode(PREMESTITEV.VALUTA_ID,:VodilnaValut' +
        'a,PREMESTITEV.CENA_SIT, PREMESTITEV.CENA_VLT OperatorReplace nvl' +
        '(T.TECAJ,1)))'
      
        '                      * (100 - nvl(REZERV_POPUST.POPUST,0)) / 10' +
        '0'
      '                      )) as Prom'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R,'
      '     (SELECT TECAJ.VALUTA_ID,'
      '             decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '     '#9'            2,TECAJ.NAK_TEC_CEK,'
      '     '#9#9'        3,TECAJ.SRE_TEC,'
      '     '#9#9'        4,TECAJ.PRO_TEC_EFE,'
      '     '#9#9'        TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '      FROM TECAJ, TECAJNICA'
      '      WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '            TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FRO' +
        'M TECAJNICA'
      '                                    WHERE DAT_VELJ_OD <= :Danes)'
      '     ) T,'
      '     ( select REZERVACIJA_ID,'
      
        '              P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100-P2)' +
        '/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popust'
      '       from ('
      '       select REZERVACIJA_ID,'
      '              sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1,'
      '              sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2,'
      '              sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3,'
      '              sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4'
      '       from ('
      
        '       select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, REZER' +
        'V_POPUSTI.DOLOCILO_ID,'
      
        '              REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTOTEK,' +
        ' REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POPUSTI' +
        '.POZICIJA'
      '       from REZERV_POPUSTI,POPUST'
      '       where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '         and POPUST.VRSTA = '#39'R'#39
      '         and POPUST.STATUS = 3'
      '       )'
      '       group by REZERVACIJA_ID'
      '       )'
      '      ) REZERV_POPUST'
      'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID(+) and'
      
        '      PRIJAVA.REZERVACIJA_ID = REZERV_POPUST.REZERVACIJA_ID(+) a' +
        'nd'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         PRIJAVA.OBRAT_ID,'
      #9#9' TIP_PROSTOR.KATEGORIJA_ID,'
      '         PRIJAVA.TIP_GOST_ID,'
      '         PRIJAVA.TIP_PROGRAM_ID,'
      '         PRIJAVA.TIP_PK_ID,'
      '         GOST.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, GOST.TIP_GOST'
      'union'
      'select DATUM.DATUM,'
      '       REZERV_DOLOCILA.OBRAT_ID,'
      #9'   TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.TIP_GOST_ID,'
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '       REZERV_DOLOCILA.TIP_PK_ID,'
      '       REZERV_DOLOCILA.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       decode(REZERVACIJA.STATUS,'#39'T'#39','#39't'#39',REZERVACIJA.STATUS) as ' +
        'STATUS,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb,'
      
        '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON, 0, 0, n' +
        'vl(REZERV_DOLOCILA.VREDNOST,0))) as Prom'
      'from DATUM,'
      
        '      (SELECT REZERV_DOLOCILA.REZERVACIJA_ID, REZERV_DOLOCILA.DO' +
        'LOCILO_ID,'
      
        '              REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS, ' +
        'nvl(REZERV_DOLOCILA.PARTNER_ID,0) as PARTNER_ID,'
      
        '              REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_P' +
        'ROSTORA, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '              REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_P' +
        'ROGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID,'
      
        '              REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_K' +
        'ON,'
      
        '              REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO' +
        '_OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK' +
        ','
      '              RS.CENA,'
      
        '              ( decode(RS.CENA_NA_SOBO, 1, decode(REZERV_DOLOCIL' +
        'A.KORISTI_OSEB,0, RS.CENA * REZERV_DOLOCILA.KOLIKO_SOB, 0),'
      
        '              (RS.CENA * decode(Sign((REZERV_DOLOCILA.KOLIKO_OSE' +
        'B-nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)-nvl(REZERV_DOLOCILA.KOLIKO' +
        '_OTROK_1,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0))-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),'
      
        '                      1, (REZERV_DOLOCILA.KOLIKO_OSEB-nvl(REZERV' +
        '_DOLOCILA.KOLIKO_OTROK,0)-nvl(REZERV_DOLOCILA.KOLIKO_OTROK_1,0)-' +
        'nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2,0))-REZERV_DOLOCILA.KORISTI_O' +
        'SEB,'
      '                      0)'
      '               ) +'
      
        '              (RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_' +
        'OTROK,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.KOL' +
        'IKO_OTROK,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0)     * (100 - nvl(R' +
        'EZERV_DOLOCILA.POPUST_PROC,0)) / 100) +'
      
        '              (RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_' +
        'OTROK_1,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.K' +
        'OLIKO_OTROK_1,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0) * (100 - nvl(R' +
        'EZERV_DOLOCILA.POPUST_PROC_1,0)) / 100) +'
      
        '              (RS.CENA * decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_' +
        'OTROK_2,0)-REZERV_DOLOCILA.KORISTI_OSEB),1,nvl(REZERV_DOLOCILA.K' +
        'OLIKO_OTROK_2,0)-REZERV_DOLOCILA.KORISTI_OSEB, 0) * (100 - nvl(R' +
        'EZERV_DOLOCILA.POPUST_PROC_2,0)) / 100)'
      '              )) * (100 - nvl(REZERV_POPUST.POPUST,0)) / 100'
      '               as VREDNOST'
      '       FROM REZERV_DOLOCILA,'
      
        '           (SELECT R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SO' +
        'BO,'
      
        '                   SUM(DECODE(R.VALUTA_ID, :VodilnaValuta, R.CEN' +
        'A, R.CENA OperatorReplace NVL (T.TECAJ, 1) )) AS CENA'
      '            FROM'
      
        '           (select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORIT' +
        'VE.DOLOCILO_ID, max(nvl(STORITEV.CENA_NA_SOBO,0)) CENA_NA_SOBO, ' +
        'REZERV_STORITVE.VALUTA_ID,'
      
        '                   SUM((CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CE' +
        'NA) * (100 - nvl(REZERV_STORITVE.AG_POPUST_ODS,0)) / 100) /'
      
        '                   DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1' +
        ',CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITV' +
        'E,1,CENIK_SEST.KOLICINA,0))) as CENA'
      
        '            from REZERV_STORITVE,STORITEV,CENIK_SEST,CENIK_SESTA' +
        'V_VR'
      
        '            where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_' +
        'CENIK_AI'
      
        '              AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VA' +
        'LUTA_ID'
      '              AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI'
      
        '              AND REZERV_STORITVE.VRSTA_STORITVE = STORITEV.VRST' +
        'A_STORITVE'
      
        '              AND REZERV_STORITVE.STORITEV_ID = STORITEV.STORITE' +
        'V_ID'
      '              AND CENIK_SEST.VRSTA_STORITVE < 5'
      '              AND REZERV_STORITVE.VRSTA_STORITVE = 3'
      
        '            group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STOR' +
        'ITVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID'
      '           ) R,'
      '           (SELECT TECAJ.VALUTA_ID,'
      '                  decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '                          2,TECAJ.NAK_TEC_CEK,'
      '                          3,TECAJ.SRE_TEC,'
      '                          4,TECAJ.PRO_TEC_EFE,'
      '                          TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '           FROM TECAJ, TECAJNICA'
      '           WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '                 TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID' +
        ') FROM TECAJNICA'
      
        '                                         WHERE DAT_VELJ_OD <= :D' +
        'anes)'
      '           ) T'
      '          WHERE R.VALUTA_ID=T.VALUTA_ID(+)'
      
        '         GROUP BY R.REZERVACIJA_ID, R.DOLOCILO_ID, R.CENA_NA_SOB' +
        'O) RS,'
      '         ('
      '           select REZERVACIJA_ID,'
      
        '                  P1 + (P2*(100-P1)/100) + (P3*(100-P1)/100*(100' +
        '-P2)/100) + (P4*(100-P3)/100*(100-P2)/100*(100-P1)/100) as Popus' +
        't'
      '           from ('
      '           select REZERVACIJA_ID,'
      '                  sum(decode(POZICIJA,1,ODSTOTEK,0)) as P1,'
      '                  sum(decode(POZICIJA,2,ODSTOTEK,0)) as P2,'
      '                  sum(decode(POZICIJA,3,ODSTOTEK,0)) as P3,'
      '                  sum(decode(POZICIJA,4,ODSTOTEK,0)) as P4'
      '           from ('
      
        '           select REZERV_POPUSTI.POG_REZ_ID as REZERVACIJA_ID, R' +
        'EZERV_POPUSTI.DOLOCILO_ID,'
      
        '                  REZERV_POPUSTI.POPUST_ID, REZERV_POPUSTI.ODSTO' +
        'TEK, REZERV_POPUSTI.ZNESEK, REZERV_POPUSTI.VALUTA_ID, REZERV_POP' +
        'USTI.POZICIJA'
      '           from REZERV_POPUSTI,POPUST'
      '           where REZERV_POPUSTI.POPUST_ID = POPUST.POPUST_ID'
      '             and POPUST.VRSTA = '#39'R'#39
      '             and POPUST.STATUS = 3'
      '           )'
      '           group by REZERVACIJA_ID'
      '           )'
      #9' ) REZERV_POPUST'
      
        '        WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RS.REZERVACIJA_ID' +
        '(+)'
      '          AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+)'
      
        '          AND REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_POPUST.REZ' +
        'ERVACIJA_ID(+)'
      '     ) REZERV_DOLOCILA,'
      
        '     REZERVACIJA, (select * from REZERV_STORITVE where REZERV_ST' +
        'ORITVE.VRSTA_STORITVE = 3) REZERV_STORITVE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND'
      '      DATUM.DATUM >= :OdDatum AND'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         REZERV_DOLOCILA.OBRAT_ID,'
      #9#9' TIP_PROSTOR.KATEGORIJA_ID,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         REZERV_DOLOCILA.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ')'
      'group by OBRAT_ID,'
      '         KATEGORIJA_ID,'
      '         TIP_GOST_ID,'
      '         TIP_PROGRAM_ID,'
      '         TIP_PK_ID,'
      '         DRZAVA_ID,'
      '         CENIK'
      'union all'
      '('
      'select PRIJAVA.OBRAT_ID,'
      #9'   TIP_PROSTOR.KATEGORIJA_ID,'
      '       PRIJAVA.TIP_GOST_ID,'
      '       PRIJAVA.TIP_PROGRAM_ID,'
      '       PRIJAVA.TIP_PK_ID,'
      '       GOST.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        #9'   count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL' +
        ', PREMESTITEV.PRIJAVA_ID )) as ST_GOSTOV'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R'
      
        'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by PRIJAVA.OBRAT_ID,'
      #9'   TIP_PROSTOR.KATEGORIJA_ID,'
      '       PRIJAVA.TIP_GOST_ID,'
      '       PRIJAVA.TIP_PROGRAM_ID,'
      '       PRIJAVA.TIP_PK_ID,'
      '       GOST.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV'
      'union'
      'select REZERV_DOLOCILA.OBRAT_ID,'
      #9'   TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.TIP_GOST_ID,'
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '       REZERV_DOLOCILA.TIP_PK_ID,'
      '       REZERV_DOLOCILA.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) ST_GOSTOV'
      
        'from REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_STORITV' +
        'E where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORITVE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >  :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      'group by REZERV_DOLOCILA.OBRAT_ID,'
      #9'   TIP_PROSTOR.KATEGORIJA_ID,'
      '       REZERV_DOLOCILA.TIP_GOST_ID,'
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '       REZERV_DOLOCILA.TIP_PK_ID,'
      '       REZERV_DOLOCILA.DRZAVA_ID,'
      '       VRSTA_CENIKA.NAZIV'
      ')'
      
        ') N, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, RE' +
        'GIJA, KATEGORIJA'
      'where N.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '      N.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      N.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      N.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      N.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      N.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      DRZAVA.REGIJA_ID = REGIJA.REGIJA_ID(+)'
      'group by'
      '       N.OBRAT_ID, STR_MESTO.NAZIV,'
      '       N.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA,'
      '       REGIJA.NAZIV,'
      '       N.CENIK'
      ') N'
      '')
    Left = 858
    Top = 36
    ParamData = <
      item
        Name = 'VodilnaValuta'
        ParamType = ptInput
      end
      item
        Name = 'Tec_prm'
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        ParamType = ptInput
      end
      item
        Name = 'MaxPogCenik'
        ParamType = ptInput
      end
      item
        Name = 'OdDatum'
        ParamType = ptInput
      end
      item
        Name = 'DoDatum'
        ParamType = ptInput
      end
      item
        Name = 'Kred'
        ParamType = ptInput
      end
      item
        Name = 'OdObrat'
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        ParamType = ptInput
      end>
  end
  object wwQuery1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(Prihodi) as Prihodi, 0.0 as Prom'
      'from'
      '('
      'select DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija,'
      '       TIP_GOST_ID, TipGosta,'
      '       TIP_PROGRAM_ID, TipPrograma,'
      '       TIP_PK_ID, ProdKanal,'
      '       DRZAVA_ID, Drzava,'
      '       CENIK,'
      '       sum(decode(STATUS,'#39'D'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_D,'
      '       sum(decode(STATUS,'#39'T'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_T,'
      
        '       sum(decode(STATUS,'#39'U'#39',S_oseb+P_oseb-O_oseb,'#39'V'#39',S_oseb+P_o' +
        'seb-O_oseb,'#39'W'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_U,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0,'#39'I'#39',0,'#39'N' +
        #39',0,'#39't'#39',0,'#39'O'#39',0, S_oseb+P_oseb-O_oseb)) as Noc_P,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, S_oseb+' +
        'P_oseb-O_oseb)) as Noc_R,'
      '       sum(decode(STATUS, '#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, P_oseb)) as Prihodi'
      'from ('
      'select DATUM.DATUM,'
      
        '       PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KATEGORIJA' +
        '.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       PRIJAVA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       PRIJAVA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       PRIJAVA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       GOST.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       GOST.TIP_GOST as STATUS,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'S_oseb,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'P_oseb,'
      '       sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, STR_MESTO,' +
        ' TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, TIP_PROSTOR,KATEG' +
        'ORIJA'
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PREMESTITEV.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      
        '         PRIJAVA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.KATEGORIJ' +
        'A_ID, KATEGORIJA.NAZIV,'
      '         PRIJAVA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         PRIJAVA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         PRIJAVA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,'
      '         VRSTA_CENIKA.NAZIV, GOST.TIP_GOST'
      'union'
      'select DATUM.DATUM,'
      
        '       REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, KA' +
        'TEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       REZERV_DOLOCILA.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      
        '       REZERV_DOLOCILA.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipP' +
        'rograma,'
      
        '       REZERV_DOLOCILA.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKan' +
        'al,'
      '       REZERV_DOLOCILA.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       decode(REZERVACIJA.STATUS,'#39'T'#39','#39't'#39',REZERVACIJA.STATUS) as ' +
        'STATUS,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb'
      
        'from DATUM, REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_' +
        'STORITVE where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORIT' +
        'VE,'
      
        '     VRSTA_CENIKA, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKAN' +
        'AL, DRZAVA, TIP_PROSTOR,KATEGORIJA'
      'where TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID and'
      '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      REZERV_DOLOCILA.OBRAT_ID = STR_MESTO.STR_MESTO_ID and'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and'
      '      REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D(+) and'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND'
      '      DATUM.DATUM >= :OdDatum AND'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      
        '         REZERV_DOLOCILA.OBRAT_ID, STR_MESTO.NAZIV, KATEGORIJA.K' +
        'ATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         REZERV_DOLOCILA.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         REZERV_DOLOCILA.TIP_PK_ID,TIP_PRODKANAL.NAZIV,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,'
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ')'
      'group by DATUM, OBRAT_ID, StrMesto, KATEGORIJA_ID, Kategorija,'
      '         TIP_GOST_ID, TipGosta,'
      '         TIP_PROGRAM_ID, TipPrograma,'
      '         TIP_PK_ID, ProdKanal,'
      '         DRZAVA_ID, Drzava,'
      '         CENIK'
      ') N')
    Left = 1080
    Top = 48
    ParamData = <
      item
        Name = 'MaxPogCenik'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object wwQuery_datum: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(PRIHODI) as Prihodi,'
      #9'   sum(Prom) as Prom'
      'from ('
      ''
      'select N.DATUM,'
      '       N.OBRAT_ID, STR_MESTO.NAZIV as StrMesto, '
      #9'   N.KATEGORIJA_ID, KATEGORIJA.NAZIV as Kategorija,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV as TipGosta,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV as TipPrograma,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV as ProdKanal,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA as Drzava,'
      '       N.CENIK,'
      '       sum(Noc_D) as Noc_D, sum(Noc_T) as Noc_T,'
      
        '       sum(Noc_U) as Noc_U, sum(Noc_P) as Noc_P, sum(Noc_R) as N' +
        'oc_R,'
      '       sum(ST_GOSTOV) as Prihodi, '
      #9'   sum(Prom) as Prom'
      'from ('
      'select to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')) as DATUM,'
      '       OBRAT_ID,  '
      '       KATEGORIJA_ID, '
      '       TIP_GOST_ID, '
      '       TIP_PROGRAM_ID, '
      '       TIP_PK_ID, '
      '       DRZAVA_ID, '
      '       CENIK,'
      '       sum(decode(STATUS,'#39'D'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_D,'
      '       sum(decode(STATUS,'#39'T'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_T,'
      
        '       sum(decode(STATUS,'#39'U'#39',S_oseb+P_oseb-O_oseb,'#39'V'#39',S_oseb+P_o' +
        'seb-O_oseb,'#39'W'#39',S_oseb+P_oseb-O_oseb, 0)) as Noc_U,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0,'#39'I'#39',0,'#39'N' +
        #39',0,'#39't'#39',0,'#39'O'#39',0, S_oseb+P_oseb-O_oseb)) as Noc_P,'
      
        '       sum(decode(STATUS, '#39'D'#39',0,'#39'T'#39',0,'#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, S_oseb+' +
        'P_oseb-O_oseb)) as Noc_R,'
      
        '       sum(decode(STATUS, '#39'U'#39',0,'#39'V'#39',0,'#39'W'#39',0, P_oseb)) as Prihodi' +
        ','
      #9'   0.0 as Prom,'
      '       0 as ST_GOSTOV'
      'from ('
      'select DATUM.DATUM,'
      '       PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       GOST.TIP_GOST as STATUS,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'S_oseb,'
      
        '       sum(decode(DATUM.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) as ' +
        'P_oseb,'
      '       sum(decode(DATUM.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_oseb'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R'
      
        'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         PRIJAVA.OBRAT_ID,  '
      #9#9' TIP_PROSTOR.KATEGORIJA_ID, '
      '         PRIJAVA.TIP_GOST_ID,'
      '         PRIJAVA.TIP_PROGRAM_ID,'
      '         PRIJAVA.TIP_PK_ID,'
      '         GOST.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, GOST.TIP_GOST'
      'union'
      'select DATUM.DATUM,'
      '       REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      
        '       decode(REZERVACIJA.STATUS,'#39'T'#39','#39't'#39',REZERVACIJA.STATUS) as ' +
        'STATUS,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb'
      
        'from DATUM, REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_' +
        'STORITVE where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORIT' +
        'VE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >= :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON AND'
      '      DATUM.DATUM >= :OdDatum AND'
      '      DATUM.DATUM <= :DoDatum'
      'group by DATUM.DATUM,'
      '         REZERV_DOLOCILA.OBRAT_ID, '
      #9#9' TIP_PROSTOR.KATEGORIJA_ID, '
      '         REZERV_DOLOCILA.TIP_GOST_ID,'
      '         REZERV_DOLOCILA.TIP_PROGRAM_ID,'
      '         REZERV_DOLOCILA.TIP_PK_ID,'
      '         REZERV_DOLOCILA.DRZAVA_ID,'
      '         VRSTA_CENIKA.NAZIV, REZERVACIJA.STATUS'
      ')'
      'group by to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')),'
      '         OBRAT_ID, '
      '         KATEGORIJA_ID, '
      '         TIP_GOST_ID, '
      '         TIP_PROGRAM_ID, '
      '         TIP_PK_ID, '
      '         DRZAVA_ID, '
      '         CENIK'
      'union all'
      '('
      'select to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')) as DATUM,'
      '       PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        #9'   count(distinct decode(DATUM.DATUM - PRIJAVA.DAT_ODH, 0, NULL' +
        ', PREMESTITEV.PRIJAVA_ID )) as ST_GOSTOV'
      
        'from DATUM, PRIJAVA, PREMESTITEV, VRSTA_CENIKA, GOST, TIP_PROSTO' +
        'R'
      
        'where PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA an' +
        'd'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID an' +
        'd'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - PREMESTITEV.POGODBA_ID),1,:MaxP' +
        'ogCenik,PREMESTITEV.POGODBA_ID) = VRSTA_CENIKA.CENIK_ID(+) and'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) and'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID and'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (DATUM.DATUM BETWEEN Trunc' +
        '(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) and'
      '      PREMESTITEV.DAT_KON >= :OdDatum and'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DoDatum and'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 and'
      '      PREMESTITEV.VRSTA_STORITVE = 3 and'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' and'
      '      (nvl(PRIJAVA.SKUPINA_ID,0) = :Kred or 0 = :Kred) AND'
      '      PREMESTITEV.OBRAT_ID>=:OdObrat and'
      '      PREMESTITEV.OBRAT_ID<=:DoObrat and'
      '      DATUM.DATUM >= :OdDatum and'
      '      DATUM.DATUM <= :DoDatum'
      'group by to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')), '
      '       PRIJAVA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       PRIJAVA.TIP_GOST_ID, '
      '       PRIJAVA.TIP_PROGRAM_ID, '
      '       PRIJAVA.TIP_PK_ID, '
      '       GOST.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV'
      'union'
      'select to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')) as DATUM,'
      '       REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV as CENIK,'
      '       0 as Noc_D, 0 as Noc_T,'
      '       0 as Noc_U, 0 as Noc_P, 0 as Noc_R,'
      '       0 as Prihodi, 0.0 as Prom,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) ST_GOSTOV'
      
        'from REZERV_DOLOCILA, REZERVACIJA, (select * from REZERV_STORITV' +
        'E where REZERV_STORITVE.VRSTA_STORITVE = 3) REZERV_STORITVE,'
      '     VRSTA_CENIKA, TIP_PROSTOR'
      'where nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = 0 and'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA and'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D and'
      '      nvl(VRSTA_CENIKA.REC_ZDR,1) = 1 and'
      
        '      decode(SIGN(:MaxPogCenik - nvl(REZERV_STORITVE.POGODBA_ID,' +
        '999999)),1,:MaxPogCenik,nvl(REZERV_STORITVE.POGODBA_ID,999999)) ' +
        '= VRSTA_CENIKA.CENIK_ID(+) and'
      
        '      REZERV_DOLOCILA.REZERVACIJA_ID = REZERV_STORITVE.REZERVACI' +
        'JA_ID(+) and'
      
        '      REZERV_DOLOCILA.DOLOCILO_ID = REZERV_STORITVE.DOLOCILO_ID(' +
        '+) and'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' and'
      '      (REZERV_DOLOCILA.PARTNER_ID = :Kred or 0 = :Kred) AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat and'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat and'
      '      REZERV_DOLOCILA.DATUM_KON >  :OdDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DoDatum AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes'
      'group by to_date('#39'01'#39'||to_char(datum,'#39'mm.yyyy'#39')), '
      '       REZERV_DOLOCILA.OBRAT_ID, '
      #9'   TIP_PROSTOR.KATEGORIJA_ID, '
      '       REZERV_DOLOCILA.TIP_GOST_ID, '
      '       REZERV_DOLOCILA.TIP_PROGRAM_ID, '
      '       REZERV_DOLOCILA.TIP_PK_ID, '
      '       REZERV_DOLOCILA.DRZAVA_ID, '
      '       VRSTA_CENIKA.NAZIV*/'
      ')'
      
        ') N, STR_MESTO, TIP_GOST, TIP_PROGRAM, TIP_PRODKANAL, DRZAVA, KA' +
        'TEGORIJA'
      'where N.OBRAT_ID = STR_MESTO.STR_MESTO_ID(+) and'
      '      N.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID(+) and'
      '      N.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) and'
      '      N.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) and'
      '      N.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) and'
      '      N.DRZAVA_ID = DRZAVA.DRZAVA_ID(+)'
      'group by N.DATUM,'
      '       N.OBRAT_ID, STR_MESTO.NAZIV,'
      #9'   N.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '       N.TIP_GOST_ID, TIP_GOST.NAZIV,'
      '       N.TIP_PROGRAM_ID, TIP_PROGRAM.NAZIV,'
      '       N.TIP_PK_ID, TIP_PRODKANAL.NAZIV,'
      '       N.DRZAVA_ID, DRZAVA.OZNAKA,'
      '       N.CENIK'
      ''
      ') N'
      '')
    Left = 1000
    Top = 38
    ParamData = <
      item
        Name = 'MaxPogCenik'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Kred'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
end
