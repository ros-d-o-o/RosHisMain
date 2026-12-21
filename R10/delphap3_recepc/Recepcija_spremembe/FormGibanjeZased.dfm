object frmGibanjeZased: TfrmGibanjeZased
  Left = 24
  Top = 251
  Width = 1158
  Height = 425
  Caption = 'frmGibanjeZased'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 379
    Width = 1150
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1150
    Height = 180
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 264
      Top = 8
      Width = 144
      Height = 13
      Caption = 'GIBANJE ZASEDENOSTI'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 55
      Top = 36
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'Obrat'
    end
    object Label4: TLabel
      Left = 29
      Top = 57
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Od datuma'
    end
    object Label5: TLabel
      Left = 209
      Top = 57
      Width = 52
      Height = 13
      Caption = 'Do datuma'
    end
    object Label7: TLabel
      Left = 7
      Top = 104
      Width = 74
      Height = 13
      Alignment = taRightJustify
      Caption = 'Oblika pregleda'
    end
    object Label6: TLabel
      Left = 50
      Top = 159
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prika~i'
    end
    object Label9: TLabel
      Left = 50
      Top = 131
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Prika~i'
    end
    object Label16: TLabel
      Left = 27
      Top = 78
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Od skupine'
    end
    object Label17: TLabel
      Left = 364
      Top = 78
      Width = 63
      Height = 13
      Caption = '(F2 - seznam)'
    end
    object Label18: TLabel
      Left = 513
      Top = 78
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Do skupine'
      Visible = False
    end
    object rgPrikazK_N: TRadioGroup
      Left = 88
      Top = 145
      Width = 297
      Height = 33
      Columns = 3
      ItemIndex = 0
      Items.Strings = (
        'Skupni podatki'
        'Komerciala'
        'Najem')
      TabOrder = 9
    end
    object Panel1: TPanel
      Left = 88
      Top = 122
      Width = 581
      Height = 29
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 8
      object cbPonudbe: TCheckBox
        Left = 8
        Top = 6
        Width = 97
        Height = 17
        Caption = 'Izloi ponudbe'
        TabOrder = 0
      end
      object cbNepotrjene: TCheckBox
        Left = 104
        Top = 6
        Width = 153
        Height = 17
        Caption = 'Izloi nepotrjene rezervacije'
        TabOrder = 1
      end
      object cbZakup: TCheckBox
        Left = 294
        Top = 6
        Width = 92
        Height = 17
        Caption = 'Prikaz zakupov'
        TabOrder = 2
        OnClick = cbZakupClick
      end
      object cbSum: TCheckBox
        Left = 389
        Top = 6
        Width = 90
        Height = 17
        Caption = 'Sumarno'
        TabOrder = 3
        OnClick = cbZakupClick
      end
      object cbPromet: TCheckBox
        Left = 484
        Top = 6
        Width = 90
        Height = 17
        Caption = 'Promet'
        TabOrder = 4
        OnClick = cbZakupClick
      end
    end
    object rgOblika: TRadioGroup
      Left = 88
      Top = 90
      Width = 770
      Height = 33
      Columns = 8
      ItemIndex = 0
      Items.Strings = (
        'Sintetino'
        'Po dr~avah'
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
      Top = 53
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 1
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object EditDatumDo: TMaskEdit
      Left = 265
      Top = 53
      Width = 81
      Height = 21
      AutoSelect = False
      EditMask = '!99/99/0000;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      TabOrder = 2
      Text = '  .  .    '
      OnExit = EditDatumExit
    end
    object cbObrat: TComboBox
      Left = 88
      Top = 32
      Width = 258
      Height = 21
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 13
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratChange
    end
    object edSif: TEdit
      Left = 864
      Top = 99
      Width = 30
      Height = 21
      ReadOnly = True
      TabOrder = 10
      Text = 'edSif'
      Visible = False
      OnKeyDown = edSifKeyDown
    end
    object edNaziv: TEdit
      Left = 897
      Top = 99
      Width = 157
      Height = 21
      Enabled = False
      TabOrder = 11
      Text = 'edNaziv'
      Visible = False
    end
    object edOdKred: TEdit
      Left = 88
      Top = 74
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 136
      Top = 74
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 4
      Text = 'NazivOdKred'
    end
    object edDoKred: TEdit
      Left = 574
      Top = 74
      Width = 45
      Height = 21
      ReadOnly = True
      TabOrder = 5
      Text = 'edDoKred'
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 622
      Top = 74
      Width = 210
      Height = 21
      Enabled = False
      TabOrder = 6
      Text = 'NazivDoKred'
      Visible = False
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 339
    Width = 1150
    Height = 40
    Align = alBottom
    TabOrder = 2
    object btnCancel: TBitBtn
      Left = 449
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkCancel
    end
    object btnTiskaj: TBitBtn
      Left = 310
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
    object BitBtn1: TBitBtn
      Left = 218
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Excel'
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        77777777777777700000000000000006666008888888806EEF0770E6666606EE
        F077770E66606EEF06077770E606EEF000077777006EEF077777777706EEF007
        777777706EEF068077777706EEF0E6680777706EEF070E6680770FFFF07770EE
        EE07000007777700000777777777777777777777777777777777}
    end
  end
  object grdGibanje: TwwDBGrid
    Left = 0
    Top = 180
    Width = 1150
    Height = 103
    Selected.Strings = (
      'DATUM'#9'14'#9'Datum'
      'OZNAKA'#9'7'#9'Dr~ava'
      'NAZIVKATEGOR'#9'30'#9'Kategorija'
      'NAZIVTIPPROST'#9'30'#9'Tip prostora'
      'NAZIVTIPGOST'#9'30'#9'Tip gosta'
      'NAZIVTIPPROG'#9'30'#9'Tip programa'
      'NAZIVPRODKANAL'#9'30'#9'Prodajni kanal'
      'S_SOB'#9'9'#9'Stanje sob'
      'O_SOB'#9'9'#9'Odhodi'
      'Ostane_sob'#9'9'#9'Ostane'
      'P_SOB'#9'9'#9'Prihodi'
      'ZAK_SOB'#9'9'#9'Zakup'
      'Novo_sob'#9'9'#9'Novo stanje'
      'Proc_sob'#9'9'#9'% zased.'
      'S_OSEB'#9'9'#9'Stanje oseb'
      'O_OSEB'#9'9'#9'Odhodi'
      'Ostane_oseb'#9'9'#9'Ostane'
      'P_OSEB'#9'9'#9'Prihodi'
      'ZAK_OSEB'#9'9'#9'Zakup'
      'Novo_oseb'#9'9'#9'Novo stanje'
      'Proc_oseb'#9'9'#9'% zased.')
    TitleColor = clBtnFace
    FixedCols = 0
    ShowHorzScrollBar = True
    Align = alClient
    DataSource = dsGibZased
    TabOrder = 1
    TitleAlignment = taLeftJustify
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 1
    TitleButtons = False
    OnCalcCellColors = grdGibanjeCalcCellColors
    OnEnter = grdGibanjeEnter
    IndicatorColor = icBlack
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 283
    Width = 1150
    Height = 56
    Align = alBottom
    TabOrder = 4
    object Label3: TLabel
      Left = 690
      Top = 10
      Width = 45
      Height = 13
      Caption = 'Noitve'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 331
      Top = 10
      Width = 23
      Height = 13
      Caption = 'Sob'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 844
      Top = 10
      Width = 103
      Height = 13
      Caption = 'Predvideni promet'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 389
      Top = 10
      Width = 51
      Height = 13
      Caption = '% zased.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 748
      Top = 10
      Width = 51
      Height = 13
      Caption = '% zased.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 192
      Top = 32
      Width = 48
      Height = 13
      Caption = 'SKUPAJ'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 273
      Top = 10
      Width = 40
      Height = 13
      Caption = 'Prihodi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 632
      Top = 10
      Width = 40
      Height = 13
      Caption = 'Prihodi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object SkupGostov: TEdit
      Left = 688
      Top = 28
      Width = 55
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      Text = 'SkupGostov'
    end
    object SkupSob: TEdit
      Left = 329
      Top = 28
      Width = 55
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'SkupSob'
    end
    object Skup_ProcSob: TEdit
      Left = 387
      Top = 28
      Width = 55
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Text = 'Skup_ProcSob'
    end
    object Skup_ProcOseb: TEdit
      Left = 746
      Top = 28
      Width = 55
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Text = 'Skup_ProcSob'
    end
    object SkupPromet: TEdit
      Left = 842
      Top = 28
      Width = 100
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
      Text = 'SkupPromet'
    end
    object SkupS_prih: TEdit
      Left = 271
      Top = 28
      Width = 55
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Text = 'SkupS_prih'
    end
    object SkupG_prih: TEdit
      Left = 630
      Top = 28
      Width = 55
      Height = 21
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      Text = 'SkupG_prih'
    end
  end
  object dsGibZased: TwwDataSource
    DataSet = sqlGibZased
    Left = 508
    Top = 12
  end
  object sqlGibZased: TFDQuery
    OnCalcFields = sqlGibZasedCalcFields
    ConnectionName = 'DBRECEPC'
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
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb'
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
      '       0.0 as Zak_sob, 0.0 as Zak_oseb,'
      '       0.0 as Kap_sob, 0.0 as Kap_oseb'
      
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
      '         TIP_PRODKANAL.TIP_PK_ID,TIP_PRODKANAL.NAZIV'
      '')
    Params.Data = {
      01001100075465635F70726D000304000300000000010544616E6573000B0800
      0000A09AE1B7CC420001045469705000030400010000000001054461744F6400
      0B08000000A09AE1B7CC42000105446174446F000B08000000C88000B8CC4200
      01054461744F64000B08000000A09AE1B7CC42000105446174446F000B080000
      00C88000B8CC420001054F627261740003040033460F000001075465635F7072
      6D000304000300000000010544616E6573000B08000000A09AE1B7CC42000104
      5469705000030400010000000001054461744F64000B08000000A09AE1B7CC42
      000105446174446F000B08000000C88000B8CC420001054461744F64000B0800
      0000A09AE1B7CC42000105446174446F000B08000000C88000B8CC4200010544
      616E6573000B08000000A09AE1B7CC420001054F627261740003040033460F00
      0001}
    ValidateWithMask = True
    Left = 432
    Top = 14
    object sqlGibZasedDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 14
      FieldName = 'DATUM'
    end
    object sqlGibZasedOZNAKA: TStringField
      DisplayLabel = 'Dr~ava'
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
      FieldName = 'Ostane_sob'
      Calculated = True
    end
    object sqlGibZasedP_SOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prihodi'
      DisplayWidth = 9
      FieldName = 'P_SOB'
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
      FieldName = 'Novo_sob'
      Calculated = True
    end
    object sqlGibZasedProc_sob: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zased.'
      DisplayWidth = 9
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
      FieldName = 'Novo_oseb'
      Calculated = True
    end
    object sqlGibZasedProc_oseb: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = '% zased.'
      DisplayWidth = 9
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
    Params.Data = {
      01001400075465635F70726D000000000544616E6573000B08000000A09AE1B7
      CC420001054461744F64000B08000000A09AE1B7CC42000105446174446F000B
      08000000C88000B8CC420001054461744F64000B08000000A09AE1B7CC420001
      05446174446F000B08000000C88000B8CC420001045469705000000000054F62
      7261740003040033460F000001075465635F70726D000000000544616E657300
      0B08000000A09AE1B7CC420001054461744F64000B08000000A09AE1B7CC4200
      0105446174446F000B08000000C88000B8CC4200010544616E6573000B080000
      00A09AE1B7CC420001054461744F64000B08000000A09AE1B7CC420001054461
      74446F000B08000000C88000B8CC420001045469705000000000054F62726174
      0003040033460F000001054461744F64000B08000000A09AE1B7CC4200010544
      6174446F000B08000000C88000B8CC420001054F627261740003040033460F00
      0001}
    ValidateWithMask = True
    Left = 576
    Top = 12
  end
end
