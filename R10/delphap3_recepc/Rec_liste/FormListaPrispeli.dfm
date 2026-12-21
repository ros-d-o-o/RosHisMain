object frmListaPrispeli: TfrmListaPrispeli
  Left = 116
  Top = 165
  Caption = 'Seznam Prispelih Gostov'
  ClientHeight = 623
  ClientWidth = 1138
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 604
    Width = 1138
    Height = 19
    Panels = <>
    ExplicitTop = 603
    ExplicitWidth = 1134
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 567
    Width = 1138
    Height = 37
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 566
    ExplicitWidth = 1134
    DesignSize = (
      1138
      37)
    object btnCancel: TBitBtn
      Left = 1052
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 2
      ExplicitLeft = 1048
    end
    object btnTiskaj: TBitBtn
      Left = 85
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
    object btnTiskajBC: TBitBtn
      Left = 166
      Top = 6
      Width = 121
      Height = 25
      Caption = 'Tiskaj &brez cen'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajBCClick
    end
    object BitBtn1: TBitBtn
      Left = 4
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = BitBtn1Click
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1138
    Height = 291
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1134
    object Label4: TLabel
      Left = 76
      Top = 68
      Width = 68
      Height = 16
      Caption = 'Od datuma:'
    end
    object Label5: TLabel
      Left = 264
      Top = 68
      Width = 20
      Height = 16
      Caption = 'Do:'
    end
    object Label3: TLabel
      Left = 76
      Top = 208
      Width = 68
      Height = 16
      Caption = 'Od skupine:'
    end
    object Label7: TLabel
      Left = 77
      Top = 235
      Width = 67
      Height = 16
      Caption = 'Do skupine:'
    end
    object Label8: TLabel
      Left = 798
      Top = 211
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label9: TLabel
      Left = 107
      Top = 41
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label10: TLabel
      Left = 50
      Top = 266
      Width = 94
      Height = 16
      Caption = 'Oblika pregleda:'
    end
    object Label19: TLabel
      Left = 27
      Top = 97
      Width = 117
      Height = 16
      Caption = 'Izbira statusa gosta:'
    end
    object Label20: TLabel
      Left = 410
      Top = 97
      Width = 76
      Height = 16
      Alignment = taRightJustify
      Caption = 'Status gosta:'
      Visible = False
    end
    object Label13: TLabel
      Left = 47
      Top = 125
      Width = 97
      Height = 16
      Caption = 'Izbira tipa gosta:'
    end
    object Label14: TLabel
      Left = 428
      Top = 125
      Width = 58
      Height = 16
      Caption = 'Tip gosta:'
      Visible = False
    end
    object Label15: TLabel
      Left = 22
      Top = 153
      Width = 122
      Height = 16
      Caption = 'Izbira tipa programa:'
    end
    object Label18: TLabel
      Left = 403
      Top = 153
      Width = 83
      Height = 16
      Caption = 'Tip programa:'
      Visible = False
    end
    object Label16: TLabel
      Left = 65
      Top = 181
      Width = 79
      Height = 16
      Caption = 'Izbira dr'#382'ave:'
    end
    object Label17: TLabel
      Left = 442
      Top = 181
      Width = 44
      Height = 16
      Caption = 'Dr'#382'ava:'
      Visible = False
    end
    object lblVezaniObrati: TLabel
      Left = 578
      Top = 41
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
    object rgDrzava: TRadioGroup
      Left = 150
      Top = 176
      Width = 237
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
        'Vse dr'#382'ave'
        'Izbrana dr'#382'ava')
      TabOrder = 9
      OnClick = rgDrzavaClick
    end
    object rgTip_Prog: TRadioGroup
      Left = 150
      Top = 148
      Width = 237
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
      Left = 150
      Top = 120
      Width = 237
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
    object rgStatus: TRadioGroup
      Left = 150
      Top = 92
      Width = 237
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
        'Vsi'
        'Izbrani')
      ParentFont = False
      TabOrder = 3
      OnClick = rgStatusClick
    end
    object rgOblika: TRadioGroup
      Left = 150
      Top = 261
      Width = 200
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
        'Po sobah'
        'Po vpisu')
      TabOrder = 15
    end
    object EditDatumOd: TMaskEdit
      Left = 150
      Top = 67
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
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 297
      Top = 66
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
      OnExit = EditDatumDoExit
    end
    object edOdKred: TEdit
      Left = 150
      Top = 206
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 11
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 246
      Top = 206
      Width = 546
      Height = 24
      Enabled = False
      TabOrder = 12
    end
    object edDoKred: TEdit
      Left = 150
      Top = 233
      Width = 90
      Height = 24
      ReadOnly = True
      TabOrder = 13
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 246
      Top = 233
      Width = 546
      Height = 24
      Enabled = False
      TabOrder = 14
    end
    object cbPoSkupinah: TCheckBox
      Left = 428
      Top = 267
      Width = 147
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prika'#382'i po skupinah'
      Checked = True
      State = cbChecked
      TabOrder = 16
    end
    object cbNewPage: TCheckBox
      Left = 640
      Top = 267
      Width = 152
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Vsako na svojo stran'
      Checked = True
      State = cbChecked
      TabOrder = 17
    end
    object cmbStatusGosta: TwwDBLookupCombo
      Left = 492
      Top = 92
      Width = 300
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'NAZIV'#9'F')
      LookupTable = sqlStatus_gosta
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 4
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbStatusGostaChange
    end
    object cmbTip_gost: TwwDBLookupCombo
      Left = 492
      Top = 120
      Width = 300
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
      Left = 492
      Top = 148
      Width = 300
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
    object cmbDrzava: TwwDBLookupCombo
      Left = 492
      Top = 176
      Width = 300
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'40'#9'Drzava'#9'F'
        'OZNAKA'#9'5'#9'Oznaka'#9'F')
      LookupTable = sqlDrzava
      LookupField = 'NAZIV'
      Options = [loColLines, loRowLines]
      Style = csDropDownList
      TabOrder = 10
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 1136
      Height = 34
      Align = alTop
      Caption = 'Seznam prispelih gostov'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 18
      ExplicitWidth = 1132
    end
    object cbVsiVezaniObrati: TCheckBox
      Left = 432
      Top = 42
      Width = 121
      Height = 17
      TabStop = False
      Caption = 'Vsi vezani obrati'
      Checked = True
      State = cbChecked
      TabOrder = 19
      OnClick = cbVsiVezaniObratiClick
    end
    object cbObrat: TComboBox
      Left = 150
      Top = 38
      Width = 237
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
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 532
    Width = 1138
    Height = 35
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 531
    ExplicitWidth = 1134
    object Label2: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 76
      Height = 27
      Align = alLeft
      Caption = ' '#352'tevilo sob::'
      ExplicitHeight = 16
    end
    object Label11: TLabel
      AlignWithMargins = True
      Left = 172
      Top = 4
      Width = 92
      Height = 27
      Align = alLeft
      Caption = '  '#352'tevilo gostov:'
      ExplicitHeight = 16
    end
    object Label12: TLabel
      AlignWithMargins = True
      Left = 356
      Top = 4
      Width = 95
      Height = 27
      Align = alLeft
      Caption = '  '#352'tevilo no'#269'itev:'
      ExplicitHeight = 16
    end
    object SkupajGostov: TEdit
      AlignWithMargins = True
      Left = 270
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      ExplicitHeight = 24
    end
    object SkupajSob: TEdit
      AlignWithMargins = True
      Left = 86
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = 'SkupajSob'
      ExplicitHeight = 24
    end
    object SkupajNoci: TEdit
      AlignWithMargins = True
      Left = 457
      Top = 4
      Width = 80
      Height = 27
      TabStop = False
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      Text = 'SkupajNoci'
      ExplicitHeight = 24
    end
  end
  object grdPrispeli: TDBGrid
    Left = 0
    Top = 291
    Width = 1138
    Height = 241
    Align = alClient
    BorderStyle = bsNone
    DataSource = dmListe.dsPrispeli
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnEnter = grdPrispeliEnter
    Columns = <
      item
        Expanded = False
        FieldName = 'PRIJAVA_ID'
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMEGOSTA'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OZNAKA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PROSTOR_ID'
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STORITEV'
        Width = 157
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cena'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALUTA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ProcentPop'
        Title.Caption = '%'
        Width = 34
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cenik'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SKUPINA'
        Width = 154
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'REZERVACIJA_ID'
        Width = 60
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'DOLOCILO'
        Title.Caption = 'Dol.'
        Width = 25
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Placilo'
        Title.Caption = 'Na'#269'in pla'#269'ila'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nosilec'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_PRI'
        Width = 59
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ODH'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIP_OBROK_P'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Postrezba'
        Title.Caption = 'Postre'#382'ba'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'StatusG'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPGOSTA'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPPROGRAMA'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRODAJNIKANAL'
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Astro_simbol'
        Title.Caption = 'Simbol'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DAT_ROJSTVA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SKUPINA_ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GOST_ID'
        Title.Caption = 'Gost_id'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EMAIL'
        Visible = True
      end>
  end
  object sqlPrispeli_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      
        '       PREMESTITEV.TIP_PROSTOR_ID, PREMESTITEV.PROSTOR_ID, STORI' +
        'TEV.NAZIV as STORITEV,'
      
        '       DRZAVA.OZNAKA,NVL(PRIJAVA.SKUPINA_ID,0) as SKUPINA_ID,PAR' +
        'TNER.NAZIV as SKUPINA,'
      '       NVL(PRIJAVA.REZERVACIJA_ID,0) as REZERVACIJA_ID,'
      '       PRIJAVA.POSTAVKA_ID as DOLOCILO,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH, PRIJAVA.TIP_OBROK_P,'
      
        '       TIP_GOST.NAZIV as TIPGOSTA, TIP_PROGRAM.NAZIV as TIPPROGR' +
        'AMA, TIP_PRODKANAL.NAZIV as PRODAJNIKANAL,'
      
        '       decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.CENA_SI' +
        'T,PREMESTITEV.CENA_VLT) as CenaStor,'
      
        '       VALUTA.OZNAKA as Valuta,PREMESTITEV.POPUST_ODS,PREMESTITE' +
        'V.POGODBA_ID,PREMESTITEV.OBROKI,'
      
        '       PRIJAVA.GOST_ID, GOST.CRM, GOST.NIVO_CLANSTVA, GOST.TIP_S' +
        'TALNOSTI_ID, GOST.EMAIL, OSEBJE.NAZIV Gostitelj'
      
        'FROM PRIJAVA,PREMESTITEV,GOST,STATUS_GOSTA,OSEBJE,DRZAVA,PARTNER' +
        ',STORITEV,TIP_GOST,TIP_PROGRAM,TIP_PRODKANAL,VALUTA'
      'WHERE GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      PRIJAVA.NOSILEC_ID = OSEBJE.OSEBA_ID(+) AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID AND'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID(+) AND'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID(+) AND'
      '      PRIJAVA.TIP_PK_ID = TIP_PRODKANAL.TIP_PK_ID(+) AND'
      '      PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID(+) AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      '      STORITEV.VRSTA_STORITVE = 3 AND'
      '      PRIJAVA.PRIJAVLJEN <> '#39'S'#39' AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) >= :OdKred AND'
      '      nvl(PRIJAVA.SKUPINA_ID,0) <= :DoKred AND'
      '      PRIJAVA.DAT_PRI >= :OdDatum AND'
      '      PRIJAVA.DAT_PRI <= :DoDatum AND'
      '      PRIJAVA.OBRAT_ID :VezaniObrazi_replace')
    Left = 664
    Top = 30
    ParamData = <
      item
        Name = 'VValuta'
        DataType = ftInteger
        ParamType = ptInput
        Value = 705
      end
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
        Value = 999999999
      end
      item
        Name = 'OdDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36708d
      end
      item
        Name = 'DoDatum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 36819d
      end
      item
        Name = 'VEZANIOBRAZI_REPLACE'
        ParamType = ptInput
      end>
  end
  object sqlTip_gost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_GOST'
      'where NVL(NEAKTIVNO,0)<>1'
      'order by NAZIV')
    Left = 800
    Top = 24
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
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 856
    Top = 24
    object sqlDrzavaNAZIV: TStringField
      DisplayLabel = 'Drzava'
      DisplayWidth = 40
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlDrzavaOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlDrzavaDRZAVA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlDrzavaPRIVZET_JEZIK_SK: TFloatField
      DisplayWidth = 10
      FieldName = 'PRIVZET_JEZIK_SK'
      Visible = False
    end
    object sqlDrzavaVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlDrzavaDRZAVA_ID_SURS: TFloatField
      DisplayWidth = 10
      FieldName = 'DRZAVA_ID_SURS'
      Visible = False
    end
    object sqlDrzavaNAZIV_SURS: TStringField
      DisplayWidth = 40
      FieldName = 'NAZIV_SURS'
      Visible = False
      Size = 40
    end
    object sqlDrzavaTITULA_M: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_M'
      Visible = False
    end
    object sqlDrzavaTITULA_Z: TStringField
      DisplayWidth = 20
      FieldName = 'TITULA_Z'
      Visible = False
    end
    object sqlDrzavaNAGOVOR_M: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_M'
      Visible = False
      Size = 30
    end
    object sqlDrzavaNAGOVOR_Z: TStringField
      DisplayWidth = 30
      FieldName = 'NAGOVOR_Z'
      Visible = False
      Size = 30
    end
    object sqlDrzavaNARODNOST: TStringField
      DisplayWidth = 30
      FieldName = 'NARODNOST'
      Visible = False
      Size = 30
    end
  end
  object sqlTip_prog: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_PROGRAM'
      'where NVL(NEAKTIVNO,0)<>1'
      'order by NAZIV')
    Left = 802
    Top = 74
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
  object sqlStatus_gosta: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from STATUS_GOSTA')
    Left = 864
    Top = 76
    object sqlStatus_gostaNAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStatus_gostaSTATUS_GOSTA_ID: TStringField
      DisplayWidth = 3
      FieldName = 'STATUS_GOSTA_ID'
      Visible = False
      Size = 3
    end
  end
end
