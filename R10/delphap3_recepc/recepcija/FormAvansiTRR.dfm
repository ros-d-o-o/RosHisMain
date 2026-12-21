object frmAvansiTRR: TfrmAvansiTRR
  Left = -4
  Top = -4
  Caption = 'Prenos avansov'
  ClientHeight = 805
  ClientWidth = 1268
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 786
    Width = 1268
    Height = 19
    Panels = <>
    ExplicitTop = 785
    ExplicitWidth = 1264
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1268
    Height = 41
    Align = alTop
    Caption = 'SEZNAM PREJETIH AVANSOV'
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 4
    ExplicitWidth = 1264
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 78
    Width = 1268
    Height = 98
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnEnter = pnlGlavaEnter
    ExplicitWidth = 1264
    object pnlFilter: TPanel
      Left = 1
      Top = 1
      Width = 665
      Height = 96
      Align = alLeft
      TabOrder = 0
      object Label1: TLabel
        Left = 366
        Top = 41
        Width = 14
        Height = 16
        Caption = 'od'
      end
      object Label10: TLabel
        Left = 37
        Top = 41
        Width = 55
        Height = 16
        Alignment = taRightJustify
        Caption = 'Izbira po:'
      end
      object Label14: TLabel
        Left = 46
        Top = 69
        Width = 46
        Height = 16
        Alignment = taRightJustify
        Caption = 'Iskanje:'
      end
      object Label2: TLabel
        Left = 491
        Top = 41
        Width = 14
        Height = 16
        Caption = 'do'
      end
      object Label3: TLabel
        Left = 8
        Top = 10
        Width = 86
        Height = 16
        Alignment = taRightJustify
        Caption = 'Status Avansa:'
      end
      object btnPocistiIskanje: TButton
        Left = 616
        Top = 67
        Width = 29
        Height = 25
        Hint = 'Po'#269'isti iskanje'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ImageIndex = 5
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnPocistiIskanjeClick
      end
      object cbStatus: TComboBox
        Left = 100
        Top = 6
        Width = 145
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 1
        Text = 'Odprti avansi'
        OnChange = cbStatusChange
        Items.Strings = (
          'Odprti avansi'
          'Zaklju'#269'eni avansi'
          'Vsi avansi'
          'Izlo'#269'eni avansi')
      end
      object DatumDo: TwwDBDateTimePicker
        Left = 513
        Top = 37
        Width = 97
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        ShowButton = True
        TabOrder = 2
        DisplayFormat = 'DD.MM.YYYY'
        OnChange = DatumDoChange
      end
      object DatumOd: TwwDBDateTimePicker
        Left = 388
        Top = 37
        Width = 97
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        ShowButton = True
        TabOrder = 3
        DisplayFormat = 'DD.MM.YYYY'
        OnChange = DatumOdChange
      end
      object edtSearch: TEdit
        Left = 98
        Top = 67
        Width = 512
        Height = 24
        CharCase = ecUpperCase
        TabOrder = 4
        OnChange = edtSearchChange
      end
      object Panel6: TPanel
        Left = 98
        Top = 32
        Width = 262
        Height = 27
        BevelOuter = bvNone
        Ctl3D = False
        ParentCtl3D = False
        TabOrder = 5
        object rgOblika: TRadioGroup
          Left = 0
          Top = -7
          Width = 280
          Height = 36
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Datumu pla'#269'ila'
            'Datumu prenosa')
          TabOrder = 0
          StyleElements = [seFont, seClient]
          OnClick = rgOblikaClick
        end
      end
    end
    object pnlFilterNAV: TPanel
      Left = 666
      Top = 1
      Width = 601
      Height = 96
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitWidth = 597
      object Label4: TLabel
        Left = 6
        Top = 10
        Width = 69
        Height = 16
        Alignment = taRightJustify
        Caption = 'Status NAV:'
      end
      object cbNavStatus: TComboBox
        Left = 81
        Top = 5
        Width = 140
        Height = 24
        Style = csDropDownList
        ItemIndex = 0
        TabOrder = 0
        Text = 'Vsi zapisi'
        OnChange = cbNavStatusChange
        Items.Strings = (
          'Vsi zapisi'
          'Neposlani'
          'Za po'#353'iljanje'
          'Poslani'
          'Napake')
      end
      object btNavIzberiVse: TButton
        AlignWithMargins = True
        Left = 6
        Top = 61
        Width = 105
        Height = 30
        Hint = 
          'Ozna'#269'i vse zapise na trenutnem seznamu, ki '#353'e niso poslani v NAV' +
          ' za po'#353'iljanje'
        Caption = 'Izberi vse'
        ImageIndex = 380
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btNavIzberiVseClick
      end
      object btNavPocistiVse: TButton
        AlignWithMargins = True
        Left = 117
        Top = 61
        Width = 105
        Height = 30
        Hint = 
          'Po'#269'isti vse zapise na trenutnem seznamu, ki so ozna'#269'eni za po'#353'il' +
          'janje v NAV'
        Caption = 'Po'#269'isti vse'
        ImageIndex = 381
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = btNavPocistiVseClick
      end
      object btnNavPoslji: TButton
        AlignWithMargins = True
        Left = 228
        Top = 61
        Width = 141
        Height = 30
        Hint = 'Po'#353'iljanje vseh zapisov, ki so ozna'#269'eni za po'#353'iljanje v NAV'
        Caption = 'Po'#353'lji v NAVISION'
        ImageIndex = 290
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnNavPosljiClick
      end
      object chkBrezPartnerja: TcxCheckBox
        Left = 6
        Top = 32
        Caption = 'Prika'#382'i samo zapise brez partnerja'
        Properties.OnEditValueChanged = chkBrezPartnerjaPropertiesEditValueChanged
        TabOrder = 4
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 176
    Width = 1268
    Height = 45
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnExit = Panel2Exit
    ExplicitWidth = 1264
    object gpGumbi: TGridPanel
      Left = 1
      Top = 1
      Width = 1266
      Height = 43
      Align = alClient
      ColumnCollection = <
        item
          SizeStyle = ssAuto
          Value = 9.090909090909092000
        end
        item
          SizeStyle = ssAuto
          Value = 10.000000000000000000
        end
        item
          SizeStyle = ssAuto
          Value = 100.000000000000000000
        end
        item
          SizeStyle = ssAuto
          Value = 12.500000000000000000
        end
        item
          SizeStyle = ssAuto
          Value = 14.285714285714290000
        end
        item
          SizeStyle = ssAuto
          Value = 16.666666666666670000
        end
        item
          SizeStyle = ssAuto
          Value = 20.000000000000010000
        end
        item
          SizeStyle = ssAuto
          Value = 25.000000000000010000
        end
        item
          SizeStyle = ssAuto
          Value = 33.333333333333360000
        end
        item
          SizeStyle = ssAuto
          Value = 50.000000000000040000
        end
        item
          SizeStyle = ssAuto
          Value = 100.000000000000000000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = btnAvansi
          Row = 0
        end
        item
          Column = 1
          Control = btnRocniPrenos
          Row = 0
        end
        item
          Column = 2
          Control = brRocniPrenosDogodek
          Row = 0
        end
        item
          Column = 3
          Control = btnBrisanje
          Row = 0
        end
        item
          Column = 4
          Control = btnCakanje
          Row = 0
        end
        item
          Column = 5
          Control = btnIzlociAvans
          Row = 0
        end
        item
          Column = 6
          Control = btnRocnoUrejen
          Row = 0
        end
        item
          Column = 7
          Control = btnVsebinaRez
          Row = 0
        end
        item
          Column = 8
          Control = btnSeznamRez
          Row = 0
        end
        item
          Column = 9
          Control = btnVsebinaDogodek
          Row = 0
        end
        item
          Column = 10
          Control = btnSeznamDog
          Row = 0
        end>
      RowCollection = <
        item
          Value = 100.000000000000000000
        end>
      TabOrder = 0
      ExplicitWidth = 1262
      DesignSize = (
        1266
        43)
      object btnAvansi: TButton
        AlignWithMargins = True
        Left = 4
        Top = 6
        Width = 141
        Height = 30
        Hint = 'Prenos vseh nerazporejenih avansov v rezervacije in MICE dogodke'
        Anchors = []
        Caption = 'Avtomatski prenos'
        ImageIndex = 72
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnAvansiClick
      end
      object btnRocniPrenos: TButton
        AlignWithMargins = True
        Left = 151
        Top = 6
        Width = 130
        Height = 30
        Hint = 'Ro'#269'ni prenos nerazporejenega avansa v rezervacijo'
        Anchors = []
        Caption = 'Ro'#269'ni prenos REZ.'
        ImageIndex = 76
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnRocniPrenosClick
      end
      object brRocniPrenosDogodek: TButton
        AlignWithMargins = True
        Left = 287
        Top = 6
        Width = 134
        Height = 30
        Hint = 'Ro'#269'ni prenos nerazporejenga avansa na MICE dogodek'
        Anchors = []
        Caption = 'Ro'#269'ni prenos DOG.'
        ImageIndex = 76
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = brRocniPrenosDogodekClick
      end
      object btnBrisanje: TButton
        AlignWithMargins = True
        Left = 427
        Top = 6
        Width = 102
        Height = 30
        Hint = 'Brisanje prene'#353'enaga avansa iz rezervacije'
        Anchors = []
        Caption = 'Bri'#353'i prenos'
        ImageIndex = 10
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnBrisanjeClick
      end
      object btnCakanje: TButton
        AlignWithMargins = True
        Left = 535
        Top = 6
        Width = 125
        Height = 30
        Hint = 'Sprememba statusa avansa'
        Anchors = []
        Caption = 'Dodaj na '#269'akanje'
        ImageIndex = 362
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnClick = btnCakanjeClick
      end
      object btnIzlociAvans: TButton
        AlignWithMargins = True
        Left = 666
        Top = 6
        Width = 100
        Height = 30
        Hint = 'Izlo'#269'itev avansa iz seznama prejetih avansov'
        Anchors = []
        Caption = 'Izlo'#269'i avans'
        ImageIndex = 12
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        OnClick = btnIzlociAvansClick
      end
      object btnRocnoUrejen: TButton
        AlignWithMargins = True
        Left = 772
        Top = 6
        Width = 105
        Height = 30
        Hint = 'Ro'#269'ni prenos nerazporejenega avansa v rezervacijo'
        Anchors = []
        Caption = 'Ro'#269'no urejen'
        ImageIndex = 3
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
        OnClick = btnRocnoUrejenClick
      end
      object btnVsebinaRez: TButton
        AlignWithMargins = True
        Left = 883
        Top = 6
        Width = 105
        Height = 30
        Hint = 'Vsebina rezervacije'
        Anchors = []
        Caption = 'Vsebina rez.'
        ImageIndex = 217
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        OnClick = btnVsebinaRezClick
      end
      object btnSeznamRez: TButton
        AlignWithMargins = True
        Left = 994
        Top = 6
        Width = 105
        Height = 30
        Hint = 'Seznam rezervacija'
        Anchors = []
        Caption = 'Seznam rez.'
        ImageIndex = 310
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        OnClick = btnSeznamRezClick
      end
      object btnVsebinaDogodek: TButton
        AlignWithMargins = True
        Left = 1105
        Top = 6
        Width = 104
        Height = 30
        Hint = 'Prika'#382'i dogodek'
        Anchors = []
        Caption = 'Vsebina dog.'
        ImageIndex = 217
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 9
        OnClick = btnVsebinaDogodekClick
      end
      object btnSeznamDog: TButton
        AlignWithMargins = True
        Left = 1215
        Top = 6
        Width = 105
        Height = 30
        Hint = 'Seznam rezervacija'
        Anchors = []
        Caption = 'Seznam dog.'
        ImageIndex = 310
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        OnClick = btnSeznamDogClick
      end
    end
  end
  object pnlBottomButtons: TPanel
    Left = 0
    Top = 751
    Width = 1268
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitTop = 750
    ExplicitWidth = 1264
    DesignSize = (
      1268
      35)
    object BitBtn1: TButton
      Left = 1188
      Top = 3
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 8
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 1184
    end
    object btnTiskaj: TButton
      Left = 4
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      Visible = False
      OnClick = btnTiskajClick
    end
  end
  object pnlUvoz: TPanel
    Left = 0
    Top = 41
    Width = 1268
    Height = 37
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1264
    object btnUploadDS: TButton
      Left = 4
      Top = 6
      Width = 97
      Height = 25
      Hint = 'Nalo'#382'i datoteko v DS'
      Caption = 'Uvozi XML'
      ImageIndex = 155
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnUploadDSClick
    end
  end
  object grdPlacila: TcxGrid
    AlignWithMargins = True
    Left = 3
    Top = 224
    Width = 1262
    Height = 524
    Align = alClient
    BorderStyle = cxcbsNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    PopupMenu = pmMeni
    TabOrder = 7
    OnEnter = grdPlacilaEnter
    LookAndFeel.NativeStyle = True
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitLeft = 8
    object grdPlacila_tv: TcxGridDBTableView
      OnKeyDown = grdPlacila_tvKeyDown
      OnKeyPress = grdPlacila_tvKeyPress
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellClick = grdPlacila_tvCellClick
      OnCellDblClick = grdPlacila_tvCellDblClick
      OnCustomDrawCell = grdPlacila_tvCustomDrawCell
      OnEditing = grdPlacila_tvEditing
      OnFocusedRecordChanged = grdPlacila_tvFocusedRecordChanged
      DataController.DataSource = dsAvansi
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.MRUItemsList = False
      Filtering.ColumnMRUItemsList = False
      FilterRow.InfoText = 'Vnestite kriterije iskanja'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.ImmediateEditor = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfVisibleWhenExpanded
      OptionsView.Indicator = True
      Preview.AutoHeight = False
      object grdPlacila_tvPLACILO_AI: TcxGridDBColumn
        Caption = 'Pla'#269'ilo ID'
        DataBinding.FieldName = 'PLACILO_AI'
        Options.Editing = False
        Width = 66
      end
      object grdPlacila_tvStats_opis: TcxGridDBColumn
        Caption = 'Status Avansa'
        DataBinding.FieldName = 'Stats_opis'
        Options.Editing = False
      end
      object grdPlacila_tvNAV_SEND: TcxGridDBColumn
        Caption = 'Po'#353'lji v NAV'
        DataBinding.FieldName = 'NAV_SEND'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taRightJustify
        Properties.DisplayChecked = '1'
        Properties.DisplayUnchecked = '0'
        Properties.ImmediatePost = True
        Properties.ValueChecked = 1
        Properties.ValueUnchecked = 0
        Properties.OnEditValueChanged = grdPlacila_tvNAV_SENDPropertiesEditValueChanged
        Width = 78
      end
      object grdPlacila_tvNAV_STATUS_DESC: TcxGridDBColumn
        Caption = 'Status NAV'
        DataBinding.FieldName = 'NAV_STATUS_DESC'
        Options.Editing = False
        Width = 129
      end
      object grdPlacila_tvNAV_STATUS: TcxGridDBColumn
        DataBinding.FieldName = 'NAV_STATUS'
        Visible = False
      end
      object grdPlacila_tvPLACNIK: TcxGridDBColumn
        DataBinding.FieldName = 'PLACNIK'
        Options.Editing = False
      end
      object grdPlacila_tvSKLIC: TcxGridDBColumn
        DataBinding.FieldName = 'SKLIC'
        Options.Editing = False
        Width = 127
      end
      object grdPlacila_tvSKLIC2: TcxGridDBColumn
        Caption = 'Sklic 2'
        DataBinding.FieldName = 'SKLIC2'
        Width = 127
      end
      object grdPlacila_tvZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK'
        Options.Editing = False
      end
      object grdPlacila_tvOZNAKA: TcxGridDBColumn
        DataBinding.FieldName = 'OZNAKA'
        Options.Editing = False
        Width = 33
        IsCaptionAssigned = True
      end
      object grdPlacila_tvPARTNER_ID: TcxGridDBColumn
        Caption = 'Partner ID'
        DataBinding.FieldName = 'PARTNER_ID'
        Width = 68
      end
      object grdPlacila_tvPARTNER_DESCR: TcxGridDBColumn
        Caption = 'Naziv partnerja'
        DataBinding.FieldName = 'PARTNER_DESCR'
        Width = 197
      end
      object grdPlacila_tvKNJ_KUPEC: TcxGridDBColumn
        Caption = 'Knj. kupec'
        DataBinding.FieldName = 'KNJ_KUPEC'
        Width = 91
      end
      object grdPlacila_tvREZERVACIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'REZERVACIJA_ID'
        Options.Editing = False
      end
      object grdPlacila_tvMICEGL_AI: TcxGridDBColumn
        Caption = 'Dogodek'
        DataBinding.FieldName = 'MICEGL_AI'
      end
      object grdPlacila_tvDATUM_UPDATE: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_UPDATE'
        Options.Editing = False
        Width = 131
      end
      object grdPlacila_tvDATUM_PLACILA: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_PLACILA'
        Options.Editing = False
        Width = 85
      end
      object grdPlacila_tvOPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        Options.Editing = False
      end
      object grdPlacila_tvBESEDILO: TcxGridDBColumn
        DataBinding.FieldName = 'BESEDILO'
        Options.Editing = False
      end
      object grdPlacila_tvBANKA: TcxGridDBColumn
        DataBinding.FieldName = 'BANKA'
        Options.Editing = False
        Width = 66
      end
      object grdPlacila_tvPARTIJA: TcxGridDBColumn
        DataBinding.FieldName = 'PARTIJA'
        Options.Editing = False
        Width = 44
      end
      object grdPlacila_tvTRRACUN: TcxGridDBColumn
        DataBinding.FieldName = 'TRRACUN'
        Options.Editing = False
      end
      object grdPlacila_tvNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
        Options.Editing = False
      end
      object grdPlacila_tvVALUTA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'VALUTA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdPlacila_tvSTATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
        Visible = False
        Options.Editing = False
      end
      object grdPlacila_tvOSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdPlacila_tvOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
        Options.Editing = False
      end
      object grdPlacila_tvSTIZPISKA: TcxGridDBColumn
        DataBinding.FieldName = 'STIZPISKA'
        Options.Editing = False
        Width = 95
      end
      object grdPlacila_tvIBAN_PLACNIK: TcxGridDBColumn
        Caption = 'IBAN Pla'#269'nika'
        DataBinding.FieldName = 'IBAN_PLACNIK'
      end
      object grdPlacila_tvNAMEN: TcxGridDBColumn
        Caption = 'Namen'
        DataBinding.FieldName = 'NAMEN'
        Width = 254
      end
      object grdPlacila_tvKNJIG_SIFRA: TcxGridDBColumn
        Caption = 'Knjig. '#353'ifra'
        DataBinding.FieldName = 'KNJIG_SIFRA'
      end
    end
    object grdPlacila_lv: TcxGridLevel
      GridView = grdPlacila_tv
    end
  end
  object pnlOpomba: TPanel
    Left = 236
    Top = 300
    Width = 809
    Height = 93
    BevelInner = bvRaised
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    Visible = False
    OnExit = pnlOpombaExit
    DesignSize = (
      809
      93)
    object Label23: TLabel
      Left = 8
      Top = 8
      Width = 95
      Height = 13
      Caption = 'Vnesite opombo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnPotrdiCakanje: TButton
      Left = 645
      Top = 60
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 1
      OnClick = btnPotrdiCakanjeClick
    end
    object edOpomba: TEdit
      Left = 10
      Top = 26
      Width = 791
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnChange = edOpombaChange
      OnKeyDown = edOpombaKeyDown
    end
    object btnPrekliciCakanje: TButton
      Left = 726
      Top = 60
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 2
      OnClick = btnPrekliciCakanjeClick
    end
  end
  object sqlAvansi: TFDQuery
    OnCalcFields = sqlAvansiCalcFields
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'PLACILO_AI'
    SQL.Strings = (
      'SELECT 0 AS NAV_SEND, NAV_STATUS, '
      '    CASE NAV_STATUS'
      '      WHEN 1 THEN '#39'Za po'#353'iljanje'#39
      '      WHEN 5 THEN '#39'Poslano'#39
      '      WHEN 6 THEN '#39'Ro'#269'no poslano'#39
      '      WHEN 10 THEN '#39'Napaka'#39
      '     ELSE  '#39'Neposlan'#39
      
        '    END || CASE  WHEN (P.NAV_STATUS_DESC IS NULL OR P.NAV_STATUS' +
        '_DESC = '#39#39') THEN '#39#39' ELSE  '#39'-'#39' || P.NAV_STATUS_DESC END AS NAV_ST' +
        'ATUS_DESC,'
      '    P.PLACILO_AI,'
      '    P.TRRACUN,'
      '    P.BANKA,'
      '    P.PARTIJA,'
      '    P.PLACNIK,'
      '    P.SKLIC,'
      '    P.ZNESEK,'
      '    P.VALUTA_ID,'
      '    P.DATUM_PLACILA,'
      '    P.BESEDILO,'
      '    P.STATUS,'
      '    P.DATUM_UPDATE,'
      '    P.REZERVACIJA_ID,'
      '    P.OSEBA_ID,'
      '    P.OBRAT_ID,'
      '    P.STIZPISKA,'
      '    P.OPOMBA,'
      '    V.OZNAKA, '
      '    O.NAZIV,'
      '    P.PARTNER_ID,'
      '    R.NAZIV AS PARTNER_DESCR,'
      '    R.KNJ_KUPEC,'
      '    P.IBAN_PLACNIK,'
      '    P.NAMEN,'
      '    P.KNJIG_SIFRA,'
      '    P.MICEGL_AI,'
      '    P.SKLIC2'
      'FROM EUVOZPLACIL P'
      'LEFT OUTER JOIN VALUTA V ON P.VALUTA_ID = V.VALUTA_ID '
      'LEFT OUTER JOIN OSEBJE O ON P.OSEBA_ID = O.OSEBA_ID '
      'LEFT OUTER JOIN PARTNER R ON P.PARTNER_ID = R.PARTNER_ID'
      'WHERE 1 = 1')
    Left = 826
    Top = 49
    object sqlAvansiStats_opis: TStringField
      DisplayLabel = 'Status'
      DisplayWidth = 18
      FieldKind = fkCalculated
      FieldName = 'Stats_opis'
      ProviderFlags = []
      Calculated = True
    end
    object sqlAvansiPLACNIK: TStringField
      DisplayLabel = 'Pla'#269'nik'
      DisplayWidth = 35
      FieldName = 'PLACNIK'
      ProviderFlags = []
      Size = 175
    end
    object sqlAvansiSKLIC: TStringField
      DisplayLabel = 'Sklic'
      DisplayWidth = 22
      FieldName = 'SKLIC'
      ProviderFlags = []
      Size = 22
    end
    object sqlAvansiZNESEK: TFloatField
      DisplayLabel = 'Znesek'
      DisplayWidth = 10
      FieldName = 'ZNESEK'
      ProviderFlags = []
      DisplayFormat = '##,###,##0.00'
    end
    object sqlAvansiOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      ProviderFlags = []
      Size = 5
    end
    object sqlAvansiREZERVACIJA_ID: TFloatField
      DisplayLabel = 'Rezervacija'
      DisplayWidth = 10
      FieldName = 'REZERVACIJA_ID'
      ProviderFlags = []
    end
    object sqlAvansiDATUM_UPDATE: TDateTimeField
      DisplayLabel = 'Datum prenosa'
      DisplayWidth = 16
      FieldName = 'DATUM_UPDATE'
      ProviderFlags = []
    end
    object sqlAvansiDATUM_PLACILA: TDateTimeField
      DisplayLabel = 'Datum pla'#269'ila'
      DisplayWidth = 10
      FieldName = 'DATUM_PLACILA'
      ProviderFlags = []
    end
    object sqlAvansiOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 36
      FieldName = 'OPOMBA'
      ProviderFlags = []
      Size = 200
    end
    object sqlAvansiBESEDILO: TStringField
      DisplayLabel = 'Besedilo'
      DisplayWidth = 20
      FieldName = 'BESEDILO'
      ProviderFlags = []
      Size = 36
    end
    object sqlAvansiBANKA: TStringField
      DisplayLabel = 'Banka'
      DisplayWidth = 12
      FieldName = 'BANKA'
      ProviderFlags = []
      Size = 35
    end
    object sqlAvansiPARTIJA: TStringField
      DisplayLabel = 'Partija'
      DisplayWidth = 10
      FieldName = 'PARTIJA'
      ProviderFlags = []
      Size = 10
    end
    object sqlAvansiTRRACUN: TStringField
      DisplayLabel = 'TR ra'#269'un'
      DisplayWidth = 18
      FieldName = 'TRRACUN'
      ProviderFlags = []
      Size = 18
    end
    object sqlAvansiNAZIV: TStringField
      DisplayLabel = 'Prenesel'
      DisplayWidth = 15
      FieldName = 'NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object sqlAvansiVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlAvansiPLACILO_AI: TFloatField
      FieldName = 'PLACILO_AI'
      KeyFields = 'PLACILO_AI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlAvansiSTATUS: TFloatField
      FieldName = 'STATUS'
      ProviderFlags = []
      Visible = False
    end
    object sqlAvansiOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlAvansiOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      ProviderFlags = []
      Visible = False
    end
    object sqlAvansiSTIZPISKA: TStringField
      DisplayLabel = #352't. izpiska'
      DisplayWidth = 15
      FieldName = 'STIZPISKA'
      Origin = 'STIZPISKA'
      ProviderFlags = []
    end
    object sqlAvansiNAV_SEND: TFloatField
      FieldName = 'NAV_SEND'
      Origin = 'NAV_SEND'
      ProviderFlags = []
    end
    object sqlAvansiNAV_STATUS: TFloatField
      FieldName = 'NAV_STATUS'
      Origin = 'NAV_STATUS'
      ProviderFlags = []
    end
    object sqlAvansiNAV_STATUS_DESC: TStringField
      FieldName = 'NAV_STATUS_DESC'
      Origin = 'NAV_STATUS_DESC'
      ProviderFlags = []
      Size = 114
    end
    object sqlAvansiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
      Origin = 'PARTNER_ID'
      ProviderFlags = []
    end
    object sqlAvansiPARTNER_DESCR: TStringField
      FieldName = 'PARTNER_DESCR'
      Origin = 'PARTNER_DESCR'
      ProviderFlags = []
      Size = 80
    end
    object sqlAvansiKNJ_KUPEC: TStringField
      FieldName = 'KNJ_KUPEC'
      Origin = 'KNJ_KUPEC'
      ProviderFlags = []
      Size = 14
    end
    object sqlAvansiIBAN_PLACNIK: TStringField
      FieldName = 'IBAN_PLACNIK'
      Origin = 'IBAN_PLACNIK'
    end
    object sqlAvansiNAMEN: TStringField
      FieldName = 'NAMEN'
      Origin = 'NAMEN'
      Size = 200
    end
    object sqlAvansiKNJIG_SIFRA: TStringField
      FieldName = 'KNJIG_SIFRA'
      Origin = 'KNJIG_SIFRA'
      ProviderFlags = []
      Size = 15
    end
    object sqlAvansiMICEGL_AI: TFloatField
      FieldName = 'MICEGL_AI'
      Origin = 'MICEGL_AI'
    end
    object sqlAvansiSKLIC2: TStringField
      FieldName = 'SKLIC2'
      Origin = 'SKLIC2'
      Size = 40
    end
  end
  object dsAvansi: TwwDataSource
    DataSet = sqlAvansi
    Left = 892
    Top = 51
  end
  object sqlAv: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select PLACILO_AI, SKLIC, PLACNIK,ZNESEK, VALUTA_ID, DATUM_PLACI' +
        'LA, STIZPISKA, NAV_STATUS, BESEDILO, NAMEN, SKLIC2'
      'from EUVOZPLACIL'
      'where COALESCE(STATUS,0) = 0')
    Left = 964
    Top = 49
    object sqlAvPLACILO_AI: TFloatField
      FieldName = 'PLACILO_AI'
    end
    object sqlAvSKLIC: TStringField
      FieldName = 'SKLIC'
      Size = 22
    end
    object sqlAvPLACNIK: TStringField
      FieldName = 'PLACNIK'
      Size = 35
    end
    object sqlAvZNESEK: TFloatField
      FieldName = 'ZNESEK'
    end
    object sqlAvVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlAvDATUM_PLACILA: TDateTimeField
      FieldName = 'DATUM_PLACILA'
    end
    object sqlAvSTIZPISKA: TStringField
      FieldName = 'STIZPISKA'
      Origin = 'STIZPISKA'
    end
    object sqlAvNAV_STATUS: TFloatField
      FieldName = 'NAV_STATUS'
      Origin = 'NAV_STATUS'
    end
    object sqlAvBESEDILO: TStringField
      FieldName = 'BESEDILO'
      Origin = 'BESEDILO'
      Size = 36
    end
    object sqlAvNAMEN: TStringField
      FieldName = 'NAMEN'
      Origin = 'NAMEN'
      Size = 200
    end
    object sqlAvSKLIC2: TStringField
      FieldName = 'SKLIC2'
      Origin = 'SKLIC2'
      Size = 40
    end
  end
  object OpenPriloge: TOpenDialog
    DefaultExt = '*.xml'
    Filter = 'XML Datoteke (*.xml)|*.xml'
    Left = 748
    Top = 46
  end
  object pmMeni: TPopupMenu
    Images = frmStylesRcp.IkoneRcp
    Left = 1153
    Top = 417
    object pmMeniPocistiPartnerja: TMenuItem
      Caption = 'Po'#269'isti Partnerja'
      ImageIndex = 4
      OnClick = pmMeniPocistiPartnerjaClick
    end
  end
end
