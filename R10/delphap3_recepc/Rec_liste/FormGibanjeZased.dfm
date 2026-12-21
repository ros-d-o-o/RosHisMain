object frmGibanjeZased: TfrmGibanjeZased
  Left = 24
  Top = 251
  Caption = 'Gibanje zasedenosti'
  ClientHeight = 644
  ClientWidth = 1182
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 625
    Width = 1182
    Height = 19
    Panels = <>
    ExplicitTop = 624
    ExplicitWidth = 1178
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1182
    Height = 213
    Align = alTop
    AutoSize = True
    BevelOuter = bvNone
    Padding.Bottom = 3
    TabOrder = 0
    ExplicitWidth = 1178
    object Label2: TLabel
      Left = 45
      Top = 39
      Width = 37
      Height = 16
      Alignment = taRightJustify
      Caption = 'Obrat:'
    end
    object Label4: TLabel
      Left = 14
      Top = 66
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 184
      Top = 64
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label7: TLabel
      Left = 25
      Top = 113
      Width = 55
      Height = 32
      Alignment = taRightJustify
      Caption = 'Oblika pregleda:'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 40
      Top = 188
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prika'#382'i:'
    end
    object Label9: TLabel
      Left = 38
      Top = 154
      Width = 42
      Height = 16
      Alignment = taRightJustify
      Caption = 'Prika'#382'i:'
    end
    object Label16: TLabel
      Left = 14
      Top = 91
      Width = 68
      Height = 16
      Alignment = taRightJustify
      Caption = 'Od skupine:'
    end
    object Label17: TLabel
      Left = 472
      Top = 66
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label18: TLabel
      Left = 559
      Top = 92
      Width = 67
      Height = 16
      Alignment = taRightJustify
      Caption = 'Do skupine:'
      Visible = False
    end
    object lblVezaniObrati: TLabel
      Left = 578
      Top = 37
      Width = 86
      Height = 16
      Caption = 'Vezani obrati'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rgPrikazK_N: TRadioGroup
      Left = 88
      Top = 184
      Width = 346
      Height = 26
      Columns = 3
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Skupni podatki'
        'Komerciala'
        'Najem')
      TabOrder = 9
    end
    object Panel1: TPanel
      Left = 88
      Top = 145
      Width = 841
      Height = 37
      TabOrder = 8
      object cbPonudbe: TCheckBox
        AlignWithMargins = True
        Left = 4
        Top = 4
        Width = 100
        Height = 29
        Align = alLeft
        Caption = 'Izlo'#269'i ponudbe'
        TabOrder = 0
      end
      object cbNepotrjene: TCheckBox
        AlignWithMargins = True
        Left = 110
        Top = 4
        Width = 189
        Height = 29
        Align = alLeft
        Caption = 'Izlo'#269'i nepotrjene rezervacije'
        TabOrder = 1
      end
      object cbZakup: TCheckBox
        AlignWithMargins = True
        Left = 438
        Top = 4
        Width = 108
        Height = 29
        Align = alLeft
        Caption = 'Prikaz zakupov'
        TabOrder = 2
        OnClick = cbZakupClick
      end
      object cbSum: TCheckBox
        AlignWithMargins = True
        Left = 552
        Top = 4
        Width = 82
        Height = 29
        Align = alLeft
        Caption = 'Sumarno'
        TabOrder = 3
        OnClick = cbZakupClick
      end
      object cbPromet: TCheckBox
        AlignWithMargins = True
        Left = 640
        Top = 4
        Width = 73
        Height = 29
        Align = alLeft
        Caption = 'Promet'
        TabOrder = 4
        OnClick = cbZakupClick
      end
      object cbInfo: TCheckBox
        AlignWithMargins = True
        Left = 305
        Top = 4
        Width = 127
        Height = 29
        Align = alLeft
        Caption = 'Izlo'#269'i informativne'
        TabOrder = 5
      end
      object cbKuhinja: TCheckBox
        AlignWithMargins = True
        Left = 719
        Top = 4
        Width = 66
        Height = 29
        Align = alLeft
        Caption = 'Obroki'
        TabOrder = 6
        OnClick = cbKuhinjaClick
      end
      object cbPrtljaga: TCheckBox
        AlignWithMargins = True
        Left = 791
        Top = 4
        Width = 73
        Height = 29
        Align = alLeft
        Caption = 'Prtljaga'
        TabOrder = 7
        OnClick = cbKuhinjaClick
      end
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 116
      Width = 1042
      Height = 26
      Columns = 8
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Sinteti'#269'no'
        'Po dr'#382'avah'
        'Po kategorijah'
        'Tipih prostorov'
        'Tipih gostov'
        'Tipih programov'
        'Prodaj. kanalih'
        'Po regijah')
      TabOrder = 7
      OnClick = rgOblikaClick
    end
    object EditDatumOd: TMaskEdit
      Left = 88
      Top = 61
      Width = 90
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
      OnExit = EditDatumExit
    end
    object EditDatumDo: TMaskEdit
      Left = 256
      Top = 61
      Width = 90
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
      OnExit = EditDatumExit
    end
    object cbObrat: TComboBox
      Left = 88
      Top = 34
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
    object edSif: TEdit
      Left = 935
      Top = 151
      Width = 43
      Height = 24
      ReadOnly = True
      TabOrder = 10
      Text = 'edSif'
      Visible = False
      OnKeyDown = edSifKeyDown
    end
    object edNaziv: TEdit
      Left = 984
      Top = 151
      Width = 217
      Height = 24
      Enabled = False
      TabOrder = 11
      Text = 'edNaziv'
      Visible = False
    end
    object edOdKred: TEdit
      Left = 88
      Top = 88
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 180
      Top = 88
      Width = 373
      Height = 24
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 632
      Top = 88
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 5
      Text = 'edDoKred'
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 723
      Top = 88
      Width = 407
      Height = 24
      Enabled = False
      TabOrder = 6
      Text = 'NazivDoKred'
      Visible = False
    end
    object pnlNaslov: TPanel
      Left = 0
      Top = 0
      Width = 1182
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Gibanje zasedenosti'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 12
      ExplicitWidth = 1178
    end
    object cbVsiVezaniObrati: TCheckBox
      Left = 440
      Top = 39
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 13
      OnClick = cbVsiVezaniObratiClick
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 589
    Width = 1182
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 588
    ExplicitWidth = 1178
    DesignSize = (
      1182
      36)
    object btnCancel: TBitBtn
      Left = 1101
      Top = 5
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      Spacing = 8
      TabOrder = 0
      ExplicitLeft = 1097
    end
    object btnTiskaj: TButton
      Left = 87
      Top = 5
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object BitBtn1: TButton
      Left = 6
      Top = 5
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object grdGibanje: TwwDBGrid
    Left = 0
    Top = 213
    Width = 1182
    Height = 320
    Selected.Strings = (
      'DATUM'#9'14'#9'Datum'#9#9
      'OZNAKA'#9'7'#9'Dr'#382'ava'#9#9
      'NAZIVKATEGOR'#9'30'#9'Kategorija'#9#9
      'NAZIVTIPPROST'#9'30'#9'Tip prostora'#9#9
      'NAZIVTIPGOST'#9'30'#9'Tip gosta'#9#9
      'NAZIVTIPPROG'#9'30'#9'Tip programa'#9#9
      'NAZIVPRODKANAL'#9'30'#9'Prodajni kanal'#9#9
      'REGIJA'#9'30'#9'REGIJA'#9'F'#9
      'S_SOB'#9'9'#9'Stanje sob'#9#9
      'O_SOB'#9'9'#9'Odhodi'#9#9
      'Ostane_sob'#9'9'#9'Ostane'#9#9
      'P_SOB'#9'9'#9'Prihodi'#9#9
      'ZAK_POLNI'#9'9'#9'Polni zak.'#9'F'#9
      'ZAK_SOB'#9'9'#9'Zakup'#9#9
      'Novo_sob'#9'9'#9'Novo stanje'#9#9
      'Prosto_sob'#9'9'#9'Proste sobe'#9'F'#9
      'Proc_sob'#9'9'#9'% zased.'#9#9
      'S_OSEB'#9'9'#9'Stanje oseb'#9#9
      'O_OSEB'#9'9'#9'Odhodi'#9#9
      'Ostane_oseb'#9'9'#9'Ostane'#9#9
      'P_OSEB'#9'9'#9'Prihodi'#9#9
      'ZAK_OSEB'#9'9'#9'Zakup'#9#9
      'Novo_oseb'#9'9'#9'Novo stanje'#9#9
      'Prosto_oseb'#9'10'#9'Proste no'#269'.'#9'F'#9
      'Proc_oseb'#9'9'#9'% zased.'#9#9)
    IniAttributes.Delimiter = ';;'
    IniAttributes.UnicodeIniFile = False
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsGibZased
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdGibanjeCalcCellColors
    OnEnter = grdGibanjeEnter
    ExplicitWidth = 1178
    ExplicitHeight = 319
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 533
    Width = 1182
    Height = 56
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 4
    ExplicitTop = 532
    ExplicitWidth = 1178
    object Label3: TLabel
      Left = 656
      Top = 6
      Width = 48
      Height = 16
      Caption = 'No'#269'itve'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 273
      Top = 6
      Width = 24
      Height = 16
      Caption = 'Sob'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 902
      Top = 6
      Width = 119
      Height = 16
      Caption = 'Predvideni promet'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 349
      Top = 6
      Width = 43
      Height = 16
      Caption = 'Prosto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 732
      Top = 6
      Width = 43
      Height = 16
      Caption = 'Prosto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 120
      Top = 26
      Width = 48
      Height = 16
      Caption = 'SKUPAJ'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 197
      Top = 6
      Width = 44
      Height = 16
      Caption = 'Prihodi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 580
      Top = 6
      Width = 44
      Height = 16
      Caption = 'Prihodi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 425
      Top = 6
      Width = 60
      Height = 16
      Caption = '% zased.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 805
      Top = 6
      Width = 60
      Height = 16
      Caption = '% zased.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object SkupGostov: TEdit
      Left = 656
      Top = 26
      Width = 70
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
      Text = 'SkupGostov'
    end
    object SkupSob: TEdit
      Left = 273
      Top = 26
      Width = 70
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
      Text = 'SkupSob'
    end
    object Skup_ProstoSob: TEdit
      Left = 349
      Top = 26
      Width = 70
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'Skup_ProstoSob'
    end
    object Skup_ProstoOseb: TEdit
      Left = 732
      Top = 26
      Width = 70
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Text = 'Skup_ProstoOseb'
    end
    object SkupPromet: TEdit
      Left = 900
      Top = 26
      Width = 121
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
      Text = 'SkupPromet'
    end
    object SkupS_prih: TEdit
      Left = 197
      Top = 26
      Width = 70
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
      Text = 'SkupS_prih'
    end
    object SkupG_prih: TEdit
      Left = 580
      Top = 26
      Width = 70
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
      Text = 'SkupG_prih'
    end
    object Skup_ProcSob: TEdit
      Left = 425
      Top = 26
      Width = 70
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      Text = 'Skup_ProcSob'
    end
    object Skup_ProcOseb: TEdit
      Left = 808
      Top = 26
      Width = 70
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      Text = 'Skup_ProcSob'
    end
  end
  object dsGibZased: TwwDataSource
    DataSet = sqlGibZased
    Left = 956
    Top = 44
  end
  object sqlGibZased: TFDQuery
    OnCalcFields = sqlGibZasedCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select INVERTI.DATUM,'
      '       DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'
      
        '       NVL(SubStr(REGIJA.NAZIV,1,30),'#39'_'#39'||DRZAVA.OZNAKA) as Regi' +
        'ja,'
      
        '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKatego' +
        'r,'
      
        '       TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipP' +
        'rost,'
      '       TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'
      
        '       TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipP' +
        'rog,'
      
        '       TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdK' +
        'anal,'
      
        '       count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI' +
        '), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREME' +
        'STITEV.PROSTOR_ID)))'
      
        '        + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,' +
        'PREMESTITEV.PROSTOR_ID,null)) as S_sob,'
      
        '       count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI' +
        '),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'
      
        '       count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PRE' +
        'MESTITEV.PROSTOR_ID,null)) as O_sob,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) a' +
        's S_oseb,'
      
        '       sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) a' +
        's P_oseb,'
      
        '       sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_ose' +
        'b,'
      '       sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0,'
      
        '                  decode(PREMESTITEV.VALUTA_ID,705,PREMESTITEV.C' +
        'ENA_SIT, PREMESTITEV.CENA_VLT*nvl(T.TECAJ,1)))) as Prom,'
      '       0.0 as All_sob, 0.0 as All_oseb,'
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Zak_polni, '
      '       0.0 as All_Zak_sob, 0.0 as All_Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb,'
      '       0.0 as O_prtljaga, 0.0 as P_prtljaga,'
      '       0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje'
      'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA, POSTA, REGIJA,'
      '     TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,'
      '     (SELECT TECAJ.VALUTA_ID,'
      '            decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '     '#9'               2,TECAJ.NAK_TEC_CEK,'
      '     '#9#9'       3,TECAJ.SRE_TEC,'
      '     '#9#9'       4,TECAJ.PRO_TEC_EFE,'
      '     '#9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '     FROM TECAJ, TECAJNICA'
      '     WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '           TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM' +
        ' TECAJNICA'
      '                                   WHERE DAT_VELJ_OD <= :Danes)'
      '     ) T'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      
        '      INVERTI.DATUM BETWEEN Trunc(PREMESTITEV.DAT_ZAC) AND PREME' +
        'STITEV.DAT_KON AND    /* ?? */'
      '      PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) AND'
      '      GOST.NAS_POSTA = POSTA.POSTA_ID(+) AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AN' +
        'D'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AN' +
        'D'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND'
      '      PREMESTITEV.DAT_KON >= :DatOd AND'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.PRIJAVLJEN <> '#39'S'#39' AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) )'
      'group by INVERTI.DATUM,'
      '         DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA, REGIJA.NAZIV,'
      '         KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      #9'     TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      #9#9' TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV'
      'union all'
      'select INVERTI.DATUM,'
      
        '       DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA, '#39'_'#39'||DRZAVA.OZNAKA as Reg' +
        'ija,'
      
        '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKatego' +
        'r,'
      
        '       TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipP' +
        'rost,'
      '       TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'
      
        '       TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV As NazivTipP' +
        'rog,'
      
        #9'   TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV as NazivProdKana' +
        'l,'
      
        '       sum((REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV' +
        '_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DO' +
        'LOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.K' +
        'OLIKO_SOB))) -'
      #9'   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9#9'  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCI' +
        'LA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.' +
        'KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '           ,0)) as S_sob,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '           ,0)) as P_sob,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '       ,0)) as O_sob,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,0,'
      
        #9'          (decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOC' +
        'ILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB)'
      #9#9#9'   * nvl(REZERV_DOLOCILA.CENA,10000)) -'
      
        #9'          (decode(Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLO' +
        'CILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLO' +
        'CILA.KORISTI_OSEB)'
      #9#9#9'   * nvl(REZERV_DOLOCILA.CENA,10000) * 0.5)'
      #9#9#9'  )) as Prom,'
      '       0.0 as All_sob, 0.0 as All_oseb,'
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Zak_polni, '
      '       0.0 as All_Zak_sob, 0.0 as All_Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb,'
      '       0.0 as O_prtljaga, 0.0 as P_prtljaga,'
      '       0.0 Zajtrki, 0.0 Kosila, 0.0 Vecerje'
      
        'from INVERTI,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,' +
        'TIP_PRODKANAL,'
      '     (SELECT REZERV_DOLOCILA.REZERVACIJA_ID,'
      '             REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS,'
      
        '             REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PR' +
        'OSTORA, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '             REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PR' +
        'OGRAM_ID, REZERV_DOLOCILA.TIP_PK_ID,'
      
        '             REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KO' +
        'N,'
      
        '             REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_' +
        'OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK,'
      '             RS.CENA'
      '      FROM REZERV_DOLOCILA,'
      '          (SELECT R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      
        '                  SUM(DECODE(R.VALUTA_ID, 705, R.CENA, R.CENA * ' +
        'NVL (T.TECAJ, 1) )) AS CENA'
      '           FROM'
      
        '          (select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITV' +
        'E.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID,'
      
        '                  SUM(CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA' +
        ') /'
      
        '                  DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,' +
        'CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITVE' +
        ',1,CENIK_SEST.KOLICINA,0))) as CENA'
      '           from REZERV_STORITVE,CENIK_SEST,CENIK_SESTAV_VR'
      
        '           where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_C' +
        'ENIK_AI'
      
        '             AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VAL' +
        'UTA_ID'
      '             AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI'
      
        '           group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORI' +
        'TVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID'
      '          ) R,'
      '          (SELECT TECAJ.VALUTA_ID,'
      '                 decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '                         2,TECAJ.NAK_TEC_CEK,'
      '                         3,TECAJ.SRE_TEC,'
      '                         4,TECAJ.PRO_TEC_EFE,'
      '                         TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '          FROM TECAJ, TECAJNICA'
      '          WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '                TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID)' +
        ' FROM TECAJNICA'
      
        '                                        WHERE DAT_VELJ_OD <= :Da' +
        'nes)'
      '          ) T'
      '         WHERE R.VALUTA_ID=T.VALUTA_ID(+)'
      '        GROUP BY R.REZERVACIJA_ID, R.DOLOCILO_ID) RS'
      
        '       WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RS.REZERVACIJA_ID(' +
        '+)'
      
        '         AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+)) RE' +
        'ZERV_DOLOCILA'
      
        'where inverti.prostor_id=0 and inverti.TIP_PROSTOR_ID=:TipP and ' +
        'inverti.OBRAT_ID = REZERV_DOLOCILA.OBRAT_ID AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON AND'
      '      REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D AND'
      #9'  REZERV_DOLOCILA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      '      REZERV_DOLOCILA.OBRAT_ID = :Obrat AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON'
      'group by INVERTI.DATUM,'
      '         DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'
      '         KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      #9'     TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV,'
      '         TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV')
    Left = 872
    Top = 38
    ParamData = <
      item
        Name = 'Tec_prm'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37334d
      end
      item
        Name = 'TipP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37334d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37346d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end>
    object sqlGibZasedDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 14
      FieldName = 'DATUM'
    end
    object sqlGibZasedOZNAKA: TStringField
      DisplayLabel = 'Dr'#382'ava'
      DisplayWidth = 7
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlGibZasedNAZIVKATEGOR: TStringField
      DisplayLabel = 'Kategorija'
      DisplayWidth = 30
      FieldName = 'NAZIVKATEGOR'
      Size = 30
    end
    object sqlGibZasedNAZIVTIPPROST: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPPROST'
      Size = 30
    end
    object sqlGibZasedNAZIVTIPGOST: TStringField
      DisplayLabel = 'Tip gosta'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPGOST'
      Size = 30
    end
    object sqlGibZasedNAZIVTIPPROG: TStringField
      DisplayLabel = 'Tip programa'
      DisplayWidth = 30
      FieldName = 'NAZIVTIPPROG'
      Size = 30
    end
    object sqlGibZasedNAZIVPRODKANAL: TStringField
      DisplayLabel = 'Prodajni kanal'
      DisplayWidth = 30
      FieldName = 'NAZIVPRODKANAL'
      Size = 30
    end
    object sqlGibZasedREGIJA: TStringField
      DisplayWidth = 30
      FieldName = 'REGIJA'
      Size = 30
    end
    object sqlGibZasedS_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Stanje sob'
      DisplayWidth = 9
      FieldName = 'S_SOB'
    end
    object sqlGibZasedO_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Odhodi'
      DisplayWidth = 9
      FieldName = 'O_SOB'
    end
    object sqlGibZasedOstane_sob: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Ostane'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Ostane_sob'
      Calculated = True
    end
    object sqlGibZasedP_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prihodi'
      DisplayWidth = 9
      FieldName = 'P_SOB'
    end
    object sqlGibZasedZAK_POLNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Polni zak.'
      DisplayWidth = 9
      FieldName = 'ZAK_POLNI'
    end
    object sqlGibZasedZAK_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      DisplayWidth = 9
      FieldName = 'ZAK_SOB'
    end
    object sqlGibZasedNovo_sob: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Novo stanje'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Novo_sob'
      Calculated = True
    end
    object sqlGibZasedProsto_sob: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Proste sobe'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Prosto_sob'
      Calculated = True
    end
    object sqlGibZasedProc_sob: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zased.'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Proc_sob'
      DisplayFormat = '##,###,##0 %'
      Calculated = True
    end
    object sqlGibZasedS_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Stanje oseb'
      DisplayWidth = 9
      FieldName = 'S_OSEB'
    end
    object sqlGibZasedO_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Odhodi'
      DisplayWidth = 9
      FieldName = 'O_OSEB'
    end
    object sqlGibZasedOstane_oseb: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Ostane'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Ostane_oseb'
      Calculated = True
    end
    object sqlGibZasedP_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prihodi'
      DisplayWidth = 9
      FieldName = 'P_OSEB'
    end
    object sqlGibZasedZAK_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zakup'
      DisplayWidth = 9
      FieldName = 'ZAK_OSEB'
    end
    object sqlGibZasedNovo_oseb: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Novo stanje'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Novo_oseb'
      Calculated = True
    end
    object sqlGibZasedProsto_oseb: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Proste no'#269'.'
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Prosto_oseb'
      Calculated = True
    end
    object sqlGibZasedProc_oseb: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zased.'
      DisplayWidth = 9
      FieldKind = fkCalculated
      FieldName = 'Proc_oseb'
      DisplayFormat = '##,###,##0 %'
      Calculated = True
    end
    object sqlGibZasedPROM: TFloatField
      DisplayLabel = 'Promet'
      DisplayWidth = 16
      FieldName = 'PROM'
      Visible = False
      DisplayFormat = '##,###,##0.00'
    end
    object sqlGibZasedDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlGibZasedTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlGibZasedTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlGibZasedTIP_PROGRAM_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlGibZasedTIP_PK_ID: TFloatField
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object sqlGibZasedKAP_SOB: TFloatField
      FieldName = 'KAP_SOB'
      Visible = False
    end
    object sqlGibZasedKAP_OSEB: TFloatField
      FieldName = 'KAP_OSEB'
      Visible = False
    end
    object sqlGibZasedKATEGORIJA_ID: TFloatField
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlGibZasedALL_SOB: TFloatField
      FieldName = 'ALL_SOB'
      Visible = False
    end
    object sqlGibZasedALL_OSEB: TFloatField
      FieldName = 'ALL_OSEB'
      Visible = False
    end
    object sqlGibZasedALL_ZAK_SOB: TFloatField
      FieldName = 'ALL_ZAK_SOB'
      Visible = False
    end
    object sqlGibZasedALL_ZAK_OSEB: TFloatField
      FieldName = 'ALL_ZAK_OSEB'
      Visible = False
    end
    object sqlGibZasedZAJTRKI: TFloatField
      DisplayLabel = 'Zajtrki'
      DisplayWidth = 6
      FieldName = 'ZAJTRKI'
      Origin = 'ZAJTRKI'
    end
    object sqlGibZasedKOSILA: TFloatField
      DisplayLabel = 'Kosila'
      DisplayWidth = 6
      FieldName = 'KOSILA'
      Origin = 'KOSILA'
    end
    object sqlGibZasedVECERJE: TFloatField
      DisplayLabel = 'Ve'#269'erje'
      DisplayWidth = 6
      FieldName = 'VECERJE'
      Origin = 'VECERJE'
    end
    object sqlGibZasedO_PRTLJAGA: TFloatField
      DisplayLabel = 'Prtlj. odhodi'
      FieldName = 'O_PRTLJAGA'
      Origin = 'O_PRTLJAGA'
    end
    object sqlGibZasedP_PRTLJAGA: TFloatField
      DisplayLabel = 'Prtlj. prihodi'
      FieldName = 'P_PRTLJAGA'
      Origin = 'P_PRTLJAGA'
    end
  end
  object sqlGib_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '--- popravljen'
      ''
      'select ZAS.DATUM,'
      '       ZAS.S_sob, ZAS.P_sob, ZAS.O_sob,'
      '       ZAS.S_oseb, ZAS.P_oseb, ZAS.O_oseb, ZAS.Prom,'
      '       ZAS.ZAK_SOB, ZAS.ZAK_OSEB,'
      '       KAP.KAP_SOB as Kap_sob, KAP.KAP_OSEB as Kap_oseb'
      'from ('
      'select DATUM,'
      
        '       SUM(S_sob) as S_sob, SUM(P_sob) as P_sob, SUM(O_sob) as O' +
        '_sob,'
      
        '       SUM(S_oseb) as S_oseb, SUM(P_oseb) as P_oseb, SUM(O_oseb)' +
        ' as O_oseb,'
      '       SUM(Prom) as Prom,'
      '       0.0 as Zak_sob, 0.0 as Zak_oseb'
      'from ('
      'select INVERTI.DATUM,'
      '       DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'
      
        '       NVL(SubStr(REGIJA.NAZIV,1,30),'#39'_'#39'||DRZAVA.OZNAKA) as Regi' +
        'ja,'
      
        '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKatego' +
        'r,'
      
        '       TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipP' +
        'rost,'
      '       TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'
      
        '       TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV as NazivTipP' +
        'rog,'
      
        '       count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI' +
        '), 0, null, decode(INVERTI.DATUM-PRIJAVA.DAT_ODH, 0, null, PREME' +
        'STITEV.PROSTOR_ID)))'
      
        '        + count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,' +
        'PREMESTITEV.PROSTOR_ID,null)) as S_sob,'
      
        '       count(distinct decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI' +
        '),0,PREMESTITEV.PROSTOR_ID,null)) as P_sob,'
      
        '       count(distinct decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,PRE' +
        'MESTITEV.PROSTOR_ID,null)) as O_sob,'
      '       count(distinct PREMESTITEV.PRIJAVA_ID) -'
      
        '       sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) a' +
        's S_oseb,'
      
        '       sum(decode(INVERTI.DATUM-Trunc(PRIJAVA.DAT_PRI),0,1,0)) a' +
        's P_oseb,'
      
        '       sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,1,0)) as O_ose' +
        'b,'
      '       sum(decode(INVERTI.DATUM-PRIJAVA.DAT_ODH,0,0,'
      
        '                  decode(PREMESTITEV.VALUTA_ID,705,PREMESTITEV.C' +
        'ENA_SIT, PREMESTITEV.CENA_VLT*nvl(T.TECAJ,1)))) as Prom,'
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb'
      'from INVERTI,PREMESTITEV,PRIJAVA,GOST,DRZAVA, POSTA, REGIJA,'
      '     TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'
      '     (SELECT TECAJ.VALUTA_ID,'
      '            decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '     '#9'               2,TECAJ.NAK_TEC_CEK,'
      '     '#9#9'       3,TECAJ.SRE_TEC,'
      '     '#9#9'       4,TECAJ.PRO_TEC_EFE,'
      '     '#9#9'       TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '     FROM TECAJ, TECAJNICA'
      '     WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '           TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID) FROM' +
        ' TECAJNICA'
      '                                   WHERE DAT_VELJ_OD <= :Danes)'
      '     ) T'
      'where PREMESTITEV.VALUTA_ID = T.VALUTA_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '--      PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      POSTA.REGIJA_ID = REGIJA.REGIJA_ID(+) AND'
      '      GOST.NAS_POSTA = POSTA.POSTA_ID(+) AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      
        '      PREMESTITEV.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA AN' +
        'D'
      
        '      PREMESTITEV.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID AN' +
        'D'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND'
      
        '      ( (PREMESTITEV.STATUS = '#39'N'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON-1)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'B'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC)+1 AND PREMESTITEV.DAT_KON)) OR'
      
        '        (PREMESTITEV.STATUS = '#39'A'#39' AND (INVERTI.DATUM BETWEEN Tru' +
        'nc(PREMESTITEV.DAT_ZAC) AND PREMESTITEV.DAT_KON)) ) AND'
      '      PREMESTITEV.DAT_KON >= :DatOd AND'
      '      Trunc(PREMESTITEV.DAT_ZAC) <= :DatDo AND'
      '--     AND premestitev.prijavljen <> '#39'S'#39
      '      premestitev.prijavljen in ('#39'N'#39','#39'D'#39') AND'
      '      premestitev.vrsta_prostora = 0 AND'
      '      premestitev.vrsta_storitve = 3 AND'
      '      premestitev.obrat_id = inverti.obrat_id AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      '      inverti.prostor_id = 0 AND'
      '      inverti.tip_prostor_id = :TipP AND'
      '      inverti.obrat_id = :Obrat'
      'group by INVERTI.DATUM,'
      '         DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA, REGIJA.NAZIV,'
      '         KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      '         TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV'
      'union all'
      'select INVERTI.DATUM,'
      
        '       DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA, '#39'_'#39'||DRZAVA.OZNAKA as Reg' +
        'ija,'
      
        '       KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV as NazivKatego' +
        'r,'
      
        '       TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV as NazivTipP' +
        'rost,'
      '       TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV as NazivTipGost,'
      
        '       TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV As NazivTipP' +
        'rog,'
      
        '       sum((REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV' +
        '_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DO' +
        'LOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'              (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOLOCILA.K' +
        'OLIKO_SOB))) -'
      #9'   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9#9'  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign(REZERV_DOLOCI' +
        'LA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,REZERV_DOLOCILA.' +
        'KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '           ,0)) as S_sob,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '           ,0)) as P_sob,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                  (REZERV_DOLOCILA.KOLIKO_SOB- Round(decode(sign' +
        '(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KORISTI_OSEB),-1,RE' +
        'ZERV_DOLOCILA.KOLIKO_OSEB,REZERV_DOLOCILA.KORISTI_OSEB) /'
      
        #9#9#9#9'                     (REZERV_DOLOCILA.KOLIKO_OSEB/REZERV_DOL' +
        'OCILA.KOLIKO_SOB)))'
      '       ,0)) as O_sob,'
      
        '       sum(decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB) -'
      #9'   decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as S_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as P_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        #9'          decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB),'
      #9#9'  0)) as O_oseb,'
      '       sum(decode(INVERTI.DATUM-REZERV_DOLOCILA.DATUM_KON,0,0,'
      
        #9'          (decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOC' +
        'ILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB)'
      #9#9#9'   * nvl(REZERV_DOLOCILA.CENA,10000)) -'
      
        #9'          (decode(Sign(REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLO' +
        'CILA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OTROK-REZERV_DOLO' +
        'CILA.KORISTI_OSEB)'
      #9#9#9'   * nvl(REZERV_DOLOCILA.CENA,10000) * 0.5)'
      #9#9#9'  )) as Prom,'
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb'
      'from INVERTI,DRZAVA,TIP_PROSTOR,KATEGORIJA,TIP_GOST,TIP_PROGRAM,'
      '     (SELECT REZERV_DOLOCILA.REZERVACIJA_ID,'
      '             REZERV_DOLOCILA.OBRAT_ID, REZERV_DOLOCILA.STATUS,'
      
        '             REZERV_DOLOCILA.DRZAVA_ID, REZERV_DOLOCILA.VRSTA_PR' +
        'OSTORA, REZERV_DOLOCILA.TIP_PROSTORA,'
      
        '             REZERV_DOLOCILA.TIP_GOST_ID, REZERV_DOLOCILA.TIP_PR' +
        'OGRAM_ID,'
      
        '             REZERV_DOLOCILA.DATUM_ZAC, REZERV_DOLOCILA.DATUM_KO' +
        'N,'
      
        '             REZERV_DOLOCILA.KOLIKO_SOB, REZERV_DOLOCILA.KOLIKO_' +
        'OSEB, REZERV_DOLOCILA.KORISTI_OSEB,REZERV_DOLOCILA.KOLIKO_OTROK,'
      '             RS.CENA'
      '      FROM REZERV_DOLOCILA,'
      '          (SELECT R.REZERVACIJA_ID, R.DOLOCILO_ID,'
      
        '                  SUM(DECODE(R.VALUTA_ID, 705, R.CENA, R.CENA * ' +
        'NVL (T.TECAJ, 1) )) AS CENA'
      '           FROM'
      
        '          (select REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORITV' +
        'E.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID,'
      
        '                  SUM(CENIK_SEST.KOLICINA * CENIK_SESTAV_VR.CENA' +
        ') /'
      
        '                  DECODE(SUM(DECODE(CENIK_SEST.VRSTA_STORITVE,1,' +
        'CENIK_SEST.KOLICINA,0)),0,1,SUM(DECODE(CENIK_SEST.VRSTA_STORITVE' +
        ',1,CENIK_SEST.KOLICINA,0))) as CENA'
      '           from REZERV_STORITVE,CENIK_SEST,CENIK_SESTAV_VR'
      
        '           where CENIK_SEST.SES_CENIK_AI = CENIK_SESTAV_VR.SES_C' +
        'ENIK_AI'
      
        '             AND REZERV_STORITVE.VALUTA_ID = CENIK_SESTAV_VR.VAL' +
        'UTA_ID'
      '             AND REZERV_STORITVE.CENIK_AI = CENIK_SEST.CENIK_AI'
      
        '           group by REZERV_STORITVE.REZERVACIJA_ID, REZERV_STORI' +
        'TVE.DOLOCILO_ID, REZERV_STORITVE.VALUTA_ID'
      '          ) R,'
      '          (SELECT TECAJ.VALUTA_ID,'
      '                 decode(:Tec_prm,1,TECAJ.NAK_TEC_EFE,'
      '                         2,TECAJ.NAK_TEC_CEK,'
      '                         3,TECAJ.SRE_TEC,'
      '                         4,TECAJ.PRO_TEC_EFE,'
      '                         TECAJ.PRO_TEC_CEK) / TECAJ.EM as Tecaj'
      '          FROM TECAJ, TECAJNICA'
      '          WHERE TECAJNICA.TECAJNICA_ID=TECAJ.TECAJNICA_ID AND'
      
        '                TECAJNICA.TECAJNICA_ID=(SELECT MAX(TECAJNICA_ID)' +
        ' FROM TECAJNICA'
      
        '                                        WHERE DAT_VELJ_OD <= :Da' +
        'nes)'
      '          ) T'
      '         WHERE R.VALUTA_ID=T.VALUTA_ID(+)'
      '        GROUP BY R.REZERVACIJA_ID, R.DOLOCILO_ID) RS'
      
        '       WHERE REZERV_DOLOCILA.REZERVACIJA_ID = RS.REZERVACIJA_ID(' +
        '+)'
      
        '         AND REZERV_DOLOCILA.DOLOCILO_ID = RS.DOLOCILO_ID(+)) RE' +
        'ZERV_DOLOCILA'
      'where REZERV_DOLOCILA.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      TIP_PROSTOR.KATEGORIJA_ID = KATEGORIJA.KATEGORIJA_ID AND'
      
        '      nvl(REZERV_DOLOCILA.VRSTA_PROSTORA,0) = TIP_PROSTOR.VRSTA_' +
        'PROSTORA AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'AND'
      '      REZERV_DOLOCILA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      
        '      REZERV_DOLOCILA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_I' +
        'D AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatOd AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatDo AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :Danes AND'
      
        '      INVERTI.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV' +
        '_DOLOCILA.DATUM_KON AND'
      '      REZERV_DOLOCILA.OBRAT_ID = inverti.obrat_id AND'
      '      inverti.datum >= :DatOd AND'
      '      inverti.datum <= :DatDo AND'
      '      inverti.prostor_id = 0 AND'
      '      inverti.tip_prostor_id = :TipP AND'
      '      inverti.obrat_id = :Obrat'
      'group by INVERTI.DATUM,'
      '         DRZAVA.DRZAVA_ID,DRZAVA.OZNAKA,'
      '         KATEGORIJA.KATEGORIJA_ID, KATEGORIJA.NAZIV,'
      #9' TIP_PROSTOR.TIP_PROSTOR_ID,TIP_PROSTOR.NAZIV,'
      '         TIP_GOST.TIP_GOST_ID,TIP_GOST.NAZIV,'
      '         TIP_PROGRAM.TIP_PROGRAM_ID,TIP_PROGRAM.NAZIV'
      ') Z'
      'group by DATUM'
      ') ZAS, ('
      
        '  select DATUM, sum(KAPACITETA) as KAP_SOB, sum(KAPACITETA*KAPAC' +
        'ITETA_L) as KAP_OSEB'
      '  from inverti'
      '  where PROSTOR_ID=0'
      '    and DATUM >= :DatOd'
      '    and DATUM <= :DatDo'
      '    and OBRAT_ID = :OBRAT'
      '  group by DATUM'
      ') KAP'
      'where ZAS.DATUM = KAP.DATUM'
      'order by ZAS.DATUM')
    Left = 1024
    Top = 36
    ParamData = <
      item
        Name = 'Tec_prm'
        ParamType = ptInput
      end
      item
        Name = 'Danes'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37334d
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37334d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37346d
      end
      item
        Name = 'TipP'
        ParamType = ptInput
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end>
  end
  object sqlKuhinja: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with podatki2 as'
      '('
      '  select DATUM,'
      '         sum(KOLICINA_Z) as zajtrki,'
      '         sum(KOLICINA_K) as kosila,'
      '         sum(KOLICINA_V) as vecerje,'
      '         0 zajtrki_otr, 0 kosila_otr, 0 vecerje_otr'
      
        '--         sum(case when KUHINJA_ID  =:obratId then KOLICINA_Z e' +
        'lse 0 end) as zajtrki,'
      
        '--         sum(case when KUHINJA_ID  =:obratId then KOLICINA_Z_O' +
        ' else 0 end) as zajtrki_otr,'
      
        '--         sum(case when KUHINJA_ID_K=:obratId then KOLICINA_K e' +
        'lse 0 end) as kosila,'
      
        '--         sum(case when KUHINJA_ID_K=:obratId then KOLICINA_K_O' +
        ' else 0 end) as kosila_otr,'
      
        '--         sum(case when KUHINJA_ID_V=:obratId then KOLICINA_V e' +
        'lse 0 end) as vecerje,'
      
        '--         sum(case when KUHINJA_ID_V=:obratId then KOLICINA_V_O' +
        ' else 0 end) as vecerje_otr'
      '  from KUHINJA_NAPOVED'
      '  where DATUM between :DatOd and :DatDo --and'
      
        '--          (case when Kolicina_Z=0 then 0 else KUHINJA_ID end =' +
        ' :obratId'
      
        '--             or case when Kolicina_K=0 then 0 else KUHINJA_ID_' +
        'K end = :obratId'
      
        '--             or case when Kolicina_V=0 then 0 else KUHINJA_ID_' +
        'V end = :obratId)'
      '      and OBRAT_ID = :Obrat'
      '  group by DATUM,TIP_OBROKA_V,TIP_OBROKA_K,TIP_OBROKA_Z'
      '), podatki as'
      '('
      'select DATUM,'
      '       sum(zajtrki) zajtrki,'
      '       sum(zajtrki_otr) zajtrki_otr,'
      '       sum(kosila) kosila,'
      '       sum(kosila_otr) kosila_otr,'
      '       sum(vecerje) vecerje,'
      '       sum(vecerje_otr) vecerje_otr'
      'from'
      '('
      'select DATUM,'
      '       zajtrki,'
      '       zajtrki_otr,'
      '       0.0 kosila,'
      '       0.0 kosila_otr,'
      '       0.0 vecerje,'
      '       0.0 vecerje_otr'
      'from podatki2'
      'where zajtrki<>0'
      'union all'
      'select DATUM,'
      '       0.0 zajtrki,'
      '       0.0 zajtrki_otr,'
      '       kosila,'
      '       kosila_otr,'
      '       0.0 vecerje,'
      '       0.0 vecerje_otr'
      'from podatki2'
      'where kosila<>0'
      'union all'
      'select DATUM,'
      '       0.0 zajtrki,'
      '       0.0 zajtrki_otr,'
      '       0.0 kosila,'
      '       0.0 kosila_otr,'
      '       vecerje,'
      '       vecerje_otr'
      'from podatki2'
      'where vecerje<>0'
      ')'
      'group by DATUM'
      ')'
      'select DATUM as Datum,'
      '       zajtrki as Zajtrki,'
      '       kosila as Kosila,'
      '       vecerje as Vecerje'
      'from podatki'
      '')
    Left = 1088
    Top = 36
    ParamData = <
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37334d
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37346d
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end>
  end
end
