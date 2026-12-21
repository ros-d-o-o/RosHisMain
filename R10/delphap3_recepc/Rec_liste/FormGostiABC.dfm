object frmGostiABC: TfrmGostiABC
  Left = 100
  Top = 300
  Caption = 'Seznam Gostov'
  ClientHeight = 716
  ClientWidth = 1272
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 697
    Width = 1272
    Height = 19
    Panels = <>
    ExplicitTop = 696
    ExplicitWidth = 1268
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 657
    Width = 1272
    Height = 40
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 656
    ExplicitWidth = 1268
    DesignSize = (
      1272
      40)
    object btnCancel: TBitBtn
      Left = 1179
      Top = 6
      Width = 75
      Height = 27
      Anchors = []
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 0
      ExplicitLeft = 1175
    end
    object btnTiskaj: TBitBtn
      Left = 5
      Top = 6
      Width = 143
      Height = 27
      Caption = 'Tiskaj - seznam'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object btnTiskajStor: TBitBtn
      Left = 300
      Top = 6
      Width = 140
      Height = 27
      Caption = 'Tiskaj - storitve'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 3
      OnClick = btnTiskajStorClick
    end
    object BitBtn2: TBitBtn
      Left = 154
      Top = 6
      Width = 140
      Height = 27
      Caption = 'Tiskaj brez opombe'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      TabOrder = 2
      OnClick = BitBtn2Click
    end
    object BitBtn1: TBitBtn
      Left = 446
      Top = 6
      Width = 75
      Height = 27
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 30
    Width = 1272
    Height = 275
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1268
    object Label17: TLabel
      Left = 52
      Top = 173
      Width = 92
      Height = 16
      Caption = 'Seznam gostov:'
    end
    object Label2: TLabel
      Left = 107
      Top = 6
      Width = 37
      Height = 16
      Caption = 'Obrat:'
    end
    object Label5: TLabel
      Left = 47
      Top = 65
      Width = 97
      Height = 16
      Caption = 'Izbira tipa gosta:'
    end
    object Label6: TLabel
      Left = 456
      Top = 65
      Width = 58
      Height = 16
      Caption = 'Tip gosta:'
      Visible = False
    end
    object Label4: TLabel
      Left = 24
      Top = 144
      Width = 120
      Height = 16
      Caption = 'Izbira rojstnega dne:'
    end
    object Label10: TLabel
      Left = 417
      Top = 144
      Width = 98
      Height = 16
      Caption = 'Rojstni dan med:'
      Visible = False
    end
    object Label3: TLabel
      Left = 627
      Top = 144
      Width = 15
      Height = 16
      Caption = '---'
      Visible = False
    end
    object Label9: TLabel
      Left = 76
      Top = 199
      Width = 68
      Height = 16
      Caption = 'Od skupine:'
    end
    object Label11: TLabel
      Left = 77
      Top = 226
      Width = 67
      Height = 16
      Caption = 'Do skupine:'
    end
    object Label12: TLabel
      Left = 705
      Top = 200
      Width = 81
      Height = 16
      Caption = '(F2 - seznam)'
    end
    object Label13: TLabel
      Left = 458
      Top = 6
      Width = 54
      Height = 16
      Caption = 'Vsi obrati'
    end
    object Label15: TLabel
      Left = 65
      Top = 117
      Width = 79
      Height = 16
      Caption = 'Izbira dr'#382'ave:'
    end
    object Label16: TLabel
      Left = 470
      Top = 117
      Width = 44
      Height = 16
      Caption = 'Dr'#382'ava:'
      Visible = False
    end
    object Label1: TLabel
      Left = 23
      Top = 90
      Width = 122
      Height = 16
      Caption = 'Izbira tipa programa:'
    end
    object Label18: TLabel
      Left = 431
      Top = 89
      Width = 83
      Height = 16
      Caption = 'Tip programa:'
      Visible = False
    end
    object Label19: TLabel
      Left = 27
      Top = 35
      Width = 117
      Height = 16
      Caption = 'Izbira statusa gosta:'
    end
    object Label20: TLabel
      Left = 440
      Top = 35
      Width = 76
      Height = 16
      Alignment = taRightJustify
      Caption = 'Status gosta:'
      Visible = False
    end
    object rgOtroci: TRadioGroup
      Left = 150
      Top = 168
      Width = 347
      Height = 26
      Columns = 4
      DefaultHeaderFont = False
      HeaderFont.Charset = DEFAULT_CHARSET
      HeaderFont.Color = clWindowText
      HeaderFont.Height = -1
      HeaderFont.Name = 'Tahoma'
      HeaderFont.Style = []
      ItemIndex = 0
      Items.Strings = (
        'Vsi gosti'
        'Mo'#353'ki'
        #381'enske'
        'Otroci')
      TabOrder = 11
    end
    object rgRojstniDan: TRadioGroup
      Left = 150
      Top = 141
      Width = 250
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
        'Vsi gosti'
        'Rojstni dnevi')
      TabOrder = 10
      OnClick = rgRojstniDanClick
    end
    object rgDrzava: TRadioGroup
      Left = 150
      Top = 114
      Width = 250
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
      TabOrder = 8
      OnClick = rgDrzavaClick
    end
    object rgTip_Prog: TRadioGroup
      Left = 150
      Top = 87
      Width = 250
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
      TabOrder = 6
      OnClick = rgTip_ProgClick
    end
    object cmbTip_gost: TwwDBLookupCombo
      Left = 520
      Top = 60
      Width = 300
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa gosta'#9'F')
      LookupTable = sqlTip_gost
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 5
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_gostChange
    end
    object EditDatumOd: TMaskEdit
      Left = 521
      Top = 141
      Width = 90
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 12
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumOdExit
    end
    object EditDatumDo: TMaskEdit
      Left = 662
      Top = 141
      Width = 90
      Height = 24
      AutoSelect = False
      EditMask = '!99/99/;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 6
      ParentFont = False
      TabOrder = 13
      Text = '  . /.'
      Visible = False
      OnExit = EditDatumDoExit
    end
    object cbOdjavljeni: TCheckBox
      Left = 40
      Top = 252
      Width = 127
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz odjavljenih'
      TabOrder = 18
    end
    object edOdKred: TEdit
      Left = 150
      Top = 196
      Width = 80
      Height = 24
      ReadOnly = True
      TabOrder = 14
      OnKeyDown = edOdKredKeyDown
    end
    object NazivOdKred: TEdit
      Left = 236
      Top = 196
      Width = 463
      Height = 24
      Enabled = False
      TabOrder = 15
    end
    object edDoKred: TEdit
      Left = 150
      Top = 222
      Width = 80
      Height = 24
      ReadOnly = True
      TabOrder = 16
      OnKeyDown = edDoKredKeyDown
    end
    object NazivDoKred: TEdit
      Left = 236
      Top = 222
      Width = 463
      Height = 24
      Enabled = False
      TabOrder = 17
    end
    object cbVsiObrati: TCheckBox
      Left = 432
      Top = 6
      Width = 20
      Height = 17
      TabStop = False
      TabOrder = 1
      OnClick = cbVsiObratiClick
    end
    object cmbDrzava: TwwDBLookupCombo
      Left = 520
      Top = 114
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
      TabOrder = 9
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbDrzavaChange
    end
    object rgTip_Gost: TRadioGroup
      Left = 150
      Top = 60
      Width = 250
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
      TabOrder = 4
      OnClick = rgTip_GostClick
    end
    object cbCene: TCheckBox
      Left = 236
      Top = 252
      Width = 84
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Prikaz cen'
      TabOrder = 19
      OnClick = cbCeneClick
    end
    object cbKriticni: TCheckBox
      Left = 354
      Top = 252
      Width = 127
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Kriti'#269'ni (cena=0)'
      TabOrder = 20
    end
    object cmbTip_prog: TwwDBLookupCombo
      Left = 520
      Top = 87
      Width = 300
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'Naziv tipa programa'#9'F')
      LookupTable = sqlTip_prog
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 7
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbTip_progChange
    end
    object cmbStatusGosta: TwwDBLookupCombo
      Left = 520
      Top = 32
      Width = 300
      Height = 24
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'30'#9'NAZIV'#9'F')
      LookupTable = sqlStatus_gosta
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 3
      Visible = False
      AutoDropDown = False
      ShowButton = True
      PreciseEditRegion = False
      AllowClearKey = False
      OnChange = cmbStatusGostaChange
    end
    object rgStatus: TRadioGroup
      Left = 150
      Top = 32
      Width = 250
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
        'Vsi'
        'Izbrani')
      TabOrder = 2
      OnClick = rgStatusClick
    end
    object EditObrat: TEdit
      Left = 150
      Top = 6
      Width = 250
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
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 627
    Width = 1272
    Height = 30
    Align = alBottom
    TabOrder = 3
    ExplicitTop = 626
    ExplicitWidth = 1268
    object Label7: TLabel
      Left = 410
      Top = 7
      Width = 104
      Height = 16
      Caption = #352'TEVILO GOSTOV'
    end
    object Label22: TLabel
      Left = 594
      Top = 7
      Width = 106
      Height = 16
      Caption = #352'TEVILO NO'#268'ITEV'
    end
    object SkupniZnesek: TEdit
      Left = 521
      Top = 4
      Width = 65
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
      Text = '0'
    end
    object Panel1: TPanel
      Left = 1
      Top = 0
      Width = 403
      Height = 30
      TabOrder = 1
      object Label14: TLabel
        AlignWithMargins = True
        Left = 4
        Top = 7
        Width = 76
        Height = 19
        Margins.Top = 6
        Align = alLeft
        Caption = 'Iskanje gosta'
        ExplicitHeight = 16
      end
      object Label21: TLabel
        AlignWithMargins = True
        Left = 212
        Top = 7
        Width = 24
        Height = 19
        Margins.Top = 6
        Align = alLeft
        Caption = '(F2)'
        ExplicitHeight = 16
      end
      object edtSearch: TEdit
        AlignWithMargins = True
        Left = 242
        Top = 4
        Width = 150
        Height = 22
        Align = alLeft
        CharCase = ecUpperCase
        Enabled = False
        TabOrder = 0
        ExplicitHeight = 24
      end
      object cbSearch: TComboBox
        AlignWithMargins = True
        Left = 86
        Top = 4
        Width = 120
        Height = 24
        Align = alLeft
        Style = csDropDownList
        Color = clBtnFace
        Ctl3D = False
        DropDownCount = 4
        ParentCtl3D = False
        TabOrder = 1
        TabStop = False
        OnChange = cbSearchChange
        Items.Strings = (
          'po IMENU'
          'po TEKSTU')
      end
    end
    object SkupajNoci: TEdit
      Left = 705
      Top = 4
      Width = 65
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
      Text = '0'
    end
  end
  object pnlNaslov: TPanel
    Left = 0
    Top = 0
    Width = 1272
    Height = 30
    Align = alTop
    Caption = 'Seznam Gostov'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    ExplicitWidth = 1268
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 305
    Width = 1272
    Height = 322
    Align = alClient
    TabOrder = 5
    OnEnter = PostaviPregled
    ExplicitWidth = 1268
    ExplicitHeight = 321
    object cxGrid1DBTableView1: TcxGridDBTableView
      OnKeyDown = grdGostiABCKeyDown
      OnKeyPress = grdGostiABCKeyPress
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
      DataController.DataSource = dmListe.dsSQL_PrijaveABC
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1IMEGOSTA: TcxGridDBColumn
        DataBinding.FieldName = 'IMEGOSTA'
        Options.Editing = False
        Width = 223
      end
      object cxGrid1DBTableView1OZNAKA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA'
        Options.Editing = False
        Width = 45
      end
      object cxGrid1DBTableView1PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
        Options.Editing = False
        Width = 48
      end
      object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Options.Editing = False
        Width = 168
      end
      object cxGrid1DBTableView1DAT_PRI: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_PRI'
        Options.Editing = False
        Width = 68
      end
      object cxGrid1DBTableView1DAT_ODH: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_ODH'
        Options.Editing = False
        Width = 68
      end
      object cxGrid1DBTableView1STORITEV: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV'
        Options.Editing = False
        Width = 132
      end
      object cxGrid1DBTableView1Cenik: TcxGridDBColumn
        DataBinding.FieldName = 'Cenik'
        Options.Editing = False
        Width = 117
      end
      object cxGrid1DBTableView1CENASTOR: TcxGridDBColumn
        DataBinding.FieldName = 'CENASTOR'
        Options.Editing = False
      end
      object cxGrid1DBTableView1VALUTA: TcxGridDBColumn
        DataBinding.FieldName = 'VALUTA'
        Options.Editing = False
        Width = 44
      end
      object cxGrid1DBTableView1REZERVACIJA: TcxGridDBColumn
        DataBinding.FieldName = 'REZERVACIJA'
        Options.Editing = False
      end
      object cxGrid1DBTableView1SKUPINA: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA'
        Options.Editing = False
        Width = 186
      end
      object cxGrid1DBTableView1DAT_ROJSTVA: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_ROJSTVA'
        Options.Editing = False
        Width = 90
      end
      object cxGrid1DBTableView1STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Visible = False
        Options.Editing = False
        Width = 142
      end
      object cxGrid1DBTableView1STATUS_CRM: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_CRM'
        Options.Editing = False
        Width = 79
      end
      object cxGrid1DBTableView1POMEMBNOST: TcxGridDBColumn
        Caption = 'Pomembnost'
        DataBinding.FieldName = 'POMEMBNOST'
        Width = 90
      end
      object cxGrid1DBTableView1KK: TcxGridDBColumn
        DataBinding.FieldName = 'KK'
        Options.Editing = False
      end
      object cxGrid1DBTableView1REGTABLICA: TcxGridDBColumn
        DataBinding.FieldName = 'REGTABLICA'
      end
      object cxGrid1DBTableView1TIPGOSTA: TcxGridDBColumn
        DataBinding.FieldName = 'TIPGOSTA'
        Options.Editing = False
        Width = 180
      end
      object cxGrid1DBTableView1TIPPROGRAMA: TcxGridDBColumn
        DataBinding.FieldName = 'TIPPROGRAMA'
        Options.Editing = False
        Width = 180
      end
      object cxGrid1DBTableView1SPOL: TcxGridDBColumn
        DataBinding.FieldName = 'SPOL'
        Options.Editing = False
        Width = 32
      end
      object cxGrid1DBTableView1PRIJAVLJEN: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVLJEN'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1OPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        PropertiesClassName = 'TcxBlobEditProperties'
        Properties.BlobEditKind = bekMemo
        Properties.BlobPaintStyle = bpsText
        Properties.ImmediateDropDownWhenActivated = False
        Properties.ImmediateDropDownWhenKeyPressed = False
        Properties.MemoScrollBars = ssVertical
        Properties.PopupWidth = 400
        Properties.ReadOnly = True
        Width = 400
      end
      object cxGrid1DBTableView1POGODBA: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA'
        Options.Editing = False
        Width = 60
      end
      object cxGrid1DBTableView1OPIS_POG: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS_POG'
        Options.Editing = False
        Width = 150
      end
      object cxGrid1DBTableView1NOSILEC: TcxGridDBColumn
        DataBinding.FieldName = 'NOSILEC'
        Options.Editing = False
        Width = 180
      end
      object cxGrid1DBTableView1Telefon: TcxGridDBColumn
        DataBinding.FieldName = 'Telefon'
        Options.Editing = False
      end
      object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PRIJAVA_ID'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1JE_OTROK: TcxGridDBColumn
        DataBinding.FieldName = 'JE_OTROK'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1POGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1PRIPADNOST: TcxGridDBColumn
        DataBinding.FieldName = 'PRIPADNOST'
        Visible = False
        Options.Editing = False
        Width = 50
      end
      object cxGrid1DBTableView1CRM: TcxGridDBColumn
        DataBinding.FieldName = 'CRM'
        Visible = False
        Options.Editing = False
      end
      object cxGrid1DBTableView1NIVO_CLANSTVA: TcxGridDBColumn
        DataBinding.FieldName = 'NIVO_CLANSTVA'
        Visible = False
        Options.Editing = False
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object sqlTip_gost: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from TIP_GOST'
      'where NVL(NEAKTIVNO,0)<>1'
      'order by NAZIV')
    Left = 680
    Top = 90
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
  object sqlABC_prij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '       PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA, GOST.SPOL,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      '       TIP_STALNOSTI.NAZIV as Pomembnost,'
      '       PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV as STORITEV,'
      
        '       decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.CENA_SI' +
        'T,PREMESTITEV.CENA_VLT) as CenaStor,'
      '       VALUTA.OZNAKA as Valuta,'
      '       DRZAVA.OZNAKA, PARTNER.NAZIV as SKUPINA,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       TIP_GOST.NAZIV as TIPGOSTA,'
      '       TIP_PROGRAM.NAZIV as TIPPROGRAMA,'
      '       PREMESTITEV.OBRAT_ID,STR_MESTO.NAZIV as OBRAT,'
      '       PREMESTITEV.POGODBA_ID,'
      
        '       PREMESTITEV.PRIJAVLJEN,:Opomba_replace, PRIJAVA.PRIPADNOS' +
        'T, GOST.CRM, GOST.NIVO_CLANSTVA,'
      
        '       PRIJAVA.REZERVACIJA_ID as Rezervacija, POGODBA.POGODBA_ID' +
        ' as Pogodba, POGODBA.KON_OSEBA as Opis_pog,'
      '       OSEBJE.NAZIV as Nosilec, PRIJAVA.REGTABLICA,'
      
        '       case when GOST.KREDIT_KARD is not null then '#39'G'#39' else '#39#39' e' +
        'nd ||'
      
        '       case when PRIJAVA.KK_1 is not null then '#39'P'#39' else '#39#39' end |' +
        '|'
      
        '       case when REZERVACIJA.KK_1 is not null then '#39'R'#39' else '#39#39' e' +
        'nd KK'
      'FROM PRIJAVA'
      
        '     left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = REZ' +
        'ERVACIJA.REZERVACIJA_ID'
      
        '     left outer join POGODBA on POGODBA.POGODBA_ID = REZERVACIJA' +
        '.POGODBA_ID'
      
        '     left outer join PARTNER on PRIJAVA.SKUPINA_ID = PARTNER.PAR' +
        'TNER_ID'
      '     left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        '     left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GOST' +
        'A.STATUS_GOSTA_ID'
      
        '     left outer join TIP_STALNOSTI on GOST.TIP_STALNOSTI_ID = TI' +
        'P_STALNOSTI.TIP_STALNOSTI_ID'
      '     left outer join DRZAVA on GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     inner join PREMESTITEV on PRIJAVA.PRIJAVA_ID = PREMESTITEV.' +
        'PRIJAVA_ID AND'
      
        '                               PRIJAVA.OBRAT_ID = PREMESTITEV.OB' +
        'RAT_ID AND'
      
        '                               PREMESTITEV.VRSTA_PROSTORA = 0 AN' +
        'D'
      
        '                               PREMESTITEV.VRSTA_STORITVE = 3 AN' +
        'D'
      '                               PREMESTITEV.STATUS = '#39'A'#39
      
        '     left outer join STORITEV on PREMESTITEV.STORITEV_ID = STORI' +
        'TEV.STORITEV_ID AND'
      
        '                                         PREMESTITEV.VRSTA_STORI' +
        'TVE = STORITEV.VRSTA_STORITVE'
      
        '     left outer join VALUTA on PREMESTITEV.VALUTA_ID = VALUTA.VA' +
        'LUTA_ID'
      
        '     inner join STR_MESTO on PRIJAVA.OBRAT_ID = STR_MESTO.STR_ME' +
        'STO_ID'
      
        '     inner join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_G' +
        'OST_ID'
      
        '     inner join TIP_PROGRAM on PRIJAVA.TIP_PROGRAM_ID = TIP_PROG' +
        'RAM.TIP_PROGRAM_ID'
      
        '     left outer join OSEBJE on OSEBJE.OSEBA_ID = coalesce(POGODB' +
        'A.OSEBA_ID, REZERVACIJA.NOSILEC_ID, PRIJAVA.NOSILEC_ID)')
    Left = 654
    Top = 26
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end
      item
        Name = 'OPOMBA_REPLACE'
        ParamType = ptInput
      end>
  end
  object sqlABC_prij_odj: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '       PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA, GOST.SPOL,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      '       PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV as STORITEV,'
      
        '       decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.CENA_SI' +
        'T,PREMESTITEV.CENA_VLT) as CenaStor,'
      '       VALUTA.OZNAKA as Valuta,'
      '       DRZAVA.OZNAKA, PARTNER.NAZIV as SKUPINA,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       TIP_GOST.NAZIV as TIPGOSTA,'
      '       TIP_PROGRAM.NAZIV as TIPPROGRAMA,'
      '       PREMESTITEV.OBRAT_ID,STR_MESTO.NAZIV as OBRAT,'
      '       PREMESTITEV.POGODBA_ID,'
      
        '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST' +
        ', GOST.CRM, GOST.NIVO_CLANSTVA,'
      
        '       case when GOST.KREDIT_KARD is not null then '#39'G'#39' else '#39#39' e' +
        'nd ||'
      
        '       case when PRIJAVA.KK_1 is not null then '#39'P'#39' else '#39#39' end K' +
        'K'
      
        'FROM PRIJAVA,PREMESTITEV,STR_MESTO,TIP_GOST,TIP_PROGRAM,GOST,STA' +
        'TUS_GOSTA,DRZAVA,PARTNER,STORITEV,VALUTA'
      'WHERE GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and'
      '      PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) AND'
      '      GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) AND'
      '      PRIJAVA.GOST_ID = GOST.GOST_ID(+) AND'
      '      PRIJAVA.OBRAT_ID = STR_MESTO.STR_MESTO_ID AND'
      '      PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_GOST_ID AND'
      '      PRIJAVA.TIP_PROGRAM_ID = TIP_PROGRAM.TIP_PROGRAM_ID AND'
      '      PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID(+) AND'
      '      PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID(+) AND'
      
        '      PREMESTITEV.VRSTA_STORITVE = STORITEV.VRSTA_STORITVE(+) AN' +
        'D'
      '      PREMESTITEV.VRSTA_PROSTORA = 0 AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID = PREMESTITEV.OBRAT_ID  AND'
      '      ((PRIJAVA.PRIJAVLJEN = '#39'D'#39') OR'
      
        '       (PRIJAVA.PRIJAVLJEN = '#39'N'#39') AND (PRIJAVA.DAT_ODH >= Trunc(' +
        'sysdate)))')
    Left = 742
    Top = 26
    ParamData = <
      item
        Name = 'VValuta'
      end>
  end
  object sqlDrzava: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from DRZAVA'
      'order by NAZIV')
    Left = 736
    Top = 90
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
    Left = 682
    Top = 140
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
    Left = 744
    Top = 142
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
  object sqlABC_prij_KK: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '       PRIJAVA.PRIJAVA_ID, GOST.NAZIV as IMEGOSTA, GOST.DAT_ROJS' +
        'TVA, GOST.SPOL,'
      
        '       decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NAZIV,'#39'Ot' +
        'rok'#39',null,STATUS_GOSTA.NAZIV)) as Status,'
      '       PREMESTITEV.PROSTOR_ID, STORITEV.NAZIV as STORITEV,'
      
        '       decode(PREMESTITEV.VALUTA_ID,:VValuta,PREMESTITEV.CENA_SI' +
        'T,PREMESTITEV.CENA_VLT) as CenaStor,'
      '       VALUTA.OZNAKA as Valuta,'
      '       DRZAVA.OZNAKA, PARTNER.NAZIV as SKUPINA,'
      '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       TIP_GOST.NAZIV as TIPGOSTA,'
      '       TIP_PROGRAM.NAZIV as TIPPROGRAMA,'
      '       PREMESTITEV.OBRAT_ID,STR_MESTO.NAZIV as OBRAT,'
      '       PREMESTITEV.POGODBA_ID,'
      
        '       PREMESTITEV.PRIJAVLJEN,PRIJAVA.OPOMBA, PRIJAVA.PRIPADNOST' +
        ', GOST.CRM, GOST.NIVO_CLANSTVA,'
      
        '       PRIJAVA.REZERVACIJA_ID as Rezervacija, POGODBA.POGODBA_ID' +
        ' as Pogodba, POGODBA.KON_OSEBA as Opis_pog,'
      '       OSEBJE.NAZIV as Nosilec,'
      
        '       case when GOST.KREDIT_KARD is not null then '#39'G'#39' else '#39#39' e' +
        'nd ||'
      
        '       case when PRIJAVA.KK_1 is not null then '#39'P'#39' else '#39#39' end |' +
        '|'
      
        '       case when REZERVACIJA.KK_1 is not null then '#39'R'#39' else '#39#39' e' +
        'nd KK'
      'FROM PRIJAVA'
      
        '     left outer join REZERVACIJA on PRIJAVA.REZERVACIJA_ID = REZ' +
        'ERVACIJA.REZERVACIJA_ID'
      
        '     left outer join POGODBA on POGODBA.POGODBA_ID = REZERVACIJA' +
        '.POGODBA_ID'
      
        '     left outer join PARTNER on PRIJAVA.SKUPINA_ID = PARTNER.PAR' +
        'TNER_ID'
      '     left outer join GOST on PRIJAVA.GOST_ID = GOST.GOST_ID'
      
        '     left outer join STATUS_GOSTA on GOST.STALNOST = STATUS_GOST' +
        'A.STATUS_GOSTA_ID'
      '     left outer join DRZAVA on GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     inner join PREMESTITEV on PRIJAVA.PRIJAVA_ID = PREMESTITEV.' +
        'PRIJAVA_ID AND'
      
        '                               PRIJAVA.OBRAT_ID = PREMESTITEV.OB' +
        'RAT_ID AND'
      
        '                               PREMESTITEV.VRSTA_PROSTORA = 0 AN' +
        'D'
      
        '                               PREMESTITEV.VRSTA_STORITVE = 3 AN' +
        'D'
      '                               PREMESTITEV.STATUS = '#39'A'#39
      
        '     left outer join STORITEV on PREMESTITEV.STORITEV_ID = STORI' +
        'TEV.STORITEV_ID AND'
      
        '                                         PREMESTITEV.VRSTA_STORI' +
        'TVE = STORITEV.VRSTA_STORITVE'
      
        '     left outer join VALUTA on PREMESTITEV.VALUTA_ID = VALUTA.VA' +
        'LUTA_ID'
      
        '     inner join STR_MESTO on PRIJAVA.OBRAT_ID = STR_MESTO.STR_ME' +
        'STO_ID'
      
        '     inner join TIP_GOST on PRIJAVA.TIP_GOST_ID = TIP_GOST.TIP_G' +
        'OST_ID'
      
        '     inner join TIP_PROGRAM on PRIJAVA.TIP_PROGRAM_ID = TIP_PROG' +
        'RAM.TIP_PROGRAM_ID'
      
        '     left outer join OSEBJE on OSEBJE.OSEBA_ID = coalesce(POGODB' +
        'A.OSEBA_ID, REZERVACIJA.NOSILEC_ID, PRIJAVA.NOSILEC_ID)'
      'WHERE PRIJAVA.PRIJAVLJEN = '#39'D'#39
      '')
    Left = 848
    Top = 26
    ParamData = <
      item
        Name = 'VValuta'
        ParamType = ptInput
      end>
  end
end
