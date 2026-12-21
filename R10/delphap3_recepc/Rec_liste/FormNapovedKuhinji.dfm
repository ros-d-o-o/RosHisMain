object frmNapovedKuhinji: TfrmNapovedKuhinji
  Left = 74
  Top = 66
  Caption = 'Napoved za kuhinjo'
  ClientHeight = 566
  ClientWidth = 1037
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 547
    Width = 1037
    Height = 19
    Panels = <>
    ExplicitTop = 546
    ExplicitWidth = 1033
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 510
    Width = 1037
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 509
    ExplicitWidth = 1033
    DesignSize = (
      1037
      37)
    object btnCancel: TBitBtn
      Left = 956
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 952
    end
    object btnTiskaj: TBitBtn
      Left = 8
      Top = 6
      Width = 75
      Height = 25
      Caption = '&Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 0
      OnClick = btnTiskajClick
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1037
    Height = 225
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1033
    object Label11: TLabel
      Left = 509
      Top = 177
      Width = 67
      Height = 16
      Caption = 'Do skupine:'
      Visible = False
    end
    object Label4: TLabel
      Left = 62
      Top = 94
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 307
      Top = 94
      Width = 67
      Height = 16
      Caption = 'Do datuma:'
    end
    object Label9: TLabel
      Left = 93
      Top = 44
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label3: TLabel
      Left = 33
      Top = 123
      Width = 97
      Height = 16
      Caption = 'Izbira tipa gosta:'
    end
    object Label7: TLabel
      Left = 376
      Top = 122
      Width = 58
      Height = 16
      Caption = 'Tip gosta:'
      Visible = False
    end
    object Label8: TLabel
      Left = 8
      Top = 152
      Width = 122
      Height = 16
      Caption = 'Izbira tipa programa:'
    end
    object Label18: TLabel
      Left = 351
      Top = 152
      Width = 83
      Height = 16
      Caption = 'Tip programa:'
      Visible = False
    end
    object Label10: TLabel
      Left = 80
      Top = 177
      Width = 50
      Height = 16
      Caption = 'Skupina:'
    end
    object Label12: TLabel
      Left = 408
      Top = 177
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label20: TLabel
      Left = 375
      Top = 44
      Width = 61
      Height = 16
      Caption = 'Do obrata:'
    end
    object Label17: TLabel
      Left = 67
      Top = 65
      Width = 63
      Height = 16
      Caption = 'Kategorija:'
    end
    object NazivDoKred: TEdit
      Left = 633
      Top = 174
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 12
      Text = 'NazivDoKred'
      Visible = False
    end
    object edDoKred: TEdit
      Left = 582
      Top = 174
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 11
      Text = 'edDoKred'
      Visible = False
      OnKeyDown = edDoKredKeyDown
    end
    object rgTip_Prog: TRadioGroup
      Left = 136
      Top = 145
      Width = 165
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi tipi'
        'Izbrani tip')
      TabOrder = 7
      OnClick = rgTip_ProgClick
    end
    object rgTip_Gost: TRadioGroup
      Left = 136
      Top = 117
      Width = 165
      Height = 26
      Columns = 2
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi tipi'
        'Izbrani tip')
      TabOrder = 5
      OnClick = rgTip_GostClick
    end
    object EditDatumOd: TMaskEdit
      Left = 136
      Top = 91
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
      TabOrder = 3
      Text = '  .  .    '
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 375
      Top = 91
      Width = 123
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
    object cmbTip_gost: TwwDBLookupCombo
      Left = 440
      Top = 117
      Width = 233
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa gosta'#9'F')
      LookupTable = sqlTip_gost
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 6
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_gostChange
    end
    object cmbTip_prog: TwwDBLookupCombo
      Left = 440
      Top = 145
      Width = 233
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa programa'#9'F')
      LookupTable = sqlTip_prog
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 8
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_progChange
    end
    object edOdKred: TEdit
      Left = 136
      Top = 174
      Width = 45
      Height = 24
      ReadOnly = True
      TabOrder = 9
      Text = 'edOdKred'
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 192
      Top = 174
      Width = 210
      Height = 24
      Enabled = False
      TabOrder = 10
      Text = 'NazivOdKred'
    end
    object cbObratOd: TComboBox
      Left = 136
      Top = 39
      Width = 233
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = cbObratOdChange
    end
    object cbObratDo: TComboBox
      Left = 440
      Top = 39
      Width = 233
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = cbObratDoChange
    end
    object cbSkupine: TCheckBox
      Left = 40
      Top = 204
      Width = 113
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i skupine'
      TabOrder = 13
    end
    object cbKategorija: TComboBox
      Left = 136
      Top = 65
      Width = 233
      Height = 24
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnChange = cbKategorijaChange
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1035
      Height = 32
      Align = alTop
      Caption = 'Napoved za kuhinjo'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 14
      ExplicitWidth = 1031
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 469
    Width = 1037
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 468
    ExplicitWidth = 1033
    object Label2: TLabel
      Left = 280
      Top = 16
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupGostov: TEdit
      Left = 348
      Top = 12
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
    end
    object SkupZajtrki: TEdit
      Left = 414
      Top = 12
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
    end
    object SkupKosila: TEdit
      Left = 476
      Top = 12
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
    end
    object SkupVecerje: TEdit
      Left = 538
      Top = 12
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
    end
    object SkupZajtrki_D: TEdit
      Left = 612
      Top = 12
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
    end
    object SkupKosila_D: TEdit
      Left = 674
      Top = 12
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
      TabOrder = 5
    end
    object SkupVecerje_D: TEdit
      Left = 736
      Top = 12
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
    object SkupZajtrki_F: TEdit
      Left = 808
      Top = 12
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
    object SkupKosila_F: TEdit
      Left = 870
      Top = 12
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
    object SkupVecerje_F: TEdit
      Left = 932
      Top = 12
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
      TabOrder = 9
    end
  end
  object grdNapovedKuh: TDBGrid
    Left = 0
    Top = 225
    Width = 1037
    Height = 244
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsNapovedKuh
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdNapovedKuhEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'DATUM'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SKUPINA'
        Width = 220
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRIHOD'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ODHOD'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAZIV'
        Width = 220
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OSEB'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_Z'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_K'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_V'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_Z_D'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_K_D'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_V_D'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_Z_F'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_K_F'
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KOLICINA_V_F'
        Width = 60
        Visible = True
      end>
  end
  object sqlTip_gost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_GOST'
      'where NVL(NEAKTIVNO,0)<>1'
      'order by NAZIV')
    Left = 702
    Top = 86
    object sqlTip_gostNAZIV: TStringField
      DisplayLabel = 'Naziv tipa gosta'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlTip_gostTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlTip_gostNAC_OBR_STORITEV: TFloatField
      DisplayWidth = 10
      FieldName = 'NAC_OBR_STORITEV'
      Visible = False
    end
    object sqlTip_gostVRSTA_CENIK: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_CENIK'
      Visible = False
    end
    object sqlTip_gostPREOBLACENJE: TFloatField
      DisplayWidth = 10
      FieldName = 'PREOBLACENJE'
      Visible = False
    end
  end
  object sqlTip_prog: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_PROGRAM'
      'where NVL(NEAKTIVNO,0)<>1'
      'order by NAZIV')
    Left = 832
    Top = 84
    object sqlTip_progNAZIV: TStringField
      DisplayLabel = 'Naziv tipa programa'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlTip_progTIP_PROGRAM_ID: TFloatField
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlTip_progSTORITEV_ID_ZDR: TFloatField
      FieldName = 'STORITEV_ID_ZDR'
      Visible = False
    end
    object sqlTip_progOPROSCEN: TStringField
      FieldName = 'OPROSCEN'
      Visible = False
      Size = 1
    end
  end
  object sqlOsnova: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(OSEB) as Oseb,'
      '       sum(KOLICINA_Z) as KOLICINA_Z,'
      '       sum(KOLICINA_K) as KOLICINA_K,'
      '       sum(KOLICINA_V) as KOLICINA_V,'
      '       sum(KOLICINA_Z_D) as KOLICINA_Z_D,'
      '       sum(KOLICINA_K_D) as KOLICINA_K_D,'
      '       sum(KOLICINA_V_D) as KOLICINA_V_D,'
      '       sum(KOLICINA_Z_F) as KOLICINA_Z_F,'
      '       sum(KOLICINA_K_F) as KOLICINA_K_F,'
      '       sum(KOLICINA_V_F) as KOLICINA_V_F,'
      '       sum(KOLICINA_Z_O) as KOLICINA_Z_O,'
      '       sum(KOLICINA_K_O) as KOLICINA_K_O,'
      '       sum(KOLICINA_V_O) as KOLICINA_V_O'
      'from ('
      'select PRIJAVA_OBROKI.DATUM,'
      '       PARTNER.NAZIV as Skupina, '
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then trunc(PRIJAVA.DAT_PR' +
        'I) else null end PRIHOD,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH else' +
        ' null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '       count(1) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_Z,0)) as KOLICINA_Z_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_K,0)) as KOLICINA_K_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_V,0)) as KOLICINA_V_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_Z,0)) as KOLICINA_Z_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_K,0)) as KOLICINA_K_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_V,0)) as KOLICINA_V_F,'
      
        '       sum(case when Trunc((PRIJAVA_OBROKI.DATUM - GOST.DAT_ROJS' +
        'TVA)/365)<:OtrokStar then PRIJAVA_OBROKI.KOLICINA_Z else 0 end) ' +
        'as KOLICINA_Z_O,'
      
        '       sum(case when Trunc((PRIJAVA_OBROKI.DATUM - GOST.DAT_ROJS' +
        'TVA)/365)<:OtrokStar then PRIJAVA_OBROKI.KOLICINA_K else 0 end) ' +
        'as KOLICINA_K_O,'
      
        '       sum(case when Trunc((PRIJAVA_OBROKI.DATUM - GOST.DAT_ROJS' +
        'TVA)/365)<:OtrokStar then PRIJAVA_OBROKI.KOLICINA_V else 0 end) ' +
        'as KOLICINA_V_O'
      
        'from PRIJAVA_OBROKI,PRIJAVA left outer join PARTNER on PRIJAVA.S' +
        'KUPINA_ID = PARTNER.PARTNER_ID'
      '     , PROSTOR, TIP_PROSTOR, GOST,DRZAVA'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PRIJAVA_OBROKI.OBRAT_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.datum >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.datum <= :DatR_Do AND'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K)) AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) = 0'
      'group by PRIJAVA_OBROKI.DATUM,PARTNER.NAZIV,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then trunc(PRIJAVA.DAT_' +
        'PRI) else null end,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH el' +
        'se null end,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      'UNION ALL'
      'select R.DATUM, R.SKUPINA, R.PRIHOD, R.ODHOD, '
      '       R.DRZAVA_ID,R.OZNAKA,R.NAZIV,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.OSEB, decode(sig' +
        'n(RO.OSEB-R.KORISTI_OSEB),1,RO.OSEB-R.KORISTI_OSEB,0))) as Oseb,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z, deco' +
        'de(sign(RO.KOLICINA_Z-R.KORISTI_OSEB),1,RO.KOLICINA_Z-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_Z,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K, deco' +
        'de(sign(RO.KOLICINA_K-R.KORISTI_OSEB),1,RO.KOLICINA_K-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_K,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V, deco' +
        'de(sign(RO.KOLICINA_V-R.KORISTI_OSEB),1,RO.KOLICINA_V-R.KORISTI_' +
        'OSEB,0))) as KOLICINA_V,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_D, de' +
        'code(sign(RO.KOLICINA_Z_D-R.KORISTI_OSEB),1,RO.KOLICINA_Z_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_D, de' +
        'code(sign(RO.KOLICINA_K_D-R.KORISTI_OSEB),1,RO.KOLICINA_K_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_D, de' +
        'code(sign(RO.KOLICINA_V_D-R.KORISTI_OSEB),1,RO.KOLICINA_V_D-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_D,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_F, de' +
        'code(sign(RO.KOLICINA_Z_F-R.KORISTI_OSEB),1,RO.KOLICINA_Z_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_F, de' +
        'code(sign(RO.KOLICINA_K_F-R.KORISTI_OSEB),1,RO.KOLICINA_K_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_F, de' +
        'code(sign(RO.KOLICINA_V_F-R.KORISTI_OSEB),1,RO.KOLICINA_V_F-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_F,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_Z_O, de' +
        'code(sign(RO.KOLICINA_Z_O-R.KORISTI_OSEB),1,RO.KOLICINA_Z_O-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_Z_O,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_K_O, de' +
        'code(sign(RO.KOLICINA_K_O-R.KORISTI_OSEB),1,RO.KOLICINA_K_O-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_K_O,'
      
        '       sum(decode(nvl(RO.REZERVACIJA_ID,0),0, R.KOLICINA_V_O, de' +
        'code(sign(RO.KOLICINA_V_O-R.KORISTI_OSEB),1,RO.KOLICINA_V_O-R.KO' +
        'RISTI_OSEB,0))) as KOLICINA_V_O'
      'from'
      '('
      
        'select DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLOCI' +
        'LA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_ZAC else null end PRIHOD,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_KON else null end ODHOD,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCI' +
        'LA.KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCIL' +
        'A.KORISTI_OSEB)) as Oseb,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_D,'
      '       sum(decode(REZERV_DOLOCILA.DIETA,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_D,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_Z_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_K_F,'
      '       sum(decode(REZERV_DOLOCILA.FLAMBE,'#39'1'#39',1,0)*'
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.' +
        'KORISTI_OSEB),-1,0,REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.K' +
        'ORISTI_OSEB)) as Kolicina_V_F,'
      '       --'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,1,1),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'N'#39',' +
        #39'0'#39',SubStr(REZERV_DOLOCILA.OBROKI,1,1)),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,1,1)))'
      
        '       *Decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,'
      
        '                    nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_Z_O,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'Z'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',SubStr(R' +
        'EZERV_DOLOCILA.OBROKI,2,1),'#39'K'#39',SubStr(REZERV_DOLOCILA.OBROKI,2,1' +
        '),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,2,1)))'
      
        '       *Decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,'
      
        '                    nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_K_O,'
      '       sum('
      '       decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_ZAC,0,'
      
        '                 decode(REZERV_DOLOCILA.TIP_OBROK_P,'#39'N'#39','#39'0'#39',SubS' +
        'tr(REZERV_DOLOCILA.OBROKI,3,1)),'
      '              decode(DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON,0,'
      
        '                         decode(REZERV_DOLOCILA.TIP_OBROK_O,'#39'V'#39',' +
        'SubStr(REZERV_DOLOCILA.OBROKI,3,1),'#39'0'#39'),'
      '                      SubStr(REZERV_DOLOCILA.OBROKI,3,1)))'
      
        '       *Decode(Sign(nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB),-1,0,'
      
        '                    nvl(REZERV_DOLOCILA.KOLIKO_OTROK,0)+nvl(REZE' +
        'RV_DOLOCILA.KOLIKO_OTROK_1,0)+nvl(REZERV_DOLOCILA.KOLIKO_OTROK_2' +
        ',0)-REZERV_DOLOCILA.KORISTI_OSEB)) as Kolicina_V_O'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     left outer join DRZAVA on REZERV_DOLOCILA.D' +
        'RZAVA_ID = DRZAVA.DRZAVA_ID '
      '     ,TIP_PROSTOR,REZERVACIJA,DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 and      '
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      (0 = :TG OR REZERV_DOLOCILA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR REZERV_DOLOCILA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (REZERV_DOLOCILA.PARTNER_ID >= :Od_K and REZ' +
        'ERV_DOLOCILA.PARTNER_ID <= :Do_K)) AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '      DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_D' +
        'OLOCILA.DATUM_KON'
      
        'group by DATUM.DATUM, REZERV_DOLOCILA.REZERVACIJA_ID,REZERV_DOLO' +
        'CILA.DOLOCILO_ID,REZERV_DOLOCILA.KORISTI_OSEB,'
      '         PARTNER.NAZIV, '
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_ZAC else null end,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_KON else null end,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      ') R,'
      '('
      
        'select PRIJAVA_OBROKI.DATUM, PRIJAVA_OBROKI.REZERVACIJA_ID, PRIJ' +
        'AVA_OBROKI.DOLOCILO_ID,'
      '       sum(PRIJAVA_OBROKI.PRIJAVA_ID) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_Z,0)) as KOLICINA_Z_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_K,0)) as KOLICINA_K_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.DIETA,'#39'1'#39',PRIJAVA_OBROKI.KOLICI' +
        'NA_V,0)) as KOLICINA_V_D,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_Z,0)) as KOLICINA_Z_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_K,0)) as KOLICINA_K_F,'
      
        '       sum(decode(PRIJAVA_OBROKI.FLAMBE,'#39'1'#39',PRIJAVA_OBROKI.KOLIC' +
        'INA_V,0)) as KOLICINA_V_F,'
      '       0.0 as KOLICINA_Z_O,'
      '       0.0 as KOLICINA_K_O,'
      '       0.0 as KOLICINA_V_O'
      'from PRIJAVA_OBROKI,REZERVACIJA,REZERV_DOLOCILA,TIP_PROSTOR'
      
        'where PRIJAVA_OBROKI.REZERVACIJA_ID = REZERV_DOLOCILA.REZERVACIJ' +
        'A_ID AND'
      
        '      PRIJAVA_OBROKI.DOLOCILO_ID = REZERV_DOLOCILA.DOLOCILO_ID A' +
        'ND'
      
        '      PRIJAVA_OBROKI.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID' +
        ' AND'
      '      nvl(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 and      '
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.DATUM >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.DATUM <= :DatR_Do AND'
      '      nvl(PRIJAVA_OBROKI.REZERVACIJA_ID,0) <> 0'
      
        'group by PRIJAVA_OBROKI.DATUM,PRIJAVA_OBROKI.REZERVACIJA_ID, PRI' +
        'JAVA_OBROKI.DOLOCILO_ID'
      ') RO'
      'where R.REZERVACIJA_ID = RO.REZERVACIJA_ID(+)'
      '  and R.DOLOCILO_ID = RO.DOLOCILO_ID(+)'
      '  and R.DATUM = RO.DATUM(+)'
      'group by R.DATUM,R.SKUPINA,R.PRIHOD, R.ODHOD,'
      '         R.DRZAVA_ID,R.OZNAKA,R.NAZIV'
      ')')
    Left = 706
    Top = 40
    ParamData = <
      item
        Name = 'OtrokStar'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Kat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OdObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DoObrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'TG'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'TP'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'Od_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'Do_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = 0
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
  object sqlOsnovaMsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      '       sum(OSEB) as Oseb,'
      '       sum(KOLICINA_Z) as KOLICINA_Z,'
      '       sum(KOLICINA_K) as KOLICINA_K,'
      '       sum(KOLICINA_V) as KOLICINA_V,'
      
        '       0.0 as Kolicina_Z_D, 0.0 as Kolicina_K_D, 0.0 as Kolicina' +
        '_V_D,'
      
        '       0.0 as Kolicina_Z_F, 0.0 as Kolicina_K_F, 0.0 as Kolicina' +
        '_V_F,'
      
        '       0.0 as Kolicina_Z_O, 0.0 as Kolicina_K_O, 0.0 as Kolicina' +
        '_V_O'
      'from ('
      'select PRIJAVA_OBROKI.DATUM,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then CAST(ROUND(CAST(PRIJ' +
        'AVA.DAT_PRI AS FLOAT),0,1) AS DATETIME) else null end PRIHOD,'
      
        '       case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH else' +
        ' null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      '       count(1) as Oseb,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_Z) as KOLICINA_Z,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_K) as KOLICINA_K,'
      '       sum(PRIJAVA_OBROKI.KOLICINA_V) as KOLICINA_V'
      
        'from PRIJAVA_OBROKI,PRIJAVA left outer join PARTNER on PRIJAVA.S' +
        'KUPINA_ID = PARTNER.PARTNER_ID'
      '     , PROSTOR, TIP_PROSTOR, GOST,DRZAVA'
      'where (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      '      PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID and'
      '      PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA and'
      '      PRIJAVA_OBROKI.PROSTOR_ID = PROSTOR.PROSTOR_ID and'
      '      PRIJAVA_OBROKI.OBRAT_ID = PROSTOR.OBRAT_ID and'
      '      PRIJAVA_OBROKI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PRIJAVA_OBROKI.OBRAT_ID AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID AND'
      '      PRIJAVA_OBROKI.OBRAT_ID >= :OdObrat AND'
      '      PRIJAVA_OBROKI.OBRAT_ID <= :DoObrat AND'
      '      PRIJAVA_OBROKI.datum >= :DatR_Od AND'
      '      PRIJAVA_OBROKI.datum <= :DatR_Do AND'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by PRIJAVA_OBROKI.DATUM,PARTNER.NAZIV,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then CAST(ROUND(CAST(PR' +
        'IJAVA.DAT_PRI AS FLOAT),0,1) AS DATETIME) else null end,'
      
        '         case when PRIJAVA.SKUPINA_ID<>0 then PRIJAVA.DAT_ODH el' +
        'se null end,'
      '         GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      'UNION ALL'
      'select DATUM.DATUM,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_ZAC else null end PRIHOD,'
      
        '       case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 then ' +
        'REZERV_DOLOCILA.DATUM_KON else null end ODHOD,'
      '       REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       sum(CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA' +
        '.KORISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB' +
        '-REZERV_DOLOCILA.KORISTI_OSEB END ) as Oseb,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) -CAST(REZERV_DOLOCILA.D' +
        'ATUM_ZAC AS DECIMAL)  WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39'  THEN' +
        ' SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE DATUM.DATUM-REZERV_DOLOCILA.DATUM_KON WHEN 0 ' +
        ' THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'N'#39'  THEN '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,1,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_Z,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'Z'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39'V'#39' THEN ' +
        'SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) WHEN '#39'K'#39'  THEN SUBSTRING(R' +
        'EZERV_DOLOCILA.OBROKI,2,1)  ELSE '#39'0'#39' END   ELSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,2,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_K,'
      '       sum('
      
        '       CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DOLOCILA.' +
        'DATUM_ZAC AS DECIMAL) WHEN 0  THEN'
      
        '                 CASE REZERV_DOLOCILA.TIP_OBROK_P WHEN '#39'N'#39'  THEN' +
        ' '#39'0'#39'  ELSE SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END   ELSE'
      
        '              CASE CAST(DATUM.DATUM AS DECIMAL) - CAST(REZERV_DO' +
        'LOCILA.DATUM_KON  AS DECIMAL) WHEN 0  THEN'
      
        '                         CASE REZERV_DOLOCILA.TIP_OBROK_O WHEN '#39 +
        'V'#39'  THEN SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1)  ELSE '#39'0'#39' END   E' +
        'LSE'
      
        '                      SUBSTRING(REZERV_DOLOCILA.OBROKI,3,1) END ' +
        ' END'
      
        '       *CASE Sign(REZERV_DOLOCILA.KOLIKO_OSEB-REZERV_DOLOCILA.KO' +
        'RISTI_OSEB) WHEN -1  THEN 0  ELSE REZERV_DOLOCILA.KOLIKO_OSEB-RE' +
        'ZERV_DOLOCILA.KORISTI_OSEB END ) as Kolicina_V'
      
        'from REZERV_DOLOCILA left outer join PARTNER on REZERV_DOLOCILA.' +
        'PARTNER_ID = PARTNER.PARTNER_ID'
      
        '                     LEFT OUTER JOIN DRZAVA ON REZERV_DOLOCILA.D' +
        'RZAVA_ID=DRZAVA.DRZAVA_ID,'
      '     TIP_PROSTOR, REZERVACIJA, DATUM'
      
        'where REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_I' +
        'D AND'
      '      REZERVACIJA.STATUS NOT IN ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X'#39') AND'
      '      (0=:Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) AND'
      
        '      REZERV_DOLOCILA.TIP_PROSTORA = TIP_PROSTOR.TIP_PROSTOR_ID ' +
        'and'
      '      TIP_PROSTOR.VRSTA_PROSTORA = 0 and      '
      '      DATUM.DATUM >= :DatR_Od AND'
      '      DATUM.DATUM <= :DatR_Do  AND'
      '      REZERV_DOLOCILA.DATUM_KON >= :DatR_Od AND'
      '      REZERV_DOLOCILA.DATUM_ZAC <= :DatR_Do AND'
      '      REZERV_DOLOCILA.DATUM_ZAC >= :DatDanes AND'
      '      REZERV_DOLOCILA.OBRAT_ID >= :OdObrat AND'
      '      REZERV_DOLOCILA.OBRAT_ID <= :DoObrat AND'
      '      (0 = :TG OR REZERV_DOLOCILA.TIP_GOST_ID = :TG) AND'
      '      (0 = :TP OR REZERV_DOLOCILA.TIP_PROGRAM_ID = :TP) AND'
      
        '      (0 = :Od_K OR (REZERV_DOLOCILA.PARTNER_ID >= :Od_K and REZ' +
        'ERV_DOLOCILA.PARTNER_ID <= :Do_K)) AND'
      '   ISNULL(REZERV_DOLOCILA.STATUS,'#39' '#39') <> '#39'S'#39' AND'
      
        '   DATUM.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND REZERV_DOLO' +
        'CILA.DATUM_KON'
      'group by DATUM.DATUM,PARTNER.NAZIV,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_ZAC else null end,'
      
        '         case when coalesce(REZERV_DOLOCILA.PARTNER_ID,0)<>0 the' +
        'n REZERV_DOLOCILA.DATUM_KON else null end,'
      '         REZERV_DOLOCILA.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV'
      ') MojaTabela'
      '')
    Left = 832
    Top = 40
    ParamData = <
      item
        Name = 'Kat'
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
        Name = 'DatR_Od'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37247d
      end
      item
        Name = 'DatR_Do'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37256d
      end
      item
        Name = 'TG'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TP'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Od_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Do_K'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatDanes'
        DataType = ftDateTime
        ParamType = ptInput
      end>
  end
end
