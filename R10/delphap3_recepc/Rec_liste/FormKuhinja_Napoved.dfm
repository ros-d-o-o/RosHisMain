object frmKuhinja_Napoved: TfrmKuhinja_Napoved
  Left = 74
  Top = 66
  Caption = 'Napoved za Kuhinjo'
  ClientHeight = 758
  ClientWidth = 1107
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 739
    Width = 1107
    Height = 19
    Panels = <>
    ExplicitTop = 738
    ExplicitWidth = 1103
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 702
    Width = 1107
    Height = 37
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 701
    ExplicitWidth = 1103
    DesignSize = (
      1107
      37)
    object btnCancel: TBitBtn
      Left = 1020
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 1016
    end
    object btnTiskaj: TBitBtn
      Left = 9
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
    Width = 1107
    Height = 265
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1103
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 1105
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
      TabOrder = 0
      ExplicitWidth = 1101
    end
    object Panel1: TPanel
      Left = 1
      Top = 33
      Width = 1105
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 1101
      object Label1: TLabel
        Left = 55
        Top = 8
        Width = 75
        Height = 16
        Alignment = taRightJustify
        Caption = 'Restavracija:'
      end
      object cbRestavracija: TComboBox
        Left = 136
        Top = 4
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
        OnChange = cbRestavracijaChange
        OnExit = cbRestavracijaExit
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 63
      Width = 1105
      Height = 58
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      Visible = False
      ExplicitWidth = 1101
      object Label17: TLabel
        Left = 67
        Top = 28
        Width = 63
        Height = 16
        Caption = 'Kategorija:'
      end
      object Label20: TLabel
        Left = 378
        Top = 4
        Width = 61
        Height = 16
        Caption = 'Do obrata:'
      end
      object Label9: TLabel
        Left = 93
        Top = 4
        Width = 37
        Height = 16
        Caption = 'Obrat:'
      end
      object cbKategorija: TComboBox
        Left = 136
        Top = 28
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
        OnChange = cbKategorijaChange
      end
      object cbObratDo: TComboBox
        Left = 445
        Top = 4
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
      object cbObratOd: TComboBox
        Left = 136
        Top = 1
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
        OnChange = cbObratOdChange
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 151
      Width = 1105
      Height = 108
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 4
      ExplicitWidth = 1101
      object Label18: TLabel
        Left = 381
        Top = 34
        Width = 83
        Height = 16
        Caption = 'Tip programa:'
        Visible = False
      end
      object Label3: TLabel
        Left = 32
        Top = 5
        Width = 97
        Height = 16
        Caption = 'Izbira tipa gosta:'
      end
      object Label7: TLabel
        Left = 406
        Top = 5
        Width = 58
        Height = 16
        Caption = 'Tip gosta:'
        Visible = False
      end
      object Label8: TLabel
        Left = 8
        Top = 34
        Width = 122
        Height = 16
        Caption = 'Izbira tipa programa:'
      end
      object Label10: TLabel
        Left = 80
        Top = 60
        Width = 50
        Height = 16
        Caption = 'Skupina:'
      end
      object Label11: TLabel
        Left = 509
        Top = 60
        Width = 67
        Height = 16
        Caption = 'Do skupine:'
        Visible = False
      end
      object Label12: TLabel
        Left = 408
        Top = 60
        Width = 81
        Height = 16
        Caption = '(F2 - seznam)'
      end
      object cbSkupine: TCheckBox
        Left = 41
        Top = 87
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Prika'#382'i skupine'
        TabOrder = 8
      end
      object cbStatusGost: TCheckBox
        Left = 300
        Top = 87
        Width = 138
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Prika'#382'i status gosta'
        TabOrder = 10
      end
      object cmbTip_gost: TwwDBLookupCombo
        Left = 470
        Top = 0
        Width = 233
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv tipa gosta'#9'F')
        LookupTable = sqlTip_gost
        LookupField = 'NAZIV'
        Style = csDropDownList
        TabOrder = 1
        Visible = False
        AutoDropDown = False
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cmbTip_gostChange
      end
      object cmbTip_prog: TwwDBLookupCombo
        Left = 470
        Top = 29
        Width = 233
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv tipa programa'#9'F')
        LookupTable = sqlTip_prog
        LookupField = 'NAZIV'
        Style = csDropDownList
        TabOrder = 3
        Visible = False
        AutoDropDown = False
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cmbTip_progChange
      end
      object edDoKred: TEdit
        Left = 582
        Top = 57
        Width = 45
        Height = 24
        ReadOnly = True
        TabOrder = 6
        Text = 'edDoKred'
        Visible = False
        OnKeyDown = edDoKredKeyDown
      end
      object edOdKred: TEdit
        Left = 136
        Top = 57
        Width = 45
        Height = 24
        ReadOnly = True
        TabOrder = 4
        Text = 'edOdKred'
        OnKeyDown = edOdKredKeyDown
      end
      object NazivDoKred: TEdit
        Left = 633
        Top = 57
        Width = 210
        Height = 24
        Enabled = False
        TabOrder = 7
        Text = 'NazivDoKred'
        Visible = False
      end
      object NazivOdKred: TEdit
        Left = 187
        Top = 57
        Width = 215
        Height = 24
        Enabled = False
        TabOrder = 5
        Text = 'NazivOdKred'
      end
      object rgTip_Gost: TRadioGroup
        Left = 136
        Top = 0
        Width = 233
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
        TabOrder = 0
        OnClick = rgTip_GostClick
      end
      object rgTip_Prog: TRadioGroup
        Left = 136
        Top = 28
        Width = 233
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
        TabOrder = 2
        OnClick = rgTip_ProgClick
      end
      object cbDrzave: TCheckBox
        Left = 175
        Top = 87
        Width = 106
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Prika'#382'i dr'#382'ave'
        Checked = True
        State = cbChecked
        TabOrder = 9
      end
    end
    object Panel5: TPanel
      Left = 1
      Top = 121
      Width = 1105
      Height = 30
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      ExplicitWidth = 1101
      object Label4: TLabel
        Left = 62
        Top = 6
        Width = 68
        Height = 16
        Caption = 'Od datuma:'
      end
      object Label5: TLabel
        Left = 294
        Top = 6
        Width = 67
        Height = 16
        Caption = 'Do datuma:'
      end
      object EditDatumDo: TMaskEdit
        Left = 367
        Top = 0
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
        TabOrder = 1
        Text = '  .  .    '
        OnExit = EditDatumDoExit
      end
      object EditDatumOd: TMaskEdit
        Left = 136
        Top = 0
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
        TabOrder = 0
        Text = '  .  .    '
        OnExit = EditDatumOdExit
      end
    end
  end
  object pnlSkupaj: TPanel
    Left = 0
    Top = 661
    Width = 1107
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 660
    ExplicitWidth = 1103
    object Label2: TLabel
      Left = 280
      Top = 16
      Width = 48
      Height = 16
      Caption = 'SKUPAJ:'
    end
    object SkupGostov: TEdit
      Left = 334
      Top = 11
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
      TabOrder = 0
      Visible = False
    end
    object SkupZajtrki: TEdit
      Left = 401
      Top = 11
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
      TabOrder = 1
    end
    object SkupKosila: TEdit
      Left = 514
      Top = 11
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
      TabOrder = 2
    end
    object SkupVecerje: TEdit
      Left = 628
      Top = 11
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
      TabOrder = 3
    end
    object SkupZajtrki_O: TEdit
      Left = 452
      Top = 11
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
      TabOrder = 4
    end
    object SkupKosila_O: TEdit
      Left = 565
      Top = 11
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
    object SkupVecerje_O: TEdit
      Left = 679
      Top = 11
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
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 265
    Width = 1107
    Height = 396
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnEnter = cxGrid1Enter
    ExplicitWidth = 1103
    ExplicitHeight = 395
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsKuh_napoved
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnGrouping = False
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT'
        Width = 174
      end
      object cxGrid1DBTableView1DATUM: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM'
        Width = 105
      end
      object cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER_ID'
        Visible = False
      end
      object cxGrid1DBTableView1SKUPINA: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA'
        Width = 243
      end
      object cxGrid1DBTableView1PRIHOD: TcxGridDBColumn
        DataBinding.FieldName = 'PRIHOD'
        Width = 85
      end
      object cxGrid1DBTableView1ODHOD: TcxGridDBColumn
        DataBinding.FieldName = 'ODHOD'
        Width = 80
      end
      object cxGrid1DBTableView1DRZAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1OZNAKA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA'
        Width = 49
      end
      object cxGrid1DBTableView1NAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Width = 144
      end
      object cxGrid1DBTableView1STATUS_G: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_G'
        Width = 146
      end
      object cxGrid1DBTableView1OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'OSEB'
        Visible = False
      end
      object cxGrid1DBTableView1KOLICINA_Z: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_Z'
        Width = 60
      end
      object cxGrid1DBTableView1KOLICINA_Z_O: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_Z_O'
        Width = 60
      end
      object cxGrid1DBTableView1KOLICINA_K: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_K'
        Width = 60
      end
      object cxGrid1DBTableView1KOLICINA_K_O: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_K_O'
        Width = 60
      end
      object cxGrid1DBTableView1KOLICINA_V: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_V'
        Width = 60
      end
      object cxGrid1DBTableView1KOLICINA_V_O: TcxGridDBColumn
        DataBinding.FieldName = 'KOLICINA_V_O'
        Width = 60
      end
      object cxGrid1DBTableView1TIP_OBROKA_Z: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_Z'
        Width = 100
      end
      object cxGrid1DBTableView1TIP_OBROKA_K: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_K'
        Width = 100
      end
      object cxGrid1DBTableView1TIP_OBROKA_V: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_OBROKA_V'
        Width = 100
      end
      object cxGrid1DBTableView1KUHINJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID'
        Visible = False
      end
      object cxGrid1DBTableView1KUHINJA_ID_K: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID_K'
        Visible = False
      end
      object cxGrid1DBTableView1KUHINJA_ID_V: TcxGridDBColumn
        DataBinding.FieldName = 'KUHINJA_ID_V'
        Visible = False
      end
      object cxGrid1DBTableView1OBRAT_Z: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_Z'
      end
      object cxGrid1DBTableView1OBRAT_K: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_K'
      end
      object cxGrid1DBTableView1OBRAT_V: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_V'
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
    Left = 982
    Top = 46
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
    Left = 984
    Top = 100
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
      'with'
      '-- Prijave'
      'PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      '),'
      '-- Rezervacije'
      'REZ as ('
      'select RSD.DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39','#39'O'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'union all'
      'select RSD.DATUM+1 DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39','#39'O'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      
        '                                          and RSD.DATUM+1 = RD.D' +
        'ATUM_KON'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      '),'
      '----------------------------------'
      'PODATKI as'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z-KOLICI' +
        'NA_Z_O else 0 end) KOLICINA_Z,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K-KOLICI' +
        'NA_K_O else 0 end) KOLICINA_K,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V-KOLICI' +
        'NA_V_O else 0 end) KOLICINA_V,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z_O else' +
        ' 0 end) KOLICINA_Z_O,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K_O else' +
        ' 0 end) KOLICINA_K_O,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V_O else' +
        ' 0 end) KOLICINA_V_O,'
      '       0.0 KUHINJA_ID, 0.0 KUHINJA_ID_K, 0.0 KUHINJA_ID_V,'
      
        '       cast(null as char(30)) OBRAT_Z, cast(null as char(30)) OB' +
        'RAT_K, cast(null as char(30)) OBRAT_V,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      'from ('
      '--'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       Oseb,'
      '       Kolicina_Z,'
      '       Kolicina_K,'
      '       Kolicina_V,'
      '       Kolicina_Z_O,'
      '       Kolicina_K_O,'
      '       Kolicina_V_O,'
      
        '       case when Kolicina_Z=0 then null else KUHINJA_ID end KUHI' +
        'NJA_ID,'
      
        '       case when Kolicina_K=0 then null else KUHINJA_ID_K end KU' +
        'HINJA_ID_K,'
      
        '       case when Kolicina_V=0 then null else KUHINJA_ID_V end KU' +
        'HINJA_ID_V,'
      
        '       case when Kolicina_Z=0 then null else OBRAT_Z end OBRAT_Z' +
        ','
      
        '       case when Kolicina_K=0 then null else OBRAT_K end OBRAT_K' +
        ','
      
        '       case when Kolicina_V=0 then null else OBRAT_V end OBRAT_V' +
        ','
      
        '       case when Kolicina_Z=0 then null else TIP_OBROKA_Z end TI' +
        'P_OBROKA_Z,'
      
        '       case when Kolicina_K=0 then null else TIP_OBROKA_K end TI' +
        'P_OBROKA_K,'
      
        '       case when Kolicina_V=0 then null else TIP_OBROKA_V end TI' +
        'P_OBROKA_V'
      'from ('
      '-- Prijave'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end PRIHOD,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       count(PR.PRIJAVA_ID) as Oseb,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) + co' +
        'alesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) + co' +
        'alesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,1,1) as number) + coalesc' +
        'e(DS.DODATNI_Z,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0)) Kolicina_Z,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) + co' +
        'alesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) + co' +
        'alesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,2,1) as number) + coalesc' +
        'e(DS.DODATNI_K,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0)) Kolicina_K,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) + co' +
        'alesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) + co' +
        'alesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,3,1) as number) + coalesc' +
        'e(DS.DODATNI_V,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0)) Kolicina_V,'
      '--'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) + co' +
        'alesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,1,1) as number) + co' +
        'alesce(DS.DODATNI_Z,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,1,1) as number) + coalesc' +
        'e(DS.DODATNI_Z,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0))) Kolicina_Z_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) + co' +
        'alesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,2,1) as number) + co' +
        'alesce(DS.DODATNI_K,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,2,1) as number) + coalesc' +
        'e(DS.DODATNI_K,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0))) Kolicina_K_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) + co' +
        'alesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      
        '                 then cast(SUBSTR(PR.OBROKI,3,1) as number) + co' +
        'alesce(DS.DODATNI_V,0)'
      '                 else 0'
      '                 end'
      
        '            else cast(SUBSTR(PR.OBROKI,3,1) as number) + coalesc' +
        'e(DS.DODATNI_V,0)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0))) Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join ('
      '                        select PR.PRIJAVA_ID, DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.DAT_KON)' +
        ' then 1 else 0 end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)-1' +
        ' then 1 else 0 end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KOLICINA wh' +
        'en DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)-1' +
        ' then 1 else 0 end else 0 end) as KOLICINA_V,'
      
        '                               0.0 DODATNI_Z, 0.0 DODATNI_K, 0.0' +
        ' DODATNI_V,'
      
        '                               max(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID ' +
        'when DATUM.Datum between Trunc(PR.DAT_ZAC)+1 and trunc(PR.DAT_KO' +
        'N) then PR.KUHINJA_ID else 0 end else 0 end) as KUHINJA_ID,'
      
        '                               max(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID_' +
        'K when DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KO' +
        'N)-1 then PR.KUHINJA_ID_K else 0 end else 0 end) as KUHINJA_ID_K' +
        ','
      
        '                               max(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=0 then PR.KUHINJA_ID_' +
        'V when DATUM.Datum between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KO' +
        'N)-1 then PR.KUHINJA_ID_V else 0 end else 0 end) as KUHINJA_ID_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and DATUM.Datum between Trunc(PR.DAT_Z' +
        'AC) and trunc(PR.DAT_KON)'
      '                          and DATUM.DATUM >= :DatumOd'
      '                          and DATUM.DATUM <= :DatumDo'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA'
      '                        ) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                            and DS.DATUM = PR.DATUM'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.DATUM >= :DatumOd and'
      '      PR.DATUM <= :DatumDo and'
      '      PR.OBRAT_ID >= :OdObrat and'
      '      PR.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by'
      '       PR.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end,'
      '--       GOST.DAT_ROJSTVA,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      'union all'
      '-- Rezervacije'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39' or R.TIP_OBROK_O='#39'K' +
        #39' or R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_Z'
      '            end'
      
        '            + coalesce(DS.KOLICINA_Z,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_Z,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_K'
      '            end'
      
        '            + coalesce(DS.KOLICINA_K,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_K,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_V'
      '            end'
      
        '            + coalesce(DS.KOLICINA_V,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_V,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39'  or R.TIP_OBROK_O='#39 +
        'K'#39' or R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_Z_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_K_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from ('
      'select * from REZ'
      ') R left outer join (select C.CENIK_AI,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = R.CENIK_AI'
      '       left outer join (select REZERVACIJA_ID, DOLOCILO_ID,'
      
        '                               case when RSD.OBROKI='#39'100'#39' then D' +
        'ATUM+1 else DATUM end as DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '1,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '2,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '3,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 99'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      '                        group by REZERVACIJA_ID, DOLOCILO_ID,'
      
        '                                 case when RSD.OBROKI='#39'100'#39' then' +
        ' DATUM+1 else DATUM end,'
      
        '                                 S.TIP_OBROKA) DS on DS.REZERVAC' +
        'IJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      'union all'
      '-- Rezervacije DS'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      
        '       (coalesce(DS.KOLICINA_Z,0)) * ((R.KOLICINA-R.KORISTI_OSEB' +
        ')/R.KOLICINA) else 0 end) as Kolicina_Z,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      
        '       (coalesce(DS.KOLICINA_K,0)) * ((R.KOLICINA-R.KORISTI_OSEB' +
        ')/R.KOLICINA) else 0 end) as Kolicina_K,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      
        '       (coalesce(DS.KOLICINA_V,0)) * ((R.KOLICINA-R.KORISTI_OSEB' +
        ')/R.KOLICINA) else 0 end) as Kolicina_V,'
      '       0.0 as Kolicina_Z_O,'
      '       0.0 as Kolicina_K_O,'
      '       0.0 as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else 0.' +
        '0 end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else 0.' +
        '0 end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else 0.' +
        '0 end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else '#39#39' e' +
        'nd as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else '#39#39' e' +
        'nd as TIP_OBROKA_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else '#39#39' e' +
        'nd as TIP_OBROKA_V'
      'from ('
      'select * from REZ'
      ') R inner join (select REZERVACIJA_ID, DOLOCILO_ID,'
      
        '                               case when RSD.OBROKI='#39'100'#39' then D' +
        'ATUM+1 else DATUM end as DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '1,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '2,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '3,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 5'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      '                        group by REZERVACIJA_ID, DOLOCILO_ID,'
      
        '                                 case when RSD.OBROKI='#39'100'#39' then' +
        ' DATUM+1 else DATUM end,'
      
        '                                 S.TIP_OBROKA) DS on DS.REZERVAC' +
        'IJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else 0 ' +
        'end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else 0 ' +
        'end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else 0 ' +
        'end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else '#39#39' e' +
        'nd,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else '#39#39' e' +
        'nd,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else '#39#39' e' +
        'nd'
      ') KN'
      ') K'
      
        'where case when Kolicina_Z=0 then 0 else KUHINJA_ID end = :SM_Ku' +
        'h'
      
        '   or case when Kolicina_K=0 then 0 else KUHINJA_ID_K end = :SM_' +
        'Kuh'
      
        '   or case when Kolicina_V=0 then 0 else KUHINJA_ID_V end = :SM_' +
        'Kuh'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      ') -- PODATKI'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      '       sum(KOLICINA_Z) KOLICINA_Z,'
      '       sum(KOLICINA_Z_O) KOLICINA_Z_O,'
      '       sum(KOLICINA_K) KOLICINA_K,'
      '       sum(KOLICINA_K_O) KOLICINA_K_O,'
      '       sum(KOLICINA_V) KOLICINA_V,'
      '       sum(KOLICINA_V_O) KOLICINA_V_O,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       KOLICINA_Z,'
      '       KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_Z as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_Z<>0 or KOLICINA_Z_O<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_Z_O,'
      '       KOLICINA_K,'
      '       KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_K as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_K<>0 or KOLICINA_K_O<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       KOLICINA_V,'
      '       KOLICINA_V_O,'
      '       TIP_OBROKA_V as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_V<>0 or KOLICINA_V_O<>0'
      ')'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V')
    Left = 794
    Top = 48
    ParamData = <
      item
        Name = 'SM_KUH'
        ParamType = ptInput
      end
      item
        Name = 'OTROKSTAR'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'TG'
        ParamType = ptInput
      end
      item
        Name = 'TP'
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        ParamType = ptInput
      end
      item
        Name = 'DATDANES'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaMsSql: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      '       sum(KOLICINA_Z) KOLICINA_Z,'
      '       sum(KOLICINA_Z_O) KOLICINA_Z_O,'
      '       sum(KOLICINA_K) KOLICINA_K,'
      '       sum(KOLICINA_K_O) KOLICINA_K_O,'
      '       sum(KOLICINA_V) KOLICINA_V,'
      '       sum(KOLICINA_V_O) KOLICINA_V_O,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       KOLICINA_Z,'
      '       KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_Z as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_Z<>0 or KOLICINA_Z_O<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_Z_O,'
      '       KOLICINA_K,'
      '       KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_K as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_K<>0 or KOLICINA_K_O<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       KOLICINA_V,'
      '       KOLICINA_V_O,'
      '       TIP_OBROKA_V as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_V<>0 or KOLICINA_V_O<>0'
      ') KK'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V')
    Left = 888
    Top = 48
  end
  object sqlKuh_napoved: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       Oseb,'
      '       Kolicina_Z,'
      '       Kolicina_K,'
      '       Kolicina_V,'
      '       Kolicina_Z_O,'
      '       Kolicina_K_O,'
      '       Kolicina_V_O,'
      
        '       case when Kolicina_Z=0 then null else KUHINJA_ID end KUHI' +
        'NJA_ID,'
      
        '       case when Kolicina_K=0 then null else KUHINJA_ID_K end KU' +
        'HINJA_ID_K,'
      
        '       case when Kolicina_V=0 then null else KUHINJA_ID_V end KU' +
        'HINJA_ID_V,'
      
        '       case when Kolicina_Z=0 then null else OBRAT_Z end OBRAT_Z' +
        ','
      
        '       case when Kolicina_K=0 then null else OBRAT_K end OBRAT_K' +
        ','
      
        '       case when Kolicina_V=0 then null else OBRAT_V end OBRAT_V' +
        ','
      
        '       case when Kolicina_Z=0 then null else TIP_OBROKA_Z end TI' +
        'P_OBROKA_Z,'
      
        '       case when Kolicina_K=0 then null else TIP_OBROKA_K end TI' +
        'P_OBROKA_K,'
      
        '       case when Kolicina_V=0 then null else TIP_OBROKA_V end TI' +
        'P_OBROKA_V'
      'from ('
      'with'
      '-- Prijave'
      'PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      ') P'
      '),'
      '-- Rezervacije'
      'REZ as ('
      'select RSD.DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'union all'
      'select RSD.DATUM+1 DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      
        '                                          and RSD.DATUM+1 = RD.D' +
        'ATUM_KON'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      '-- Prijave'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end PRIHOD,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       count(PR.PRIJAVA_ID) as Oseb,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0)) Kolicina_Z,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0)) Kolicina_K,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0)) Kolicina_V,'
      '--'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0))) Kolicina_Z_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0))) Kolicina_K_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0))) Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and DATUM.DATUM between Trunc(PR.DAT_ZAC)+1 and trunc(' +
        'PR.DAT_KON)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and DATUM.DATUM between Trunc(PR.DAT_ZAC) and trunc(PR' +
        '.DAT_KON)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and DATUM.D' +
        'ATUM between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)) )'
      '                          and DATUM.DATUM >= :DatumOd'
      '                          and DATUM.DATUM <= :DatumDo'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '           and DS.DATUM = PR.DATUM'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.DATUM >= :DatumOd and'
      '      PR.DATUM <= :DatumDo and'
      '      PR.OBRAT_ID >= :OdObrat and'
      '      PR.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by'
      '       PR.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end,'
      '--       GOST.DAT_ROJSTVA,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      '--'
      'union all'
      '-- Rezervacije'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39' or R.TIP_OBROK_O='#39'K' +
        #39' or R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_Z'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0)) as Kolicina_Z,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_K'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0)) as Kolicina_K,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_V'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0)) as Kolicina_V,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39'  or R.TIP_OBROK_O='#39 +
        'K'#39' or R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_Z_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_K_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from ('
      'select * from REZ'
      ') R left outer join (select C.CENIK_AI,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = R.CENIK_AI'
      
        '       left outer join (select REZERVACIJA_ID, DOLOCILO_ID, --DA' +
        'TUM,'
      
        '                               case when RSD.OBROKI='#39'100'#39' then D' +
        'ATUM+1 else DATUM end as DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '1,1)) > 0 then case when RSD.OBLIKA_STORITVE=1 then 1 else RSD.K' +
        'OLICINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '2,1)) > 0 then case when RSD.OBLIKA_STORITVE=1 then 1 else RSD.K' +
        'OLICINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '3,1)) > 0 then case when RSD.OBLIKA_STORITVE=1 then 1 else RSD.K' +
        'OLICINA end else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 5'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                        group by REZERVACIJA_ID, DOLOCILO_ID, --' +
        'DATUM,'
      
        '                                 case when RSD.OBROKI='#39'100'#39' then' +
        ' DATUM+1 else DATUM end,'
      
        '                                 S.TIP_OBROKA) DS on DS.REZERVAC' +
        'IJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      ') KN')
    Left = 706
    Top = 48
    ParamData = <
      item
        Name = 'OTROKSTAR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TG'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATDANES'
        DataType = ftDate
        ParamType = ptInput
      end>
    object sqlKuh_napovedOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
    end
    object sqlKuh_napovedOBRAT: TStringField
      DisplayLabel = 'Obrat'
      FieldName = 'OBRAT'
      Origin = 'OBRAT'
      Size = 30
    end
    object sqlKuh_napovedDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlKuh_napovedPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
    end
    object sqlKuh_napovedSKUPINA: TStringField
      DisplayLabel = 'Skupina'
      FieldName = 'SKUPINA'
      Origin = 'SKUPINA'
      Size = 80
    end
    object sqlKuh_napovedPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      FieldName = 'PRIHOD'
      Origin = 'PRIHOD'
    end
    object sqlKuh_napovedODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      FieldName = 'ODHOD'
      Origin = 'ODHOD'
    end
    object sqlKuh_napovedDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
      Origin = 'DRZAVA_ID'
    end
    object sqlKuh_napovedOZNAKA: TStringField
      DisplayLabel = 'Oznaka'
      FieldName = 'OZNAKA'
      Origin = 'OZNAKA'
      Size = 5
    end
    object sqlKuh_napovedNAZIV: TStringField
      DisplayLabel = 'Dr'#382'ava'
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 40
    end
    object sqlKuh_napovedSTATUS_G: TStringField
      DisplayLabel = 'Status g.'
      FieldName = 'STATUS_G'
      Origin = 'STATUS_G'
      Size = 30
    end
    object sqlKuh_napovedOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = #352't. gostov'
      FieldName = 'OSEB'
      Origin = 'OSEB'
    end
    object sqlKuh_napovedKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki'
      FieldName = 'KOLICINA_Z'
      Origin = 'KOLICINA_Z'
    end
    object sqlKuh_napovedKOLICINA_Z_O: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Z otroci'
      FieldName = 'KOLICINA_Z_O'
      Origin = 'KOLICINA_Z_O'
    end
    object sqlKuh_napovedTIP_OBROKA_Z: TStringField
      DisplayLabel = 'Tip - zajtrk'
      FieldName = 'TIP_OBROKA_Z'
      Origin = 'TIP_OBROKA_Z'
    end
    object sqlKuh_napovedKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila'
      FieldName = 'KOLICINA_K'
      Origin = 'KOLICINA_K'
    end
    object sqlKuh_napovedKOLICINA_K_O: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'K otroci'
      FieldName = 'KOLICINA_K_O'
      Origin = 'KOLICINA_K_O'
    end
    object sqlKuh_napovedTIP_OBROKA_K: TStringField
      DisplayLabel = 'Tip - kosilo'
      FieldName = 'TIP_OBROKA_K'
      Origin = 'TIP_OBROKA_K'
    end
    object sqlKuh_napovedKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje'
      FieldName = 'KOLICINA_V'
      Origin = 'KOLICINA_V'
    end
    object sqlKuh_napovedKOLICINA_V_O: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'V otroci'
      FieldName = 'KOLICINA_V_O'
      Origin = 'KOLICINA_V_O'
    end
    object sqlKuh_napovedTIP_OBROKA_V: TStringField
      DisplayLabel = 'Tip - ve'#269'erja'
      FieldName = 'TIP_OBROKA_V'
      Origin = 'TIP_OBROKA_V'
    end
    object sqlKuh_napovedKUHINJA_ID: TFloatField
      FieldName = 'KUHINJA_ID'
      Origin = 'KUHINJA_ID'
    end
    object sqlKuh_napovedKUHINJA_ID_K: TFloatField
      FieldName = 'KUHINJA_ID_K'
      Origin = 'KUHINJA_ID_K'
    end
    object sqlKuh_napovedKUHINJA_ID_V: TFloatField
      FieldName = 'KUHINJA_ID_V'
      Origin = 'KUHINJA_ID_V'
    end
    object sqlKuh_napovedOBRAT_Z: TStringField
      DisplayLabel = 'SM - zajtrk'
      FieldName = 'OBRAT_Z'
      Origin = 'OBRAT_Z'
      Size = 30
    end
    object sqlKuh_napovedOBRAT_K: TStringField
      DisplayLabel = 'SM - kosilo'
      FieldName = 'OBRAT_K'
      Origin = 'OBRAT_K'
      Size = 30
    end
    object sqlKuh_napovedOBRAT_V: TStringField
      DisplayLabel = 'SM - ve'#269'erja'
      FieldName = 'OBRAT_V'
      Origin = 'OBRAT_V'
      Size = 30
    end
  end
  object dsKuh_napoved: TDataSource
    DataSet = sqlKuh_napoved
    Left = 712
    Top = 104
  end
  object sqlOsn_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       Oseb,'
      '       Kolicina_Z,'
      '       Kolicina_K,'
      '       Kolicina_V,'
      '       Kolicina_Z_O,'
      '       Kolicina_K_O,'
      '       Kolicina_V_O,'
      
        '       case when Kolicina_Z=0 then null else KUHINJA_ID end KUHI' +
        'NJA_ID,'
      
        '       case when Kolicina_K=0 then null else KUHINJA_ID_K end KU' +
        'HINJA_ID_K,'
      
        '       case when Kolicina_V=0 then null else KUHINJA_ID_V end KU' +
        'HINJA_ID_V,'
      
        '       case when Kolicina_Z=0 then null else OBRAT_Z end OBRAT_Z' +
        ','
      
        '       case when Kolicina_K=0 then null else OBRAT_K end OBRAT_K' +
        ','
      
        '       case when Kolicina_V=0 then null else OBRAT_V end OBRAT_V' +
        ','
      
        '       case when Kolicina_Z=0 then null else TIP_OBROKA_Z end TI' +
        'P_OBROKA_Z,'
      
        '       case when Kolicina_K=0 then null else TIP_OBROKA_K end TI' +
        'P_OBROKA_K,'
      
        '       case when Kolicina_V=0 then null else TIP_OBROKA_V end TI' +
        'P_OBROKA_V'
      'from ('
      'with'
      '-- Prijave'
      'PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      '),'
      '-- Rezervacije'
      'REZ as ('
      'select RSD.DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'union all'
      'select RSD.DATUM+1 DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      
        '                                          and RSD.DATUM+1 = RD.D' +
        'ATUM_KON'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      '-- Prijave'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end PRIHOD,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       count(PR.PRIJAVA_ID) as Oseb,'
      '       sum('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_Z,0))) Kolicina_Z,'
      '       sum('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_K,0))) Kolicina_K,'
      '       sum('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_V,0))) Kolicina_V,'
      '--'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_Z,0)))) Kolicina_Z_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_K,0)))) Kolicina_K_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       greatest('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            , coalesce(DS.KOLICINA_V,0)))) Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and DATUM.DATUM between Trunc(PR.DAT_ZAC)+1 and trunc(' +
        'PR.DAT_KON)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and DATUM.DATUM between Trunc(PR.DAT_ZAC) and trunc(PR' +
        '.DAT_KON)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and DATUM.D' +
        'ATUM between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)) )'
      '                          and DATUM.DATUM >= :DatumOd'
      '                          and DATUM.DATUM <= :DatumDo'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '           and DS.DATUM = PR.DATUM'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.DATUM >= :DatumOd and'
      '      PR.DATUM <= :DatumDo and'
      '      PR.OBRAT_ID >= :OdObrat and'
      '      PR.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by'
      '       PR.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end,'
      '--       GOST.DAT_ROJSTVA,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      'union all'
      '-- Rezervacije'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       greatest('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39' or R.TIP_OBROK_O='#39'K' +
        #39' or R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_Z'
      '            end'
      
        '            , coalesce(DS.KOLICINA_Z,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_Z,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       greatest('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_K'
      '            end'
      
        '            , coalesce(DS.KOLICINA_K,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_K,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       greatest('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_V'
      '            end'
      
        '            , coalesce(DS.KOLICINA_V,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_V,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39'  or R.TIP_OBROK_O='#39 +
        'K'#39' or R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_Z_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_K_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from ('
      'select * from REZ'
      ') R left outer join (select C.CENIK_AI,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = R.CENIK_AI'
      
        '       left outer join (select REZERVACIJA_ID, DOLOCILO_ID, DATU' +
        'M,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '1,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '2,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '3,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 5'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                        group by REZERVACIJA_ID, DOLOCILO_ID, DA' +
        'TUM, S.TIP_OBROKA) DS on DS.REZERVACIJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      ') KN')
    Left = 914
    Top = 184
    ParamData = <
      item
        Name = 'OTROKSTAR'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'TG'
        ParamType = ptInput
      end
      item
        Name = 'TP'
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        ParamType = ptInput
      end
      item
        Name = 'DATDANES'
        ParamType = ptInput
      end>
  end
  object sqlWithMsSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      '-- Prijave'
      'PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      '),'
      '-- Rezervacije'
      'REZ as ('
      'select RSD.DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.GOST_ID,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39','#39'O'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      'where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'union all'
      'select DATEADD(day,1,RSD.DATUM) DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.GOST_ID,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39','#39'O'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      
        '                                          and DATEADD(day,1,RSD.' +
        'DATUM) = RD.DATUM_KON'
      'where coalesce(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      ','
      '----------------------------------'
      'PODATKI as'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z-KOLICI' +
        'NA_Z_O else 0 end) KOLICINA_Z,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K-KOLICI' +
        'NA_K_O else 0 end) KOLICINA_K,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V-KOLICI' +
        'NA_V_O else 0 end) KOLICINA_V,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z_O else' +
        ' 0 end) KOLICINA_Z_O,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K_O else' +
        ' 0 end) KOLICINA_K_O,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V_O else' +
        ' 0 end) KOLICINA_V_O,'
      '       0.0 KUHINJA_ID, 0.0 KUHINJA_ID_K, 0.0 KUHINJA_ID_V,'
      
        '       cast(null as char(30)) OBRAT_Z, cast(null as char(30)) OB' +
        'RAT_K, cast(null as char(30)) OBRAT_V,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      'from ('
      '--'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       Oseb,'
      '       Kolicina_Z,'
      '       Kolicina_K,'
      '       Kolicina_V,'
      '       Kolicina_Z_O,'
      '       Kolicina_K_O,'
      '       Kolicina_V_O,'
      
        '       case when Kolicina_Z=0 then null else KUHINJA_ID end KUHI' +
        'NJA_ID,'
      
        '       case when Kolicina_K=0 then null else KUHINJA_ID_K end KU' +
        'HINJA_ID_K,'
      
        '       case when Kolicina_V=0 then null else KUHINJA_ID_V end KU' +
        'HINJA_ID_V,'
      
        '       case when Kolicina_Z=0 then null else OBRAT_Z end OBRAT_Z' +
        ','
      
        '       case when Kolicina_K=0 then null else OBRAT_K end OBRAT_K' +
        ','
      
        '       case when Kolicina_V=0 then null else OBRAT_V end OBRAT_V' +
        ','
      
        '       case when Kolicina_Z=0 then null else TIP_OBROKA_Z end TI' +
        'P_OBROKA_Z,'
      
        '       case when Kolicina_K=0 then null else TIP_OBROKA_K end TI' +
        'P_OBROKA_K,'
      
        '       case when Kolicina_V=0 then null else TIP_OBROKA_V end TI' +
        'P_OBROKA_V'
      'from ('
      '-- Prijave'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then cast(cas' +
        't(PRIJAVA.DAT_PRI as DATE) as DATETIME)  else null end PRIHOD,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '--       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39 +
        ' then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       TIP_STALNOSTI.NAZIV as STATUS_G,'
      '       count(PR.PRIJAVA_ID) as Oseb,'
      '       sum('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0)) Kolicina_Z,'
      '       sum('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0)) Kolicina_K,'
      '       sum('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0)) Kolicina_V,'
      '--'
      
        '       sum(case when DATEDIFF(DAY, CAST(GOST.DAT_ROJSTVA AS DATE' +
        '), CAST(PR.DATUM AS DATE))/365 < :OtrokStar then 1 else 0 end *'
      '       ('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0))) Kolicina_Z_O,'
      
        '       sum(case when DATEDIFF(DAY, CAST(GOST.DAT_ROJSTVA AS DATE' +
        '), CAST(PR.DATUM AS DATE))/365 < :OtrokStar then 1 else 0 end *'
      '       ('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0))) Kolicina_K_O,'
      
        '       sum(case when DATEDIFF(DAY, CAST(GOST.DAT_ROJSTVA AS DATE' +
        '), CAST(PR.DATUM AS DATE))/365 < :OtrokStar then 1 else 0 end *'
      '       ('
      
        '       case when PR.DATUM = cast(cast(PRIJAVA.DAT_PRI as DATE) a' +
        's DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = cast(cast(PRIJAVA.DAT_ODH as DATE) a' +
        's DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0))) Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,1,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,2,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTRING(PR.OBROK' +
        'I,3,1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.K' +
        'OLICINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and DATUM.DATUM between CAST(CAST(PR.DAT_ZAC AS DATE) ' +
        'AS DATETIME)+1 and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)) o' +
        'r'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and DATUM.DATUM between CAST(CAST(PR.DAT_ZAC AS DATE) ' +
        'AS DATETIME) and CAST(CAST(PR.DAT_KON AS DATE) AS DATETIME)-1) o' +
        'r'
      
        '                               (PR.OBLIKA_STORITVE=0 and DATUM.D' +
        'ATUM between CAST(PR.DAT_ZAC as DATE) and CAST(PR.DAT_KON as DAT' +
        'E)) )'
      '                          and DATUM.DATUM >= :DatumOd'
      '                          and DATUM.DATUM <= :DatumDo'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '           and DS.DATUM = PR.DATUM'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join TIP_STALNOSTI on TIP_STALNOSTI.TIP_STALNO' +
        'STI_ID = GOST.TIP_STALNOSTI_ID'
      
        '                                    and GOST.TIP_STALNOSTI_ID >=' +
        ' 1'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.DATUM >= :DatumOd and'
      '      PR.DATUM <= :DatumDo and'
      '      PR.OBRAT_ID >= :OdObrat and'
      '      PR.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by'
      '       PR.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then cast(cas' +
        't(PRIJAVA.DAT_PRI as date) as datetime) else null end,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end,'
      '--       GOST.DAT_ROJSTVA,'
      
        '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV, TIP_STALNOSTI.' +
        'NAZIV,'
      
        '--       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39 +
        ' then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      '---'
      'union all'
      '-- Rezervacije'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '--       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok' +
        #39' then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       TIP_STALNOSTI.NAZIV as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39' or R.TIP_OBROK_O='#39'K' +
        #39' or R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_Z'
      '            end'
      
        '            + coalesce(DS.KOLICINA_Z,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_Z,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_K'
      '            end'
      
        '            + coalesce(DS.KOLICINA_K,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_K,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_V'
      '            end'
      
        '            + coalesce(DS.KOLICINA_V,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_V,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,1,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39'  or R.TIP_OBROK_O='#39 +
        'K'#39' or R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,1,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTRING(R.OBROKI,1,1),'#39'0'#39')*R.Koliko_' +
        'otrok'
      '            end) as Kolicina_Z_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,2,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,2,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTRING(R.OBROKI,2,1),'#39'0'#39')*R.Koliko_' +
        'otrok'
      '            end) as Kolicina_K_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,3,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTRING(R.OBROKI,3,1),'#39'0'#39')*R.Ko' +
        'liko_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTRING(R.OBROKI,3,1),'#39'0'#39')*R.Koliko_' +
        'otrok'
      '            end) as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from ('
      'select * from REZ'
      ') R left outer join (select C.CENIK_AI,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = R.CENIK_AI'
      
        '       left outer join (select REZERVACIJA_ID, DOLOCILO_ID, DATU' +
        'M,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTRING(RSD.OBRO' +
        'KI,1,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTRING(RSD.OBRO' +
        'KI,2,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTRING(RSD.OBRO' +
        'KI,3,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 5'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                        group by REZERVACIJA_ID, DOLOCILO_ID, DA' +
        'TUM, S.TIP_OBROKA) DS on DS.REZERVACIJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      '     left outer join GOST on GOST.GOST_ID = R.GOST_ID'
      
        '     left outer join TIP_STALNOSTI on TIP_STALNOSTI.TIP_STALNOST' +
        'I_ID = GOST.TIP_STALNOSTI_ID'
      '                                  and GOST.TIP_STALNOSTI_ID >= 1'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      
        '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV, TIP_STALNOSTI.NAZ' +
        'IV,'
      
        '--       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok' +
        #39' then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      ') KN'
      ') K'
      
        'where case when Kolicina_Z=0 then 0 else KUHINJA_ID end = :SM_Ku' +
        'h'
      
        '   or case when Kolicina_K=0 then 0 else KUHINJA_ID_K end = :SM_' +
        'Kuh'
      
        '   or case when Kolicina_V=0 then 0 else KUHINJA_ID_V end = :SM_' +
        'Kuh'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      ')')
    Left = 888
    Top = 104
    ParamData = <
      item
        Name = 'SM_KUH'
        ParamType = ptInput
      end
      item
        Name = 'OTROKSTAR'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'TG'
        ParamType = ptInput
      end
      item
        Name = 'TP'
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        ParamType = ptInput
      end
      item
        Name = 'DATDANES'
        ParamType = ptInput
      end>
  end
  object sqlOsn_save: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       Oseb,'
      '       Kolicina_Z,'
      '       Kolicina_K,'
      '       Kolicina_V,'
      '       Kolicina_Z_O,'
      '       Kolicina_K_O,'
      '       Kolicina_V_O,'
      
        '       case when Kolicina_Z=0 then null else KUHINJA_ID end KUHI' +
        'NJA_ID,'
      
        '       case when Kolicina_K=0 then null else KUHINJA_ID_K end KU' +
        'HINJA_ID_K,'
      
        '       case when Kolicina_V=0 then null else KUHINJA_ID_V end KU' +
        'HINJA_ID_V,'
      
        '       case when Kolicina_Z=0 then null else OBRAT_Z end OBRAT_Z' +
        ','
      
        '       case when Kolicina_K=0 then null else OBRAT_K end OBRAT_K' +
        ','
      
        '       case when Kolicina_V=0 then null else OBRAT_V end OBRAT_V' +
        ','
      
        '       case when Kolicina_Z=0 then null else TIP_OBROKA_Z end TI' +
        'P_OBROKA_Z,'
      
        '       case when Kolicina_K=0 then null else TIP_OBROKA_K end TI' +
        'P_OBROKA_K,'
      
        '       case when Kolicina_V=0 then null else TIP_OBROKA_V end TI' +
        'P_OBROKA_V'
      'from ('
      'with'
      '-- Prijave'
      'PRIJ as ('
      'select distinct'
      '       OBRAT_ID,'
      '       DATUM,'
      '       PRIJAVA_ID,'
      '       PROSTOR_ID,'
      '       OBROKI,'
      '       KUHINJA_ID,'
      '       KUHINJA_ID_K,'
      '       KUHINJA_ID_V,'
      '       CENIK_AI'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.DAT_ZAC as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      'union all'
      'select PR.OBRAT_ID,'
      '       PR.DAT_KON as DATUM,'
      '       PR.PRIJAVA_ID,'
      '       PR.PROSTOR_ID,'
      '       PR.OBROKI,'
      '       PR.KUHINJA_ID,'
      '       PR.KUHINJA_ID_K,'
      '       PR.KUHINJA_ID_V,'
      '       PR.CENIK_AI'
      'from PREMESTITEV PR'
      '     inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and P.DAT_ODH = PR.DAT_KON'
      'where PR.VRSTA_STORITVE = 3'
      '  and PR.VRSTA_PROSTORA = 0'
      '  and PR.PRIJAVLJEN <> '#39'S'#39
      ') P'
      '),'
      '-- Rezervacije'
      'REZ as ('
      'select RSD.DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      'union all'
      'select RSD.DATUM+1 DATUM,'
      '       RD.OBRAT_ID,'
      '       RD.REZERVACIJA_ID, RD.DOLOCILO_ID,'
      '       RD.PARTNER_ID,'
      '       RD.DATUM_ZAC, RD.DATUM_KON, RD.KORISTI_OSEB,'
      '       RD.DRZAVA_ID,'
      '       RD.STATUS_GOSTA,'
      '       RD.TIP_GOST_ID,'
      '       RD.TIP_PROGRAM_ID,'
      '       RD.TIP_PROSTORA,'
      '       RD.TIP_OBROK_P, RD.TIP_OBROK_O,'
      
        '       case when coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) < RD.KORISTI_OSEB then ' +
        '0'
      
        '            else coalesce(RD.KOLIKO_OTROK,0)+coalesce(RD.KOLIKO_' +
        'OTROK_1,0)+coalesce(RD.KOLIKO_OTROK_2,0) - RD.KORISTI_OSEB end a' +
        's Koliko_otrok,'
      '       RSD.OBROKI, RSD.KOLICINA,'
      '       RSD.KOLIKO_Z, RSD.KOLIKO_K, RSD.KOLIKO_V,'
      '       RSD.KUHINJA_ID, RSD.KUHINJA_ID_K, RSD.KUHINJA_ID_V,'
      '       RSD.CENIK_AI'
      'from REZERV_DOLOCILA RD'
      
        '     inner join REZERVACIJA R on R.REZERVACIJA_ID = RD.REZERVACI' +
        'JA_ID'
      
        '                             and R.STATUS not in ('#39'U'#39','#39'V'#39','#39'W'#39','#39'X' +
        #39','#39'L'#39','#39'Y'#39')'
      
        '     inner join REZERV_STORITVE_DNEVNI RSD on RSD.REZERVACIJA_ID' +
        ' = RD.REZERVACIJA_ID'
      
        '                                          and RSD.DOLOCILO_ID = ' +
        'RD.DOLOCILO_ID'
      
        '                                          and RSD.VRSTA_STORITVE' +
        ' = 3'
      
        '                                          and RSD.DATUM+1 = RD.D' +
        'ATUM_KON'
      'where nvl(RD.STATUS,'#39' '#39') <> '#39'S'#39
      ')'
      '-- Prijave'
      'select PR.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end PRIHOD,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end ODHOD,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      '       count(PR.PRIJAVA_ID) as Oseb,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0)) Kolicina_Z,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0)) Kolicina_K,'
      '       sum('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0)) Kolicina_V,'
      '--'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,1,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0))) Kolicina_Z_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,2,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0))) Kolicina_K_O,'
      
        '       sum(case when Trunc((PR.DATUM - GOST.DAT_ROJSTVA)/365)<:O' +
        'trokStar then 1 else 0 end *'
      '       ('
      '       case when PR.DATUM = Trunc(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = Trunc(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTR(PR.OBROKI,3,1) as number)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0))) Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '       left outer join (select PR.PRIJAVA_ID,DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1 else PR.KOLI' +
        'CINA end else 0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and DATUM.DATUM between Trunc(PR.DAT_ZAC)+1 and trunc(' +
        'PR.DAT_KON)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and DATUM.DATUM between Trunc(PR.DAT_ZAC) and trunc(PR' +
        '.DAT_KON)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and DATUM.D' +
        'ATUM between Trunc(PR.DAT_ZAC) and trunc(PR.DAT_KON)) )'
      '                          and DATUM.DATUM >= :DatumOd'
      '                          and DATUM.DATUM <= :DatumDo'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '           and DS.DATUM = PR.DATUM'
      '       left outer join GOST on GOST.GOST_ID = PRIJAVA.GOST_ID'
      
        '       left outer join DRZAVA on DRZAVA.DRZAVA_ID = GOST.DRZAVA_' +
        'ID'
      
        '       left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA' +
        '_ID = GOST.STALNOST'
      
        '       left outer join PARTNER on PARTNER.PARTNER_ID = PRIJAVA.S' +
        'KUPINA_ID'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             and (TIP_PROSTOR.KATEGORIJA_ID=:Kat' +
        ' OR 0=:Kat )'
      
        '     left outer join (select C.CENIK_AI, MIN(CS.STORITEV_ID) OBR' +
        'OK_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN CS.STORITEV_ID END) Z_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN CS.STORITEV_ID END) K_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN CS.STORITEV_ID END) V_ID,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = PR.CENIK_AI'
      
        '     left outer join STORITEV S_Z on S_Z.STORITEV_ID = coalesce(' +
        'OBROKI.Z_ID,OBROKI.OBROK_ID)'
      '                                 and S_Z.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_Z on SK_Z.KRITERIJ_ID ' +
        '= S_Z.KRITERIJ_ID_1'
      
        '                                           and SK_Z.SKUPINA_ID =' +
        ' 1'
      
        '                                         and (coalesce(SK_Z.OBRA' +
        'T_ID,0)=0 OR SK_Z.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_K on S_K.STORITEV_ID = coalesce(' +
        'OBROKI.K_ID,OBROKI.OBROK_ID)'
      '                                 and S_K.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_K on SK_K.KRITERIJ_ID ' +
        '= S_K.KRITERIJ_ID_1'
      
        '                                           and SK_K.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_K.OB' +
        'RAT_ID,0)=0 OR SK_K.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STORITEV S_V on S_V.STORITEV_ID = coalesce(' +
        'OBROKI.V_ID,OBROKI.OBROK_ID)'
      '                                 and S_V.VRSTA_STORITVE = 2'
      
        '     left outer join STORITEV_KRITERIJ SK_V on SK_V.KRITERIJ_ID ' +
        '= S_V.KRITERIJ_ID_1'
      
        '                                           and SK_V.SKUPINA_ID =' +
        ' 1'
      
        '                                           and (coalesce(SK_V.OB' +
        'RAT_ID,0)=0 OR SK_V.OBRAT_ID=PR.OBRAT_ID)'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else coalesce(PR.KU' +
        'HINJA_ID,   SK_Z.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else coalesce(PR.KU' +
        'HINJA_ID_K, SK_K.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else coalesce(PR.KU' +
        'HINJA_ID_V, SK_V.STR_MESTO_ID) end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = PR.' +
        'OBRAT_ID'
      'where PR.DATUM >= :DatumOd and'
      '      PR.DATUM <= :DatumDo and'
      '      PR.OBRAT_ID >= :OdObrat and'
      '      PR.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR PRIJAVA.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR PRIJAVA.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (PRIJAVA.SKUPINA_ID >= :Od_K and PRIJAVA.SKU' +
        'PINA_ID <= :Do_K))'
      'group by'
      '       PR.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       PR.DATUM,'
      
        '       case when PRIJAVA.SKUPINA_ID=0 then null else PRIJAVA.SKU' +
        'PINA_ID end,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then trunc(PR' +
        'IJAVA.DAT_PRI) else null end,'
      
        '       case when coalesce(PRIJAVA.SKUPINA_ID,0)<>0 then PRIJAVA.' +
        'DAT_ODH else null end,'
      '--       GOST.DAT_ROJSTVA,'
      '       GOST.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when GOST.STALNOST=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' t' +
        'hen null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else co' +
        'alesce(PR.KUHINJA_ID,   SK_Z.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else co' +
        'alesce(PR.KUHINJA_ID_K, SK_K.STR_MESTO_ID) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else co' +
        'alesce(PR.KUHINJA_ID_V, SK_V.STR_MESTO_ID) end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      'union all'
      '-- Rezervacije'
      'select R.OBRAT_ID,'
      '       HOTEL.NAZIV OBRAT,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV as Skupina,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end PRIHOD,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end ODHOD,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end as STATUS_G,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB then R.KOLICINA-R' +
        '.KORISTI_OSEB else 0 end) as Oseb,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39' or R.TIP_OBROK_O='#39'K' +
        #39' or R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_Z'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_Z'
      '            end'
      
        '            + coalesce(DS.KOLICINA_Z,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_Z,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      '                 then R.KOLIKO_K'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_K'
      '            end'
      
        '            + coalesce(DS.KOLICINA_K,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_K,'
      
        '       sum(case when R.KOLICINA>R.KORISTI_OSEB and R.KOLICINA>0 ' +
        'then'
      '       (case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      '                 then R.KOLIKO_V'
      '                 else 0'
      '                 end'
      '            else R.KOLIKO_V'
      '            end'
      
        '            + coalesce(DS.KOLICINA_V,0)) * ((R.KOLICINA-R.KORIST' +
        'I_OSEB)/R.KOLICINA) else 0 end) as Kolicina_V,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      '            then case when R.TIP_OBROK_P='#39'Z'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'Z'#39'  or R.TIP_OBROK_O='#39 +
        'K'#39' or R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,1,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_Z_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      
        '            then case when R.TIP_OBROK_O='#39'K'#39' or R.TIP_OBROK_O='#39'V' +
        #39
      
        '                 then coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,2,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_K_O,'
      '       sum('
      '       case when R.DATUM = R.DATUM_ZAC'
      
        '            then case when R.TIP_OBROK_P='#39'Z'#39' or R.TIP_OBROK_P='#39'K' +
        #39' or R.TIP_OBROK_P='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      '            when R.DATUM = R.DATUM_KON'
      '            then case when R.TIP_OBROK_O='#39'V'#39
      
        '                 then coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Kolik' +
        'o_otrok'
      '                 else 0'
      '                 end'
      
        '            else coalesce(SUBSTR(R.OBROKI,3,1),'#39'0'#39')*R.Koliko_otr' +
        'ok'
      '            end) as Kolicina_V_O,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end as KUHINJA_ID,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end as KUHINJA_ID_K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end as KUHINJA_ID_V,'
      '       SM_Z.NAZIV OBRAT_Z,'
      '       SM_K.NAZIV OBRAT_K,'
      '       SM_V.NAZIV OBRAT_V,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end as TIP_OBROKA_Z,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'K,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end as TIP_OBROKA_' +
        'V'
      'from ('
      'select * from REZ'
      ') R left outer join (select C.CENIK_AI,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'Z' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_Z,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'K' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_K,'
      
        '                             MAX(CASE STORITEV.TIP_OBROK WHEN '#39'V' +
        #39' THEN STORITEV.TIP_OBROKA END) TIP_OBROKA_V'
      '                      from CENIK C'
      
        '                           inner join CENIK_SEST CS on CS.CENIK_' +
        'AI = C.CENIK_AI'
      
        '                                                   and CS.VRSTA_' +
        'STORITVE = 2'
      
        '                           inner join STORITEV on STORITEV.STORI' +
        'TEV_ID = CS.STORITEV_ID'
      
        '                                              and STORITEV.VRSTA' +
        '_STORITVE = CS.VRSTA_STORITVE'
      '                      group by C.CENIK_AI'
      '                     ) OBROKI on OBROKI.CENIK_AI = R.CENIK_AI'
      
        '       left outer join (select REZERVACIJA_ID, DOLOCILO_ID, DATU' +
        'M,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '1,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '2,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(RSD.OBROKI,' +
        '3,1)) > 0 then RSD.KOLICINA else 0 end) as KOLICINA_V,'
      
        '                               max(RSD.KUHINJA_ID) KUHINJA_ID, m' +
        'ax(RSD.KUHINJA_ID_K) KUHINJA_ID_K, max(RSD.KUHINJA_ID_V) KUHINJA' +
        '_ID_V'
      '                        from REZERV_STORITVE_DNEVNI RSD'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = RSD.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = RSD.VRSTA_STORITVE'
      '                        where RSD.VRSTA_STORITVE = 5'
      '                          and coalesce(RSD.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                        group by REZERVACIJA_ID, DOLOCILO_ID, DA' +
        'TUM, S.TIP_OBROKA) DS on DS.REZERVACIJA_ID = R.REZERVACIJA_ID'
      
        '                                                                ' +
        '       and DS.DOLOCILO_ID = R.DOLOCILO_ID'
      
        '                                                                ' +
        '       and DS.DATUM = R.DATUM'
      
        '     left outer join PARTNER on R.PARTNER_ID = PARTNER.PARTNER_I' +
        'D'
      '     left outer join DRZAVA on R.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      
        '     left outer join TIP_PROSTOR on R.TIP_PROSTORA = TIP_PROSTOR' +
        '.TIP_PROSTOR_ID'
      
        '     left outer join STATUS_GOSTA on STATUS_GOSTA.STATUS_GOSTA_I' +
        'D = R.STATUS_GOSTA'
      
        '     left outer join STR_MESTO SM_Z on SM_Z.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.KUHINJA_ID  ' +
        ' end'
      
        '     left outer join STR_MESTO SM_K on SM_K.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.KUHINJA_ID_K' +
        ' end'
      
        '     left outer join STR_MESTO SM_V on SM_V.STR_MESTO_ID = case ' +
        'when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.KUHINJA_ID_V' +
        ' end'
      
        '     left outer join STR_MESTO HOTEL on HOTEL.STR_MESTO_ID = R.O' +
        'BRAT_ID'
      'where R.DATUM >= :DatumOd and'
      '      R.DATUM <= :DatumDo and'
      '      R.DATUM_ZAC >= :DatDanes and'
      '      R.OBRAT_ID >= :OdObrat and'
      '      R.OBRAT_ID <= :DoObrat and'
      '      (0 = :TG OR R.TIP_GOST_ID = :TG) and'
      '      (0 = :TP OR R.TIP_PROGRAM_ID = :TP) and'
      '      (0 = :Kat OR TIP_PROSTOR.KATEGORIJA_ID=:Kat) and'
      
        '      (0 = :Od_K OR (R.PARTNER_ID >= :Od_K and R.PARTNER_ID <= :' +
        'Do_K))'
      'group by'
      '       R.OBRAT_ID,'
      '       HOTEL.NAZIV,'
      '       R.DATUM,'
      '       R.PARTNER_ID,'
      '       PARTNER.NAZIV,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_ZAC el' +
        'se null end,'
      
        '       case when coalesce(R.PARTNER_ID,0)<>0 then R.DATUM_KON el' +
        'se null end,'
      '       R.DRZAVA_ID,DRZAVA.OZNAKA,DRZAVA.NAZIV,'
      
        '       case when R.STATUS_GOSTA=1 or STATUS_GOSTA.NAZIV='#39'Otrok'#39' ' +
        'then null else STATUS_GOSTA.NAZIV end,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.KUHINJA_ID   else R.' +
        'KUHINJA_ID   end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.KUHINJA_ID_K else R.' +
        'KUHINJA_ID_K end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.KUHINJA_ID_V else R.' +
        'KUHINJA_ID_V end,'
      '       SM_Z.NAZIV,'
      '       SM_K.NAZIV,'
      '       SM_V.NAZIV,'
      
        '       case when DS.KUHINJA_ID<>0   then DS.TIP_OBROKA else OBRO' +
        'KI.TIP_OBROKA_Z end,'
      
        '       case when DS.KUHINJA_ID_K<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_K,OBROKI.TIP_OBROKA_Z) end,'
      
        '       case when DS.KUHINJA_ID_V<>0 then DS.TIP_OBROKA else coal' +
        'esce(OBROKI.TIP_OBROKA_V,OBROKI.TIP_OBROKA_Z) end'
      ') KN')
    Left = 802
    Top = 144
    ParamData = <
      item
        Name = 'OTROKSTAR'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'KAT'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'TG'
        ParamType = ptInput
      end
      item
        Name = 'TP'
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        ParamType = ptInput
      end
      item
        Name = 'DATDANES'
        ParamType = ptInput
      end>
  end
  object sqlOsnovaVIEW: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'with'
      'PODATKI as'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z-KOLICI' +
        'NA_Z_O else 0 end) KOLICINA_Z,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K-KOLICI' +
        'NA_K_O else 0 end) KOLICINA_K,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V-KOLICI' +
        'NA_V_O else 0 end) KOLICINA_V,'
      
        '       sum(case when KUHINJA_ID  =:SM_Kuh then KOLICINA_Z_O else' +
        ' 0 end) KOLICINA_Z_O,'
      
        '       sum(case when KUHINJA_ID_K=:SM_Kuh then KOLICINA_K_O else' +
        ' 0 end) KOLICINA_K_O,'
      
        '       sum(case when KUHINJA_ID_V=:SM_Kuh then KOLICINA_V_O else' +
        ' 0 end) KOLICINA_V_O,'
      '       0.0 KUHINJA_ID, 0.0 KUHINJA_ID_K, 0.0 KUHINJA_ID_V,'
      
        '       cast(null as char(30)) OBRAT_Z, cast(null as char(30)) OB' +
        'RAT_K, cast(null as char(30)) OBRAT_V,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      'from ('
      'select * from KUHINJA_NAPOVED'
      '--) KN'
      'where DATUM >= :DatumOd and'
      '      DATUM <= :DatumDo and'
      '      OBRAT_ID >= :OdObrat and'
      '      OBRAT_ID <= :DoObrat and'
      
        '      (0 = :Od_K OR (PARTNER_ID >= :Od_K and PARTNER_ID <= :Do_K' +
        '))'
      ') K'
      
        'where case when Kolicina_Z=0 then 0 else KUHINJA_ID end = :SM_Ku' +
        'h'
      
        '   or case when Kolicina_K=0 then 0 else KUHINJA_ID_k end = :SM_' +
        'Kuh'
      
        '   or case when Kolicina_V=0 then 0 else KUHINJA_ID_V end = :SM_' +
        'Kuh'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA_Z,'
      '       TIP_OBROKA_K,'
      '       TIP_OBROKA_V'
      ') -- PODATKI'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       sum(OSEB) OSEB,'
      '       sum(KOLICINA_Z) KOLICINA_Z,'
      '       sum(KOLICINA_Z_O) KOLICINA_Z_O,'
      '       sum(KOLICINA_K) KOLICINA_K,'
      '       sum(KOLICINA_K_O) KOLICINA_K_O,'
      '       sum(KOLICINA_V) KOLICINA_V,'
      '       sum(KOLICINA_V_O) KOLICINA_V_O,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from'
      '('
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       KOLICINA_Z,'
      '       KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_Z as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_Z<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_Z_O,'
      '       KOLICINA_K,'
      '       KOLICINA_K_O,'
      '       0.0 KOLICINA_V,'
      '       0.0 KOLICINA_V_O,'
      '       TIP_OBROKA_K as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_K<>0'
      'union all'
      'select OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       OSEB,'
      '       0.0 KOLICINA_Z,'
      '       0.0 KOLICINA_Z_O,'
      '       0.0 KOLICINA_K,'
      '       0.0 KOLICINA_K_O,'
      '       KOLICINA_V,'
      '       KOLICINA_V_O,'
      '       TIP_OBROKA_V as Tip_obroka,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V'
      'from PODATKI'
      'where KOLICINA_V<>0'
      ')'
      'group by OBRAT_ID,'
      '       OBRAT,'
      '       DATUM,'
      '       PARTNER_ID,'
      '       SKUPINA,'
      '       PRIHOD,'
      '       ODHOD,'
      '       DRZAVA_ID,OZNAKA,NAZIV,'
      '       STATUS_G,'
      '       TIP_OBROKA,'
      '       KUHINJA_ID, KUHINJA_ID_K, KUHINJA_ID_V,'
      '       OBRAT_Z, OBRAT_K, OBRAT_V')
    Left = 794
    Top = 104
    ParamData = <
      item
        Name = 'SM_KUH'
        ParamType = ptInput
      end
      item
        Name = 'DATUMOD'
        ParamType = ptInput
      end
      item
        Name = 'DATUMDO'
        ParamType = ptInput
      end
      item
        Name = 'ODOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'DOOBRAT'
        ParamType = ptInput
      end
      item
        Name = 'OD_K'
        ParamType = ptInput
      end
      item
        Name = 'DO_K'
        ParamType = ptInput
      end>
  end
end
