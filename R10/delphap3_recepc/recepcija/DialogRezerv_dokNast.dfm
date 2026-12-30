object dlgRezerv_dokNast: TdlgRezerv_dokNast
  Left = 0
  Top = 0
  Caption = 'Nastavitev dokumentov, vzorcev in prilog'
  ClientHeight = 934
  ClientWidth = 1520
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlVrstaVzorca: TPanel
    Left = 0
    Top = 0
    Width = 1520
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    object Label14: TLabel
      Left = 14
      Top = 12
      Width = 80
      Height = 16
      Caption = 'Nastavitve za:'
      Color = 12477460
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object cbFilter: TComboBox
      Left = 100
      Top = 9
      Width = 261
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'cbFilter'
      OnChange = cbFilterChange
    end
  end
  object pnlNastavitve: TPanel
    Left = 0
    Top = 41
    Width = 1520
    Height = 858
    Align = alClient
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 0
      Top = 0
      Width = 1520
      Height = 858
      ActivePage = tsPE
      Align = alClient
      TabOrder = 0
      OnChange = PageControl1Change
      object tsPD: TTabSheet
        Caption = 'Predloge dokumentov'
        object pnlPDleft: TPanel
          Left = 0
          Top = 0
          Width = 721
          Height = 827
          Align = alClient
          TabOrder = 0
          object pnlPDLeftTop: TPanel
            Left = 1
            Top = 1
            Width = 719
            Height = 26
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            DesignSize = (
              719
              26)
            object btPDDodaj: TButton
              Left = 5
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Dodaj'
              ImageIndex = 0
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 0
              OnClick = btPDDodajClick
            end
            object btPDBrisi: TButton
              Left = 167
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Bri'#353'i'
              ImageIndex = 10
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 2
              OnClick = btPDBrisiClick
            end
            object cbPDPrikaziVse: TcxCheckBox
              Left = 630
              Top = 2
              Anchors = [akTop, akRight]
              Caption = 'Prika'#382'i vse'
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cbPDPrikaziVsePropertiesChange
              TabOrder = 3
            end
            object btPDKopiraj: TButton
              Left = 86
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Kopiraj'
              ImageIndex = 133
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 1
              OnClick = btPDKopirajClick
            end
          end
          object pnlPDLeftList: TPanel
            Left = 1
            Top = 27
            Width = 719
            Height = 799
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object grdPredlogeDok: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 709
              Height = 789
              Margins.Left = 5
              Margins.Top = 5
              Margins.Right = 5
              Margins.Bottom = 5
              Align = alClient
              TabOrder = 0
              OnExit = grdPredlogeDokExit
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeDok_tv: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = grdPredlogeDok_tvCustomDrawCell
                OnFocusedRecordChanged = grdPredlogeDok_tvFocusedRecordChanged
                DataController.DataSource = dmRezervDokumenti.dsNastPredlogeDokumentov
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnFiltering = False
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsData.DeletingConfirmation = False
                OptionsView.NoDataToDisplayInfoText = '<Nobena predloga dokumentov ne obstaja>'
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPredlogeDok_tvVRSTA_PREDLOGE: TcxGridDBColumn
                  DataBinding.FieldName = 'VRSTA_PREDLOGE'
                  Visible = False
                end
                object grdPredlogeDok_tvNAZIV: TcxGridDBColumn
                  Caption = 'Naziv predloge'
                  DataBinding.FieldName = 'NAZIV'
                  Width = 180
                end
                object grdPredlogeDok_tvTIP: TcxGridDBColumn
                  Caption = 'Tip predloge'
                  DataBinding.FieldName = 'TIP'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsTipPredlogeDokumentov
                  Width = 114
                end
                object grdPredlogeDok_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn
                  Caption = 'Jezik'
                  DataBinding.FieldName = 'JEZIKOVNA_SKUPINA'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsJS
                  Width = 95
                end
                object grdPredlogeDok_tvVELJA_OD: TcxGridDBColumn
                  Caption = 'Velja od'
                  DataBinding.FieldName = 'VELJA_OD'
                  Width = 90
                end
                object grdPredlogeDok_tvVELJA_DO: TcxGridDBColumn
                  Caption = 'Velja do'
                  DataBinding.FieldName = 'VELJA_DO'
                  Width = 90
                end
                object grdPredlogeDok_tvPOT_DOKUMENT: TcxGridDBColumn
                  DataBinding.FieldName = 'POT_DOKUMENT'
                  Visible = False
                end
                object grdPredlogeDok_tvV_UPORABI: TcxGridDBColumn
                  Caption = 'V uporabi'
                  DataBinding.FieldName = 'V_UPORABI'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.Alignment = taRightJustify
                  Properties.ValueChecked = '1'
                  Properties.ValueUnchecked = '2'
                  Width = 65
                end
                object grdPredlogeDok_tvSORT: TcxGridDBColumn
                  Caption = 'Sort'
                  DataBinding.FieldName = 'SORT'
                  Width = 39
                end
                object grdPredlogeDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn
                  Caption = 'ID'
                  DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
                  Options.Editing = False
                  Width = 45
                end
              end
              object grdPredlogeDok_lv: TcxGridLevel
                GridView = grdPredlogeDok_tv
              end
            end
          end
        end
        object PageControl2: TPageControl
          Left = 729
          Top = 0
          Width = 783
          Height = 827
          ActivePage = tsPDPredogled
          Align = alRight
          Anchors = [akLeft, akTop, akRight, akBottom]
          TabOrder = 1
          object tsPDHtml: TTabSheet
            Caption = 'HTML'
            object Panel1: TPanel
              Left = 0
              Top = 0
              Width = 775
              Height = 29
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object btPDHtmlLoad: TButton
                Left = 2
                Top = 2
                Width = 136
                Height = 25
                Caption = 'Nalo'#382'i iz datoteke'
                ImageIndex = 2
                ImageMargins.Left = 5
                Images = frmStylesRcp.IkoneRcp
                TabOrder = 0
                OnClick = btPDHtmlLoadClick
              end
            end
            object memPDHtml: TDBMemo
              AlignWithMargins = True
              Left = 3
              Top = 32
              Width = 769
              Height = 761
              Align = alClient
              DataField = 'VSEBINA'
              DataSource = dmRezervDokumenti.dsNastPredlogeDokumentov
              ScrollBars = ssBoth
              TabOrder = 1
              OnChange = memPDHtmlChange
              OnExit = memPDHtmlExit
            end
          end
          object tsPDPredogled: TTabSheet
            Caption = 'Predogled predloge'
            ImageIndex = 1
            OnShow = tsPDPredogledShow
            object HtmlViewer1: THtmlViewer
              Left = 0
              Top = 0
              Width = 775
              Height = 796
              BorderStyle = htFocused
              DefBackground = clWhite
              HistoryMaxCount = 0
              NoSelect = False
              PrintMarginBottom = 2.000000000000000000
              PrintMarginLeft = 2.000000000000000000
              PrintMarginRight = 2.000000000000000000
              PrintMarginTop = 2.000000000000000000
              PrintScale = 1.000000000000000000
              Text = ''
              OnImageRequest = HtmlViewer1ImageRequest
              Align = alClient
              TabOrder = 0
              Touch.InteractiveGestures = [igPan]
              Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
            end
          end
          object tsPDObrati: TTabSheet
            Caption = 'Obrati'
            ImageIndex = 2
            OnShow = tsPDObratiShow
            object grdPredlogeDokObrati: TcxGrid
              Left = 0
              Top = 35
              Width = 775
              Height = 761
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 0
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeDokObrati_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPredlogeDokObrati_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsSM
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPredlogeDokObrati_tvOBRAT_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'OBRAT_ID'
                  Visible = False
                end
                object grdPredlogeDokObrati_tvDESTINACIJA: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'DESTINACIJA'
                end
                object grdPredlogeDokObrati_tvOBRAT: TcxGridDBColumn
                  Caption = 'Obrat'
                  DataBinding.FieldName = 'OBRAT'
                end
              end
              object grdPredlogeDokObrati_lv: TcxGridLevel
                GridView = grdPredlogeDokObrati_tv
              end
            end
            object Panel6: TPanel
              Left = 0
              Top = 0
              Width = 775
              Height = 35
              Align = alTop
              TabOrder = 1
              object btPDObratiPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPDObratiPocistiClick
              end
              object btPDObratiIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPDObratiIzberiVseClick
              end
            end
          end
          object tsPDDest: TTabSheet
            Caption = 'Destinacije'
            ImageIndex = 3
            object Panel8: TPanel
              Left = 0
              Top = 0
              Width = 775
              Height = 35
              Align = alTop
              TabOrder = 0
              object btPDDestPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPDDestPocistiClick
              end
              object btPDDestIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPDDestIzberiVseClick
              end
            end
            object grdPredlogeDokDest: TcxGrid
              Left = 0
              Top = 35
              Width = 775
              Height = 761
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 1
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeDokDest_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPredlogeDokDest_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsDestinacije
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPredlogeDokDest_tvFIRMA: TcxGridDBColumn
                  DataBinding.FieldName = 'FIRMA'
                  Visible = False
                end
                object grdPredlogeDokDest_tvNAZIV: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'NAZIV'
                end
                object grdPredlogeDokDest_tvDESTINACIJA_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'DESTINACIJA_ID'
                  Visible = False
                end
              end
              object grdPredlogeDokDest_lv: TcxGridLevel
                GridView = grdPredlogeDokDest_tv
              end
            end
          end
        end
        object cxSplitter3: TcxSplitter
          Left = 721
          Top = 0
          Width = 8
          Height = 827
          Cursor = crHandPoint
          ParentCustomHint = False
          HotZoneClassName = 'TcxSimpleStyle'
          AlignSplitter = salRight
          Control = PageControl2
          Color = clGradientActiveCaption
          ShowHint = True
          ParentColor = False
          ParentShowHint = False
        end
      end
      object tsPE: TTabSheet
        Caption = 'Predloge E-po'#353'te'
        ImageIndex = 1
        object pnlPELeft: TPanel
          Left = 0
          Top = 0
          Width = 900
          Height = 827
          Align = alClient
          TabOrder = 0
          object pnlPELeftTop: TPanel
            Left = 1
            Top = 1
            Width = 898
            Height = 26
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            DesignSize = (
              898
              26)
            object btPEDodaj: TButton
              Left = 5
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Dodaj'
              ImageIndex = 0
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 0
              OnClick = btPEDodajClick
            end
            object btPEBrisi: TButton
              Left = 167
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Bri'#353'i'
              ImageIndex = 10
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 2
              OnClick = btPEBrisiClick
            end
            object cbPEPrikaziVse: TcxCheckBox
              Left = 809
              Top = 2
              Anchors = [akTop, akRight]
              Caption = 'Prika'#382'i vse'
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cbPEPrikaziVsePropertiesChange
              TabOrder = 3
            end
            object btPEKopiraj: TButton
              Left = 86
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Kopiraj'
              ImageIndex = 133
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 1
              OnClick = btPEKopirajClick
            end
          end
          object pnlPELeftList: TPanel
            Left = 1
            Top = 27
            Width = 898
            Height = 799
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object grdPredlogeEposte: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 888
              Height = 789
              Margins.Left = 5
              Margins.Top = 5
              Margins.Right = 5
              Margins.Bottom = 5
              Align = alClient
              TabOrder = 0
              OnExit = grdPredlogeEposteExit
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeEposte_tv: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = grdPredlogeDok_tvCustomDrawCell
                OnFocusedRecordChanged = grdPredlogeEposte_tvFocusedRecordChanged
                DataController.DataSource = dmRezervDokumenti.dsNastPredlogeEmailov
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                FilterRow.ApplyChanges = fracImmediately
                OptionsCustomize.ColumnFiltering = False
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsData.DeletingConfirmation = False
                OptionsView.NoDataToDisplayInfoText = '<Nobena predloga E-po'#353'te ne obstaja>'
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                object grdPredlogeEposte_tvVRSTA_PREDLOGE: TcxGridDBColumn
                  DataBinding.FieldName = 'VRSTA_PREDLOGE'
                  Visible = False
                end
                object grdPredlogeEposte_tvNAZIV: TcxGridDBColumn
                  Caption = 'Naziv predloge'
                  DataBinding.FieldName = 'NAZIV'
                  Width = 180
                end
                object grdPredlogeEposte_tvTIP: TcxGridDBColumn
                  Caption = 'Tip po'#353'iljanja'
                  DataBinding.FieldName = 'TIP'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsTipPosiljanja
                  Width = 87
                end
                object grdPredlogeEposte_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn
                  Caption = 'Jezik'
                  DataBinding.FieldName = 'JEZIKOVNA_SKUPINA'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsJS
                  Width = 96
                end
                object grdPredlogeEposte_tvVELJA_OD: TcxGridDBColumn
                  Caption = 'Velja od'
                  DataBinding.FieldName = 'VELJA_OD'
                  Width = 90
                end
                object grdPredlogeEposte_tvVELJA_DO: TcxGridDBColumn
                  Caption = 'Velja do'
                  DataBinding.FieldName = 'VELJA_DO'
                  Width = 90
                end
                object grdPredlogeEposte_tvV_UPORABI: TcxGridDBColumn
                  Caption = 'V uporabi'
                  DataBinding.FieldName = 'V_UPORABI'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.Alignment = taRightJustify
                  Properties.ValueChecked = '1'
                  Properties.ValueUnchecked = '2'
                  Width = 65
                end
                object grdPredlogeEposte_tvSUBJECT: TcxGridDBColumn
                  Caption = 'Zadeva'
                  DataBinding.FieldName = 'SUBJECT'
                  Width = 119
                end
                object grdPredlogeEposte_tvNASLOV_SENDER: TcxGridDBColumn
                  Caption = 'Po'#353'iljatelj'
                  DataBinding.FieldName = 'NASLOV_SENDER'
                  Width = 145
                end
                object grdPredlogeEposte_tvNASLOV_REPLYTO: TcxGridDBColumn
                  Caption = 'Naslov prejemnika odg.'
                  DataBinding.FieldName = 'NASLOV_REPLYTO'
                  Width = 145
                end
                object grdPredlogeEposte_tvSORT: TcxGridDBColumn
                  Caption = 'Sort'
                  DataBinding.FieldName = 'SORT'
                  Width = 37
                end
                object grdPredlogeEposte_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn
                  Caption = 'ID'
                  DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
                  Options.Editing = False
                end
              end
              object cxGridDBTableView2: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
              end
              object grdPredlogeEposte_lv: TcxGridLevel
                GridView = grdPredlogeEposte_tv
              end
            end
          end
        end
        object PageControl3: TPageControl
          Left = 908
          Top = 0
          Width = 604
          Height = 827
          ActivePage = tsPEPredogled
          Align = alRight
          TabOrder = 1
          object tsPEHtml: TTabSheet
            Caption = 'HTML'
            object Panel5: TPanel
              Left = 0
              Top = 0
              Width = 596
              Height = 29
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object btPEHtmlLoad: TButton
                Left = 2
                Top = 2
                Width = 136
                Height = 25
                Caption = 'Nalo'#382'i iz datoteke'
                ImageIndex = 2
                ImageMargins.Left = 5
                Images = frmStylesRcp.IkoneRcp
                TabOrder = 0
                OnClick = btPEHtmlLoadClick
              end
            end
            object memPEHtml: TDBMemo
              AlignWithMargins = True
              Left = 3
              Top = 32
              Width = 590
              Height = 761
              Align = alClient
              DataField = 'VSEBINA'
              DataSource = dmRezervDokumenti.dsNastPredlogeEmailov
              ScrollBars = ssBoth
              TabOrder = 1
              OnChange = memPEHtmlChange
            end
          end
          object tsPEPredogled: TTabSheet
            Caption = 'Predogled predloge'
            ImageIndex = 1
            OnShow = tsPEPredogledShow
            object HtmlViewer2: THtmlViewer
              Left = 0
              Top = 0
              Width = 596
              Height = 796
              BorderStyle = htFocused
              DefBackground = clWhite
              HistoryMaxCount = 0
              NoSelect = False
              PrintMarginBottom = 2.000000000000000000
              PrintMarginLeft = 2.000000000000000000
              PrintMarginRight = 2.000000000000000000
              PrintMarginTop = 2.000000000000000000
              PrintScale = 1.000000000000000000
              Text = ''
              OnImageRequest = HtmlViewer2ImageRequest
              Align = alClient
              TabOrder = 0
              Touch.InteractiveGestures = [igPan]
              Touch.InteractiveGestureOptions = [igoPanSingleFingerHorizontal, igoPanSingleFingerVertical, igoPanInertia]
            end
          end
          object tsPEEmailNaslovi: TTabSheet
            Caption = 'Email naslovi'
            ImageIndex = 4
            object pnlEmailNasloviPosiljatelj: TPanel
              Left = 0
              Top = 149
              Width = 596
              Height = 239
              Align = alTop
              Anchors = [akLeft, akTop, akRight, akBottom]
              BevelOuter = bvSpace
              BorderWidth = 1
              TabOrder = 0
              DesignSize = (
                596
                239)
              object pnlDatumVeljavnostiGlava: TPanel
                Left = 2
                Top = 2
                Width = 592
                Height = 22
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alTop
                BevelOuter = bvNone
                Color = 14342874
                ParentBackground = False
                TabOrder = 0
                object Label10: TLabel
                  Left = 6
                  Top = 3
                  Width = 157
                  Height = 16
                  Caption = 'Email naslov po'#353'iljatelja:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
              end
              object rbEmlSetSenderINI: TcxRadioButton
                Left = 11
                Top = 27
                Width = 122
                Height = 17
                Caption = 'INI nastavitev'
                Checked = True
                TabOrder = 1
                TabStop = True
                OnClick = rbEmlSetSenderINIClick
              end
              object rbEmlSetSenderCustom: TcxRadioButton
                Left = 139
                Top = 27
                Width = 125
                Height = 17
                Caption = 'Lastna nastavitev'
                TabOrder = 2
                OnClick = rbEmlSetSenderCustomClick
              end
              object grdEmlSenderINI: TcxGrid
                AlignWithMargins = True
                Left = 8
                Top = 44
                Width = 581
                Height = 189
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmlSenderINI_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = dsEmlSenderINI
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object grdEmlSenderINI_tvSort: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object grdEmlSenderINI_tvTipNastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmlSenderINI_tvIDnastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmlSenderINI_tvAktivno: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmlSenderINI_tvOpisNastavitve: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object grdEmlSenderINI_tvTrenutniPodatek: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    MinWidth = 289
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 289
                  end
                end
                object cxGridDBTableView4: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                end
                object grdEmlSenderINI_lv: TcxGridLevel
                  GridView = grdEmlSenderINI_tv
                end
              end
              object grdEmailSenderCustom: TcxGrid
                AlignWithMargins = True
                Left = 8
                Top = 44
                Width = 581
                Height = 189
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmailSenderCustom_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCustomDrawCell = grdEmailSenderCustom_tvCustomDrawCell
                  OnEditChanged = grdEmailSenderCustom_tvEditChanged
                  DataController.DataSource = dsEmlSenderCustom
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ShowEditButtons = gsebAlways
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object grdEmailSenderCustom_tvSort: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object grdEmailSenderCustom_tvAktivno: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    Properties.OnEditValueChanged = grdEmailSenderCustom_tvAktivnoPropertiesEditValueChanged
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmailSenderCustom_tvColumn1: TcxGridDBColumn
                    Caption = 'Premik'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxButtonEditProperties'
                    Properties.Buttons = <
                      item
                        Caption = 'Gor'
                        Default = True
                        ImageIndex = 78
                        Kind = bkGlyph
                      end
                      item
                        Caption = 'Dol'
                        ImageIndex = 77
                        Kind = bkGlyph
                      end>
                    Properties.Images = frmStylesRcp.IkoneRcp
                    Properties.OnButtonClick = grdEmailSenderCustom_tvColumn1PropertiesButtonClick
                    OnGetProperties = grdEmailSenderCustom_tvColumn1GetProperties
                    OnGetPropertiesForEdit = grdEmailSenderCustom_tvColumn1GetProperties
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmailSenderCustom_tvTipNastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSenderCustom_tvJeINI: TcxGridDBColumn
                    DataBinding.FieldName = 'JeINI'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSenderCustom_tvIDnastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSenderCustom_tvOpisNastavitve: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object grdEmailSenderCustom_tvTrenutniPodatek: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    Options.Editing = False
                    Width = 256
                  end
                end
                object cxGridDBTableView5: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                end
                object grdEmailSenderCustom_lv: TcxGridLevel
                  GridView = grdEmailSenderCustom_tv
                end
              end
            end
            object pnlEmailNasloviReplyTo: TPanel
              Left = 0
              Top = 388
              Width = 596
              Height = 256
              Align = alClient
              BevelOuter = bvSpace
              TabOrder = 1
              DesignSize = (
                596
                256)
              object Panel10: TPanel
                Left = 1
                Top = 1
                Width = 594
                Height = 22
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alTop
                BevelOuter = bvNone
                Color = 14342874
                ParentBackground = False
                TabOrder = 0
                object Label11: TLabel
                  Left = 6
                  Top = 3
                  Width = 138
                  Height = 16
                  Caption = 'Email naslov ReplyTo:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
              end
              object rbEmlSetReplyToINI: TcxRadioButton
                Left = 11
                Top = 26
                Width = 122
                Height = 17
                Caption = 'INI nastavitev'
                Checked = True
                TabOrder = 1
                TabStop = True
                OnClick = rbEmlSetReplyToINIClick
              end
              object rbEmlSetReplyToCustom: TcxRadioButton
                Left = 139
                Top = 26
                Width = 125
                Height = 17
                Caption = 'Lastna nastavitev'
                TabOrder = 2
                OnClick = rbEmlSetReplyToCustomClick
              end
              object grdEmlReplyToINI: TcxGrid
                AlignWithMargins = True
                Left = 8
                Top = 44
                Width = 581
                Height = 204
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmlReplyToINI_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = dsEmlReplyToINI
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object grdEmlReplyToINI_tvZap: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object grdEmlReplyToINI_tvTipNastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmlReplyToINI_tvIDnastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmlReplyToINI_tvAktivno: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmlReplyToINI_tvOpisNastavitve: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object grdEmlReplyToINI_tvTrenutniPodatek: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    MinWidth = 289
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 289
                  end
                end
                object cxGridDBTableView6: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                end
                object grdEmlReplyToINI_lv: TcxGridLevel
                  GridView = grdEmlReplyToINI_tv
                end
              end
              object grdEmailReplyToCustom: TcxGrid
                AlignWithMargins = True
                Left = 8
                Top = 44
                Width = 581
                Height = 204
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmailReplyToCustom_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCustomDrawCell = grdEmailSenderCustom_tvCustomDrawCell
                  OnEditChanged = grdEmailReplyToCustom_tvEditChanged
                  DataController.DataSource = dsEmlReplyToCustom
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ShowEditButtons = gsebAlways
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object grdEmailReplyToCustom_tvSort: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object grdEmailReplyToCustom_tvAktivno: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    Properties.OnEditValueChanged = grdEmailSenderCustom_tvAktivnoPropertiesEditValueChanged
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object cxGridDBColumn9: TcxGridDBColumn
                    Caption = 'Premik'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxButtonEditProperties'
                    Properties.Buttons = <
                      item
                        Caption = 'Gor'
                        Default = True
                        ImageIndex = 78
                        Kind = bkGlyph
                      end
                      item
                        Caption = 'Dol'
                        ImageIndex = 77
                        Kind = bkGlyph
                      end>
                    Properties.Images = frmStylesRcp.IkoneRcp
                    Properties.OnButtonClick = cxGridDBColumn9PropertiesButtonClick
                    OnGetProperties = grdEmailSenderCustom_tvColumn1GetProperties
                    OnGetPropertiesForEdit = grdEmailSenderCustom_tvColumn1GetProperties
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmailReplyToCustom_tvTipNastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailReplyToCustom_tvJeINI: TcxGridDBColumn
                    DataBinding.FieldName = 'JeINI'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailReplyToCustom_tvIDnastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailReplyToCustom_tvOpisNastavitve: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object grdEmailReplyToCustom_tvTrenutniPodatek: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    Options.Editing = False
                    Width = 256
                  end
                end
                object cxGridDBTableView7: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                end
                object grdEmailReplyToCustom_lv: TcxGridLevel
                  GridView = grdEmailReplyToCustom_tv
                end
              end
            end
            object pnlEmailNasloviPrejemnik: TPanel
              Left = 0
              Top = 0
              Width = 596
              Height = 149
              Align = alTop
              BevelOuter = bvSpace
              BorderWidth = 1
              TabOrder = 2
              DesignSize = (
                596
                149)
              object Panel12: TPanel
                Left = 2
                Top = 2
                Width = 592
                Height = 22
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alTop
                BevelOuter = bvNone
                Color = 14342874
                ParentBackground = False
                TabOrder = 0
                object Label13: TLabel
                  Left = 6
                  Top = 3
                  Width = 150
                  Height = 16
                  Caption = 'Email naslov prejemnik:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
              end
              object rbEmlSetRecRez: TcxRadioButton
                Left = 12
                Top = 31
                Width = 338
                Height = 17
                Caption = 'Prejemnik je Email naslov na rezervaciji/MICE dogodku'
                Checked = True
                TabOrder = 1
                TabStop = True
                OnClick = rbEmlSetRecRezClick
              end
              object rbEmlSetRecCustom: TcxRadioButton
                Left = 12
                Top = 54
                Width = 125
                Height = 17
                Caption = 'Lastni prejemniki'
                TabOrder = 2
                OnClick = rbEmlSetRecCustomClick
              end
              object btnEmlSetRecAdd: TButton
                AlignWithMargins = True
                Left = 557
                Top = 48
                Width = 32
                Height = 25
                Margins.Left = 1
                Margins.Top = 1
                Margins.Right = 1
                Margins.Bottom = 1
                Anchors = [akRight, akBottom]
                ImageIndex = 5
                ImageMargins.Left = 5
                Images = frmROpombe.ilNaborIkon
                TabOrder = 3
                OnClick = btnEmlSetRecAddClick
              end
              object edtEmlSetRec: TEdit
                Left = 271
                Top = 48
                Width = 282
                Height = 24
                Anchors = [akLeft, akTop, akRight, akBottom]
                TabOrder = 4
              end
              object edtEmlSetRecList: TdxTokenEdit
                Left = 28
                Top = 73
                Hint = 'Prejemniki'
                Anchors = [akLeft, akTop, akRight]
                AutoSize = False
                ParentFont = False
                ParentShowHint = False
                Properties.Tokens = <
                  item
                    DisplayText = #382#382#382
                    Text = 'Token0'
                  end
                  item
                    DisplayText = 'aaa'
                    Text = 'Token1'
                  end>
                ShowHint = True
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -13
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.LookAndFeel.NativeStyle = False
                Style.IsFontAssigned = True
                StyleDisabled.LookAndFeel.NativeStyle = False
                StyleFocused.Color = clWindow
                StyleFocused.LookAndFeel.NativeStyle = False
                StyleHot.LookAndFeel.NativeStyle = False
                StyleReadOnly.LookAndFeel.NativeStyle = False
                TabOrder = 5
                OnExit = edtEmlSetRecListExit
                Height = 45
                Width = 561
              end
              object rbEmlSetRecEmpty: TcxRadioButton
                Left = 12
                Top = 124
                Width = 125
                Height = 17
                Caption = 'Brez prejemnika'
                TabOrder = 6
                OnClick = rbEmlSetRecEmptyClick
              end
            end
            object pnlEmailNasloviSkp: TPanel
              Left = 0
              Top = 644
              Width = 596
              Height = 152
              Align = alBottom
              TabOrder = 3
              DesignSize = (
                596
                152)
              object Panel13: TPanel
                Left = 1
                Top = 1
                Width = 594
                Height = 22
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alTop
                BevelOuter = bvNone
                Color = 14342874
                ParentBackground = False
                TabOrder = 0
                object Label15: TLabel
                  Left = 6
                  Top = 3
                  Width = 233
                  Height = 16
                  Caption = 'Email naslov Prejemnik skrite kopije:'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  Transparent = True
                end
              end
              object rbEmlSetSkpCustom: TcxRadioButton
                Left = 143
                Top = 26
                Width = 125
                Height = 17
                Caption = 'Lastna nastavitev'
                TabOrder = 1
                OnClick = rbEmlSetSkpCustomClick
              end
              object rbEmlSetSkpINI: TcxRadioButton
                Left = 15
                Top = 26
                Width = 122
                Height = 17
                Caption = 'INI nastavitev'
                Checked = True
                TabOrder = 2
                TabStop = True
                OnClick = rbEmlSetSkpINIClick
              end
              object grdEmlSkpINI: TcxGrid
                AlignWithMargins = True
                Left = 4
                Top = 44
                Width = 585
                Height = 101
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmlSkpINI_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.DataSource = dsEmlSkpINI
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsData.Editing = False
                  OptionsData.Inserting = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object cxGridDBColumn7: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object cxGridDBColumn8: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxGridDBColumn10: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object cxGridDBColumn11: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object cxGridDBColumn12: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object cxGridDBColumn13: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    MinWidth = 289
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 289
                  end
                end
                object grdEmlSkpINI_lv: TcxGridLevel
                  GridView = grdEmlSkpINI_tv
                end
              end
              object grdEmlSkpCustom: TcxGrid
                AlignWithMargins = True
                Left = 4
                Top = 44
                Width = 585
                Height = 101
                Margins.Left = 5
                Margins.Top = 5
                Margins.Right = 5
                Margins.Bottom = 5
                Anchors = [akLeft, akTop, akRight, akBottom]
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                OnExit = grdPredlogeEposteExit
                LookAndFeel.ScrollbarMode = sbmClassic
                object grdEmailSkpCustom_tv: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  OnCustomDrawCell = grdEmailSenderCustom_tvCustomDrawCell
                  OnEditChanged = grdEmailSkpCustom_tvEditChanged
                  DataController.DataSource = dsEmlSkpCustom
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                  OptionsBehavior.CellHints = True
                  OptionsCustomize.ColumnFiltering = False
                  OptionsCustomize.ColumnGrouping = False
                  OptionsCustomize.ColumnMoving = False
                  OptionsData.DeletingConfirmation = False
                  OptionsView.NoDataToDisplayInfoText = '<Nobena nastavitev ne obstaja>'
                  OptionsView.ShowEditButtons = gsebAlways
                  OptionsView.ColumnAutoWidth = True
                  OptionsView.GroupByBox = False
                  OptionsView.Indicator = True
                  Styles.Inactive = frmStylesRcp.styleCxGridSelection
                  object grdEmailSkpCustom_tvZap: TcxGridDBColumn
                    Caption = 'Zap'
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                    HeaderAlignmentHorz = taCenter
                    MinWidth = 30
                    Options.Editing = False
                    Options.HorzSizing = False
                    Width = 30
                  end
                  object grdEmailSkpCustom_tvAktivno: TcxGridDBColumn
                    DataBinding.FieldName = 'Aktivno'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxCheckBoxProperties'
                    Properties.ValueChecked = '1'
                    Properties.ValueUnchecked = '0'
                    Properties.OnEditValueChanged = grdEmailSenderCustom_tvAktivnoPropertiesEditValueChanged
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object cxGridDBColumn3: TcxGridDBColumn
                    Caption = 'Premik'
                    DataBinding.IsNullValueType = True
                    PropertiesClassName = 'TcxButtonEditProperties'
                    Properties.Buttons = <
                      item
                        Caption = 'Gor'
                        Default = True
                        ImageIndex = 78
                        Kind = bkGlyph
                      end
                      item
                        Caption = 'Dol'
                        ImageIndex = 77
                        Kind = bkGlyph
                      end>
                    Properties.Images = frmStylesRcp.IkoneRcp
                    Properties.OnButtonClick = cxGridDBColumn9PropertiesButtonClick
                    OnGetProperties = grdEmailSenderCustom_tvColumn1GetProperties
                    OnGetPropertiesForEdit = grdEmailSenderCustom_tvColumn1GetProperties
                    MinWidth = 50
                    Options.HorzSizing = False
                    Width = 50
                  end
                  object grdEmailSkpCustom_tvTipNastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'TipNastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSkpCustom_tvJeINI: TcxGridDBColumn
                    DataBinding.FieldName = 'JeINI'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSkpCustom_tvIDnastavitve: TcxGridDBColumn
                    DataBinding.FieldName = 'IDnastavitve'
                    DataBinding.IsNullValueType = True
                    Visible = False
                  end
                  object grdEmailSkpCustom_tvOpisNastavitve: TcxGridDBColumn
                    Caption = 'Nastavitev'
                    DataBinding.FieldName = 'OpisNastavitve'
                    DataBinding.IsNullValueType = True
                    MinWidth = 64
                    Options.Editing = False
                    Options.HorzSizing = False
                  end
                  object grdEmailSkpCustom_tvTrenutniPodatek: TcxGridDBColumn
                    Caption = 'Trenutni podatek'
                    DataBinding.FieldName = 'TrenutniPodatek'
                    DataBinding.IsNullValueType = True
                    Options.Editing = False
                    Width = 256
                  end
                  object grdEmailSkpCustom_tvSort: TcxGridDBColumn
                    DataBinding.FieldName = 'Sort'
                    DataBinding.IsNullValueType = True
                  end
                end
                object cxGridDBTableView8: TcxGridDBTableView
                  Navigator.Buttons.CustomButtons = <>
                  ScrollbarAnnotations.CustomAnnotations = <>
                  DataController.Summary.DefaultGroupSummaryItems = <>
                  DataController.Summary.FooterSummaryItems = <>
                  DataController.Summary.SummaryGroups = <>
                end
                object grdEmlSkpCustom_lv: TcxGridLevel
                  GridView = grdEmailSkpCustom_tv
                end
              end
              object chkKopijaPosiljatelju: TCheckBox
                Left = 384
                Top = 24
                Width = 209
                Height = 17
                Caption = 'Dodaj po'#353'iljatelja v skrito kopijo'
                TabOrder = 5
                OnClick = chkKopijaPosiljateljuClick
              end
            end
          end
          object tsPEObrati: TTabSheet
            Caption = 'Obrati'
            ImageIndex = 2
            OnShow = tsPEObratiShow
            object Panel7: TPanel
              Left = 0
              Top = 0
              Width = 596
              Height = 35
              Align = alTop
              TabOrder = 0
              object btPEObratiPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPEObratiPocistiClick
              end
              object btPEObratiIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPEObratiIzberiVseClick
              end
            end
            object grdPredlogeEposteObrat: TcxGrid
              Left = 0
              Top = 35
              Width = 596
              Height = 761
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 1
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeEposteObrati_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPredlogeEposteObrati_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsSM
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPredlogeEposteObrati_tvOBRAT_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'OBRAT_ID'
                  Visible = False
                end
                object grdPredlogeEposteObrati_tvDESTINACIJA: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'DESTINACIJA'
                  Width = 264
                end
                object grdPredlogeEposteObrati_tvOBRAT: TcxGridDBColumn
                  Caption = 'Obrat'
                  DataBinding.FieldName = 'OBRAT'
                end
              end
              object grdPredlogeEposteObrat_lv: TcxGridLevel
                GridView = grdPredlogeEposteObrati_tv
              end
            end
          end
          object tsPEDest: TTabSheet
            Caption = 'Destinacije'
            ImageIndex = 4
            object Panel11: TPanel
              Left = 0
              Top = 0
              Width = 596
              Height = 35
              Align = alTop
              TabOrder = 0
              object btPEDestPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPEDestPocistiClick
              end
              object btPEDestIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPEDestIzberiVseClick
              end
            end
            object grdPredlogeEposteDest: TcxGrid
              Left = 0
              Top = 35
              Width = 596
              Height = 761
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 1
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPredlogeEposteDest_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPredlogeEposteDest_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsDestinacije
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPredlogeEposteDest_tvFIRMA: TcxGridDBColumn
                  DataBinding.FieldName = 'FIRMA'
                  Visible = False
                end
                object grdPredlogeEposteDest_tvNAZIV: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'NAZIV'
                end
                object grdPredlogeEposteDest_tvDESTINACIJA_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'DESTINACIJA_ID'
                  Visible = False
                end
              end
              object grdPredlogeEposteDest_lv: TcxGridLevel
                GridView = grdPredlogeEposteDest_tv
              end
            end
          end
        end
        object cxSplitter1: TcxSplitter
          Left = 900
          Top = 0
          Width = 8
          Height = 827
          Cursor = crHandPoint
          ParentCustomHint = False
          HotZoneClassName = 'TcxSimpleStyle'
          AlignSplitter = salRight
          Control = PageControl3
          Color = clGradientActiveCaption
          ShowHint = True
          ParentColor = False
          ParentShowHint = False
        end
      end
      object tsPR: TTabSheet
        Caption = 'Priloge'
        ImageIndex = 2
        OnShow = tsPRShow
        DesignSize = (
          1512
          827)
        object pnlPRLeft: TPanel
          Left = 0
          Top = 0
          Width = 1025
          Height = 827
          Align = alClient
          TabOrder = 0
          object Panel3: TPanel
            Left = 1
            Top = 1
            Width = 1023
            Height = 26
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object btPRDodaj: TButton
              Left = 5
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Dodaj'
              ImageIndex = 0
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 0
              OnClick = btPRDodajClick
            end
            object btPRBrisi: TButton
              Left = 86
              Top = 1
              Width = 75
              Height = 25
              Caption = 'Bri'#353'i'
              ImageIndex = 10
              ImageMargins.Left = 5
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 1
              OnClick = btPRBrisiClick
            end
          end
          object Panel4: TPanel
            Left = 1
            Top = 27
            Width = 1023
            Height = 799
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object grdPriloge: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 5
              Width = 1013
              Height = 789
              Margins.Left = 5
              Margins.Top = 5
              Margins.Right = 5
              Margins.Bottom = 5
              Align = alClient
              TabOrder = 0
              OnExit = grdPrilogeExit
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPriloge_tv: TcxGridDBTableView
                OnDblClick = grdPriloge_tvDblClick
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnCustomDrawCell = grdPredlogeDok_tvCustomDrawCell
                OnFocusedRecordChanged = grdPriloge_tvFocusedRecordChanged
                DataController.DataSource = dmRezervDokumenti.dsNastPriloge
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsCustomize.ColumnFiltering = False
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsData.DeletingConfirmation = False
                OptionsView.NoDataToDisplayInfoText = '<Nobena priloga ne obstaja>'
                OptionsView.ShowEditButtons = gsebAlways
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                object grdPriloge_tvTIP: TcxGridDBColumn
                  Caption = 'Priloga za'
                  DataBinding.FieldName = 'TIP'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'TIP_ID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'TIP_NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsTipPriloge
                  Width = 90
                end
                object grdPriloge_tvPREDOGLED: TcxGridDBColumn
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Default = True
                      ImageIndex = 270
                      Kind = bkGlyph
                    end>
                  Properties.Images = frmStylesRcp.IkoneRcp
                  Properties.ViewStyle = vsButtonsOnly
                  Properties.OnButtonClick = grdPriloge_tvPREDOGLEDPropertiesButtonClick
                  HeaderHint = 'Predogled priloge'
                  Options.Moving = False
                  Width = 29
                  IsCaptionAssigned = True
                end
                object grdPriloge_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn
                  DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
                  Visible = False
                end
                object grdPriloge_tvVRSTA_PREDLOGE: TcxGridDBColumn
                  DataBinding.FieldName = 'VRSTA_PREDLOGE'
                  Visible = False
                end
                object grdPriloge_tvNAZIV: TcxGridDBColumn
                  Caption = 'Naziv priloge'
                  DataBinding.FieldName = 'NAZIV'
                  Width = 180
                end
                object grdPriloge_tvJEZIKOVNA_SKUPINA: TcxGridDBColumn
                  Caption = 'Jezik'
                  DataBinding.FieldName = 'JEZIKOVNA_SKUPINA'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.DropDownAutoSize = True
                  Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
                  Properties.ListColumns = <
                    item
                      FieldName = 'NAZIV'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dmRezervDokumenti.dsJS
                  Width = 130
                end
                object grdPriloge_tvVELJA_OD: TcxGridDBColumn
                  Caption = 'Velja od'
                  DataBinding.FieldName = 'VELJA_OD'
                  Width = 90
                end
                object grdPriloge_tvVELJA_DO: TcxGridDBColumn
                  Caption = 'Velja do'
                  DataBinding.FieldName = 'VELJA_DO'
                  Width = 90
                end
                object grdPriloge_tvV_UPORABI: TcxGridDBColumn
                  Caption = 'V uporabi'
                  DataBinding.FieldName = 'V_UPORABI'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.Alignment = taRightJustify
                  Properties.ValueChecked = '1'
                  Properties.ValueUnchecked = '2'
                  Width = 65
                end
                object grdPriloge_tvPOT_DOKUMENT: TcxGridDBColumn
                  Caption = 'Pot do priloge'
                  DataBinding.FieldName = 'POT_DOKUMENT'
                  Width = 719
                end
                object grdPriloge_tvSORT: TcxGridDBColumn
                  Caption = 'Sort'
                  DataBinding.FieldName = 'SORT'
                  Width = 39
                end
              end
              object cxGridDBTableView3: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
              end
              object grdPriloge_lv: TcxGridLevel
                GridView = grdPriloge_tv
              end
            end
          end
        end
        object cbPRPrikaziVse: TcxCheckBox
          Left = 854
          Top = 3
          Anchors = [akTop, akRight]
          Caption = 'Prika'#382'i vse'
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Properties.OnChange = cbPRPrikaziVsePropertiesChange
          TabOrder = 1
        end
        object PageControl4: TPageControl
          Left = 1025
          Top = 0
          Width = 487
          Height = 827
          ActivePage = tsPRDest
          Align = alRight
          TabOrder = 2
          object tsPRObrati: TTabSheet
            Caption = 'Obrati'
            object Panel9: TPanel
              Left = 0
              Top = 0
              Width = 479
              Height = 35
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object btPrilogeObratiPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPrilogeObratiPocistiClick
              end
              object btPrilogeObratiIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPrilogeObratiIzberiVseClick
              end
            end
            object grdPrilogeObrati: TcxGrid
              Left = 0
              Top = 35
              Width = 479
              Height = 761
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 1
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPrilogeObrati_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPrilogeObrati_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsSM
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPrilogeObrati_tvOBRAT_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'OBRAT_ID'
                  Visible = False
                end
                object grdPrilogeObrati_tvDESTINACIJA: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'DESTINACIJA'
                  Width = 203
                end
                object grdPrilogeObrati_tvOBRAT: TcxGridDBColumn
                  Caption = 'Obrat'
                  DataBinding.FieldName = 'OBRAT'
                  Width = 239
                end
              end
              object grdPrilogeObrati_lv: TcxGridLevel
                GridView = grdPrilogeObrati_tv
              end
            end
          end
          object tsPRDest: TTabSheet
            Caption = 'Destinacije'
            ImageIndex = 1
            object grdPrilogeDest: TcxGrid
              Left = 1
              Top = 35
              Width = 479
              Height = 761
              BevelInner = bvNone
              BevelOuter = bvNone
              TabOrder = 0
              OnEnter = grdPredlogeDokObratiEnter
              LookAndFeel.NativeStyle = False
              LookAndFeel.ScrollbarMode = sbmClassic
              object grdPrilogeDest_tv: TcxGridDBTableView
                OnMouseDown = grdPredlogeDokObrati_tvMouseDown
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                OnSelectionChanged = grdPrilogeDest_tvSelectionChanged
                DataController.DataModeController.SmartRefresh = True
                DataController.DataSource = dmRezervDokumenti.dsDestinacije
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                FilterRow.InfoText = 'Vnesite kriterije iskanja'
                FilterRow.Visible = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnGrouping = False
                OptionsCustomize.ColumnHidingOnGrouping = False
                OptionsCustomize.ColumnMoving = False
                OptionsCustomize.ColumnSorting = False
                OptionsData.Deleting = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsSelection.MultiSelect = True
                OptionsSelection.CheckBoxVisibility = [cbvDataRow]
                OptionsSelection.MultiSelectMode = msmPersistent
                OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
                OptionsView.GroupByBox = False
                Styles.Inactive = frmStylesRcp.styleCxGridSelection
                Styles.Selection = frmStylesRcp.styleCxGridSelection
                object grdPrilogeDest_tvFIRMA: TcxGridDBColumn
                  DataBinding.FieldName = 'FIRMA'
                  Visible = False
                end
                object grdPrilogeDest_tvNAZIV: TcxGridDBColumn
                  Caption = 'Destinacija'
                  DataBinding.FieldName = 'NAZIV'
                end
                object grdPrilogeDest_tvDESTINACIJA_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'DESTINACIJA_ID'
                  Visible = False
                end
              end
              object grdPrilogeDest_lv: TcxGridLevel
                GridView = grdPrilogeDest_tv
              end
            end
            object Panel2: TPanel
              Left = 0
              Top = 0
              Width = 479
              Height = 35
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object btPrilogeDestPocisti: TcxButton
                Left = 128
                Top = 4
                Width = 117
                Height = 25
                ParentCustomHint = False
                Caption = 'Po'#269'isti izbrano'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 381
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPrilogeDestPocistiClick
              end
              object btPrilogeDestIzberiVse: TcxButton
                Left = 2
                Top = 4
                Width = 120
                Height = 25
                ParentCustomHint = False
                Caption = 'Izberi vse'
                LookAndFeel.NativeStyle = True
                OptionsImage.ImageIndex = 380
                OptionsImage.Images = frmStylesRcp.IkoneRcp
                OptionsImage.Margin = 5
                ParentShowHint = False
                ShowHint = True
                TabOrder = 1
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                OnClick = btPrilogeDestIzberiVseClick
              end
            end
          end
        end
      end
      object tsNastavitve: TTabSheet
        Caption = 'Nastavitve'
        ImageIndex = 3
        object pnlSMTP: TPanel
          Left = 0
          Top = 0
          Width = 1512
          Height = 253
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label1: TLabel
            Left = 8
            Top = 8
            Width = 80
            Height = 16
            Caption = 'SMTP Server:'
          end
          object Label2: TLabel
            Left = 8
            Top = 30
            Width = 68
            Height = 16
            Caption = 'SMTP User:'
          end
          object Label3: TLabel
            Left = 8
            Top = 52
            Width = 65
            Height = 16
            Caption = 'SMTP Port:'
          end
          object Label4: TLabel
            Left = 8
            Top = 74
            Width = 78
            Height = 16
            Caption = 'SMTP AuthM:'
          end
          object Label5: TLabel
            Left = 8
            Top = 96
            Width = 89
            Height = 16
            Caption = 'SMTP Use SSL:'
          end
          object lblSMTPServer: TLabel
            Left = 103
            Top = 8
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSMTPUser: TLabel
            Left = 103
            Top = 30
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSMTPPort: TLabel
            Left = 103
            Top = 52
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSMTPAuthM: TLabel
            Left = 103
            Top = 74
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSMTPUseSSL: TLabel
            Left = 103
            Top = 96
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label6: TLabel
            Left = 8
            Top = 216
            Width = 222
            Height = 16
            Caption = 'Po'#353'lji testno sporo'#269'ilo na Email naslov:'
          end
          object Label7: TLabel
            Left = 8
            Top = 140
            Width = 91
            Height = 16
            Caption = 'Email encoding:'
          end
          object lblEmailEncoding: TLabel
            Left = 105
            Top = 140
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label8: TLabel
            Left = 8
            Top = 162
            Width = 139
            Height = 16
            Caption = 'Po'#353'lji kopijo po'#353'iljatelju:'
          end
          object lblSendCopyToSender: TLabel
            Left = 153
            Top = 162
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label9: TLabel
            Left = 8
            Top = 184
            Width = 166
            Height = 16
            Caption = 'Po'#353'lji skrito kopijo na naslov:'
          end
          object lblSendHiddenCopyToEmail: TLabel
            Left = 180
            Top = 184
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label12: TLabel
            Left = 8
            Top = 118
            Width = 111
            Height = 16
            Caption = 'SMTP SSL Version:'
          end
          object lblSMTPSSLVer: TLabel
            Left = 125
            Top = 118
            Width = 4
            Height = 16
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btPosljiTestMail: TButton
            Left = 511
            Top = 210
            Width = 82
            Height = 27
            Caption = 'Po'#353'lji'
            ImageIndex = 226
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 0
            OnClick = btPosljiTestMailClick
          end
          object edTestEmail: TEdit
            Left = 236
            Top = 212
            Width = 269
            Height = 24
            TabOrder = 1
          end
          object btOsveziIniParametre: TButton
            Left = 511
            Top = 4
            Width = 30
            Height = 27
            Hint = 'Osve'#382'i parametre'
            ImageIndex = 322
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = btOsveziIniParametreClick
          end
        end
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 899
    Width = 1520
    Height = 35
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    DesignSize = (
      1520
      35)
    object btClose: TButton
      Left = 1441
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight]
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 8
      TabOrder = 0
      OnClick = btCloseClick
    end
  end
  object OpenTextFileDialog1: TOpenTextFileDialog
    Filter = 'HTML|*.html'
    Title = 'Izbira datoteke s HTML vsebino'
    Left = 392
    Top = 9
  end
  object NetHTTPRequest1: TNetHTTPRequest
    Client = NetHTTPClient1
    Left = 668
    Top = 8
  end
  object NetHTTPClient1: TNetHTTPClient
    UserAgent = 'Embarcadero URI Client/1.0'
    Left = 572
    Top = 8
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Vse datoteke|*.*'
    Title = 'Izbira dokumenta priloge'
    Left = 488
    Top = 8
  end
  object dsEmlSenderINI: TDataSource
    DataSet = sqlEmlSenderINI
    Left = 320
    Top = 272
  end
  object memEmailNaslovi: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'TipNastavitve'
        DataType = ftSmallint
      end
      item
        Name = 'JeINI'
        DataType = ftSmallint
      end
      item
        Name = 'IDnastavitve'
        DataType = ftInteger
      end
      item
        Name = 'OpisNastavitve'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Aktivno'
        DataType = ftSmallint
      end
      item
        Name = 'Sort'
        DataType = ftInteger
      end
      item
        Name = 'TrenutniPodatek'
        DataType = ftString
        Size = 200
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvFmtDisplayDate]
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 516
    Top = 147
    Content = {
      414442531000000092030000FF00010001FF02FF0304001E0000006D0065006D
      0045006D00610069006C004E00610073006C006F007600690005000A00000054
      00610062006C0065000600000000000700000800000000000900320000000A00
      00FF0BFF0C04001A0000005400690070004E0061007300740061007600690074
      007600650005001A0000005400690070004E0061007300740061007600690074
      00760065000D00010000000F000E001000011100011200011300011400011500
      0116001A0000005400690070004E006100730074006100760069007400760065
      00FEFF0C04000A0000004A00650049004E00490005000A0000004A0065004900
      4E0049000D00020000000F000E00100001110001120001130001140001150001
      16000A0000004A00650049004E004900FEFF0C040018000000490044006E0061
      0073007400610076006900740076006500050018000000490044006E00610073
      0074006100760069007400760065000D00030000000F00170010000111000112
      0001130001140001150001160018000000490044006E00610073007400610076
      006900740076006500FEFF0C04001C0000004F007000690073004E0061007300
      740061007600690074007600650005001C0000004F007000690073004E006100
      730074006100760069007400760065000D00040000000F001800190032000000
      10000111000112000113000114000115000116001C0000004F00700069007300
      4E006100730074006100760069007400760065001A0032000000FEFF0C04000E
      00000041006B007400690076006E006F0005000E00000041006B007400690076
      006E006F000D00050000000F000E001000011100011200011300011400011500
      0116000E00000041006B007400690076006E006F00FEFF0C0400080000005300
      6F007200740005000800000053006F00720074000D00060000000F0017001000
      0111000112000113000114000115000116000800000053006F0072007400FEFF
      0C04001E0000005400720065006E00750074006E00690050006F006400610074
      0065006B0005001E0000005400720065006E00750074006E00690050006F0064
      006100740065006B000D00070000000F0018001900C800000010000111000112
      000113000114000115000116001E0000005400720065006E00750074006E0069
      0050006F0064006100740065006B001A00C8000000FEFEFF1BFEFF1CFEFF1DFE
      FEFEFF1EFEFF1F200007000000FF21FEFEFE0E004D0061006E00610067006500
      72001E0055007000640061007400650073005200650067006900730074007200
      790012005400610062006C0065004C006900730074000A005400610062006C00
      650008004E0061006D006500140053006F0075007200630065004E0061006D00
      65000A0054006100620049004400240045006E0066006F007200630065004300
      6F006E00730074007200610069006E00740073000C004C006F00630061006C00
      65001E004D0069006E0069006D0075006D004300610070006100630069007400
      7900180043006800650063006B004E006F0074004E0075006C006C0014004300
      6F006C0075006D006E004C006900730074000C0043006F006C0075006D006E00
      100053006F007500720063006500490044000E006400740049006E0074003100
      3600100044006100740061005400790070006500140053006500610072006300
      6800610062006C006500120041006C006C006F0077004E0075006C006C000800
      420061007300650014004F0041006C006C006F0077004E0075006C006C001200
      4F0049006E0055007000640061007400650010004F0049006E00570068006500
      720065001A004F0072006900670069006E0043006F006C004E0061006D006500
      0E006400740049006E0074003300320018006400740041006E00730069005300
      7400720069006E0067000800530069007A006500140053006F00750072006300
      6500530069007A0065001C0043006F006E00730074007200610069006E007400
      4C00690073007400100056006900650077004C006900730074000E0052006F00
      77004C006900730074001800520065006C006100740069006F006E004C006900
      730074001C0055007000640061007400650073004A006F00750072006E006100
      6C001200530061007600650050006F0069006E0074000E004300680061006E00
      670065007300}
    object memEmailNasloviTipNastavitve: TSmallintField
      DisplayWidth = 10
      FieldName = 'TipNastavitve'
    end
    object memEmailNasloviJeINI: TSmallintField
      DisplayWidth = 10
      FieldName = 'JeINI'
    end
    object memEmailNasloviIDnastavitve: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDnastavitve'
    end
    object memEmailNasloviOpisNastavitve: TStringField
      DisplayWidth = 38
      FieldName = 'OpisNastavitve'
      Size = 50
    end
    object memEmailNasloviAktivno: TSmallintField
      DisplayWidth = 10
      FieldName = 'Aktivno'
    end
    object memEmailNasloviSort: TIntegerField
      DisplayWidth = 10
      FieldName = 'Sort'
    end
    object memEmailNasloviTrenutniPodatek: TStringField
      DisplayWidth = 200
      FieldName = 'TrenutniPodatek'
      Size = 200
    end
  end
  object ConnLocal: TFDConnection
    Params.Strings = (
      'DriverID=SQLite'
      'DateTimeFormat=String')
    Connected = True
    LoginPrompt = False
    Left = 432
    Top = 148
  end
  object sqlEmlSenderINI: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 1 AND Aktivno = 1'
      'ORDER BY Sort')
    Left = 324
    Top = 216
  end
  object sqlEmlSenderCustom: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 2'
      'ORDER BY Sort')
    Left = 476
    Top = 212
  end
  object dsEmlSenderCustom: TDataSource
    DataSet = sqlEmlSenderCustom
    Left = 472
    Top = 276
  end
  object LocalDatasets: TFDLocalSQL
    Connection = ConnLocal
    Active = True
    DataSets = <
      item
        DataSet = memEmailNaslovi
      end>
    Left = 606
    Top = 146
  end
  object sqlLocalWork: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi')
    Left = 712
    Top = 152
  end
  object sqlEmlReplyToINI: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 3 AND Aktivno = 1'
      'ORDER BY Sort')
    Left = 628
    Top = 216
  end
  object dsEmlReplyToINI: TDataSource
    DataSet = sqlEmlReplyToINI
    Left = 632
    Top = 276
  end
  object sqlEmlReplyToCustom: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 4'
      'ORDER BY Sort')
    Left = 760
    Top = 216
  end
  object dsEmlReplyToCustom: TDataSource
    DataSet = sqlEmlReplyToCustom
    Left = 756
    Top = 276
  end
  object sqlEmlSkpINI: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 5 AND Aktivno = 1'
      'ORDER BY Sort')
    Left = 320
    Top = 376
  end
  object dsEmlSkpINI: TDataSource
    DataSet = sqlEmlSkpINI
    Left = 324
    Top = 436
  end
  object sqlEmlSkpCustom: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      'SELECT * FROM memEmailNaslovi '
      'WHERE TipNastavitve = 6'
      'ORDER BY Sort')
    Left = 476
    Top = 380
  end
  object dsEmlSkpCustom: TDataSource
    DataSet = sqlEmlSkpCustom
    Left = 472
    Top = 440
  end
  object cxEditRepository1: TcxEditRepository
    Left = 757
    Top = 423
    PixelsPerInch = 96
    object erPremikNoben: TcxEditRepositoryButtonItem
      Properties.Buttons = <
        item
          Default = True
          ImageIndex = 78
          Kind = bkGlyph
          Visible = False
        end
        item
          ImageIndex = 77
          Kind = bkGlyph
          Visible = False
        end>
      Properties.Images = frmStylesRcp.IkoneRcp
      Properties.ViewStyle = vsButtonsOnly
      Properties.OnButtonClick = erPremikObaPropertiesButtonClick
    end
    object erPremikOba: TcxEditRepositoryButtonItem
      Properties.Buttons = <
        item
          Default = True
          ImageIndex = 78
          Kind = bkGlyph
        end
        item
          ImageIndex = 77
          Kind = bkGlyph
        end>
      Properties.Images = frmStylesRcp.IkoneRcp
      Properties.ViewStyle = vsButtonsOnly
      Properties.OnButtonClick = erPremikObaPropertiesButtonClick
    end
    object erPremikBrezGor: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Default = True
          ImageIndex = 78
          Kind = bkGlyph
          Visible = False
        end
        item
          ImageIndex = 77
          Kind = bkGlyph
        end>
      Properties.Images = frmStylesRcp.IkoneRcp
      Properties.ViewStyle = vsButtonsOnly
      Properties.OnButtonClick = erPremikObaPropertiesButtonClick
    end
    object erPremikBrezDol: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Default = True
          ImageIndex = 78
          Kind = bkGlyph
        end
        item
          ImageIndex = 77
          Kind = bkGlyph
          Visible = False
        end>
      Properties.Images = frmStylesRcp.IkoneRcp
      Properties.ViewStyle = vsButtonsOnly
      Properties.OnButtonClick = erPremikObaPropertiesButtonClick
    end
  end
end
