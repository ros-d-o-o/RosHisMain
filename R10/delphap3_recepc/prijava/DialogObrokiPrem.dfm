object DlgObrokiPrem: TDlgObrokiPrem
  Left = 11
  Top = 38
  BorderIcons = [biSystemMenu]
  Caption = 'Obroki'
  ClientHeight = 624
  ClientWidth = 1137
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 16
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 0
    Width = 1137
    Height = 624
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 1133
    ExplicitHeight = 623
    object pnlButtons: TPanel
      Left = 0
      Top = 562
      Width = 1133
      Height = 39
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 0
      ExplicitTop = 561
      ExplicitWidth = 1129
      DesignSize = (
        1133
        39)
      object btnN_G: TBitBtn
        Left = 5
        Top = 6
        Width = 105
        Height = 27
        Hint = 'Izbira novega gosta preko seznama gostov'
        Anchors = [akLeft, akBottom]
        Caption = 'Dodaj gosta'
        ImageIndex = 0
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnN_GClick
      end
      object btnN_S: TBitBtn
        Left = 116
        Top = 6
        Width = 106
        Height = 27
        Hint = 'Izbira novega gosta preko seznama sob'
        Anchors = [akLeft, akBottom]
        Caption = 'Dodaj sobo'
        ImageIndex = 0
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnN_SClick
      end
      object btnExit: TBitBtn
        Left = 1040
        Top = 6
        Width = 89
        Height = 27
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Zapri'
        ImageIndex = 4
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        TabOrder = 2
        OnClick = btnExitClick
        ExplicitLeft = 1036
      end
    end
    object StatusBar: TStatusBar
      Left = 0
      Top = 601
      Width = 1133
      Height = 19
      Panels = <
        item
          Text = 'Obrat :'
          Width = 250
        end
        item
          Text = 'Receptor :'
          Width = 250
        end
        item
          Width = 50
        end>
      SizeGrip = False
      ExplicitTop = 600
      ExplicitWidth = 1129
    end
    object pnlFilter: TPanel
      Left = 0
      Top = 0
      Width = 1133
      Height = 64
      Align = alTop
      BevelEdges = [beLeft, beRight, beBottom]
      BevelOuter = bvNone
      TabOrder = 2
      ExplicitWidth = 1129
      object Label2: TLabel
        Left = 832
        Top = 10
        Width = 282
        Height = 32
        Caption = 'Bele'#382'i spremembe obrokov k dodatnim storitvam brez obvestila'
        WordWrap = True
      end
      object rgPodatkiZa: TcxRadioGroup
        Left = 5
        Top = 4
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Caption = ' Prika'#382'i podatke za:  '
        Properties.Columns = 3
        Properties.DefaultValue = '0'
        Properties.Items = <
          item
            Caption = 'Izbrano prijavo'
            Value = '0'
          end
          item
            Caption = 'Celo sobo'
            Value = '1'
          end
          item
            Caption = 'Celo skupino'
            Value = '2'
          end>
        Properties.OnEditValueChanged = rgPodatkiZaPropertiesEditValueChanged
        ItemIndex = 0
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.Shadow = False
        Style.TransparentBorder = True
        TabOrder = 0
        Height = 58
        Width = 388
      end
      object pnlFilterInfo: TPanel
        Left = 396
        Top = 10
        Width = 393
        Height = 55
        BevelEdges = [beLeft, beRight, beBottom]
        BevelOuter = bvNone
        TabOrder = 1
        object lblGostInfo: TLabel
          Left = 5
          Top = 2
          Width = 66
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Gost:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblBivaOd: TLabel
          Left = 162
          Top = 32
          Width = 46
          Height = 16
          Caption = 'Biva od:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblBivaDo: TLabel
          Left = 294
          Top = 32
          Width = 19
          Height = 16
          Caption = 'do:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblStSobe: TLabel
          Left = 37
          Top = 32
          Width = 34
          Height = 16
          Caption = 'Soba:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edGostInfo: TEdit
          Left = 77
          Top = 0
          Width = 316
          Height = 24
          CharCase = ecUpperCase
          Enabled = False
          TabOrder = 0
          Text = 'EDGOSTINFO'
        end
        object edBivaOd: TEdit
          Left = 214
          Top = 28
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'edBivaOd'
        end
        object edBivaDo: TEdit
          Left = 319
          Top = 28
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 2
          Text = 'edBivaDo'
        end
        object edStSobe: TEdit
          Left = 77
          Top = 28
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 3
          Text = 'edStSobe'
        end
      end
      object chlKnjDSbrezObvestila: TCheckBox
        Left = 811
        Top = 3
        Width = 20
        Height = 33
        TabOrder = 2
        WordWrap = True
      end
    end
    object pnlData: TPanel
      Left = 0
      Top = 64
      Width = 1133
      Height = 498
      Align = alClient
      TabOrder = 3
      ExplicitWidth = 1129
      ExplicitHeight = 497
      object pnlDodatneStoritve: TPanel
        Left = 803
        Top = 1
        Width = 329
        Height = 496
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitLeft = 799
        ExplicitHeight = 495
        DesignSize = (
          329
          496)
        object Label1: TLabel
          Left = 6
          Top = 6
          Width = 147
          Height = 16
          Caption = 'Dodatne storitve obrokov:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object wwDBGrid1: TwwDBGrid
          Left = 6
          Top = 28
          Width = 320
          Height = 463
          Selected.Strings = (
            'STORITEV_ID'#9'7'#9'Storitev'
            'NAZIV'#9'30'#9'Naziv'
            'DAT_ZAC'#9'9'#9'Datum'
            'KOLICINA'#9'7'#9'Koli'#269'ina'
            'Cena'#9'10'#9'Cena'
            'Znesek'#9'11'#9'Znesek'
            'OZNAKA'#9'5'#9'Valuta'
            'OBRACUN'#9'14'#9'Na'#269'in obra'#269'una'
            'OBLIKA'#9'10'#9'Oblika'
            'Obrat'#9'20'#9'Obrat'
            'Oseba'#9'20'#9'Oseba'
            'Placilo'#9'20'#9'Pla'#269'ano')
          IniAttributes.Delimiter = ';;'
          IniAttributes.UnicodeIniFile = False
          TitleColor = clBtnFace
          FixedCols = 0
          ShowHorzScrollBar = True
          Anchors = [akLeft, akTop, akRight, akBottom]
          BorderStyle = bsNone
          DataSource = dsStor_obr
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgWordWrap]
          TabOrder = 0
          TitleAlignment = taLeftJustify
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -13
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          TitleLines = 1
          TitleButtons = False
          ExplicitHeight = 462
        end
      end
      object pnlObroki: TPanel
        Left = 1
        Top = 1
        Width = 794
        Height = 496
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        ExplicitWidth = 790
        ExplicitHeight = 495
        object pnlObrokiGrid: TPanel
          Left = 0
          Top = 137
          Width = 794
          Height = 191
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          ExplicitWidth = 790
          ExplicitHeight = 190
          object grdObroki: TcxGrid
            AlignWithMargins = True
            Left = 3
            Top = 35
            Width = 788
            Height = 153
            Align = alClient
            BorderStyle = cxcbsNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = grdObrokiExit
            LookAndFeel.NativeStyle = True
            LookAndFeel.ScrollbarMode = sbmClassic
            ExplicitWidth = 784
            ExplicitHeight = 152
            object grdObroki_tv: TcxGridDBTableView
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
              OnCellClick = grdObroki_tvCellClick
              OnCustomDrawCell = grdObroki_tvCustomDrawCell
              OnEditing = grdObroki_tvEditing
              OnFocusedRecordChanged = grdObroki_tvFocusedRecordChanged
              OnInitEdit = grdObroki_tvInitEdit
              DataController.DataSource = dsObroki
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              Filtering.MRUItemsList = False
              Filtering.ColumnMRUItemsList = False
              FilterRow.InfoText = 'Vnestite kriterije iskanja'
              FilterRow.ApplyChanges = fracImmediately
              OptionsBehavior.CellHints = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnMoving = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.InvertSelect = False
              OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
              OptionsView.GroupByBox = False
              OptionsView.GroupFooters = gfVisibleWhenExpanded
              OptionsView.Indicator = True
              Preview.AutoHeight = False
              object grdObroki_tvDATUM: TcxGridDBColumn
                Caption = 'Datum'
                DataBinding.FieldName = 'DATUM'
                Options.Editing = False
                Width = 107
              end
              object grdObroki_tvZ: TcxGridDBColumn
                Caption = 'Zajtrk'
                DataBinding.FieldName = 'Z'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.AllowGrayed = True
                Properties.DisplayGrayed = 'Null'
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                OnGetProperties = grdObroki_tvZGetProperties
                Width = 52
              end
              object grdObroki_tvCNT_Z: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'CNT_Z'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                Width = 40
              end
              object grdObroki_tvK: TcxGridDBColumn
                Caption = 'Kosilo'
                DataBinding.FieldName = 'K'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.DisplayGrayed = 'Null'
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                OnGetProperties = grdObroki_tvKGetProperties
                Width = 52
              end
              object grdObroki_tvCNT_K: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'CNT_K'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                Width = 40
              end
              object grdObroki_tvV: TcxGridDBColumn
                Caption = 'Ve'#269'erja'
                DataBinding.FieldName = 'V'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.DisplayGrayed = 'Null'
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                OnGetProperties = grdObroki_tvVGetProperties
                Width = 52
              end
              object grdObroki_tvCNT_V: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'CNT_V'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                Width = 40
              end
              object grdObroki_tvDIETA_ID: TcxGridDBColumn
                Caption = 'Dieta'
                DataBinding.FieldName = 'DIETA_ID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.AutoSelect = False
                Properties.ClearKey = 46
                Properties.DropDownAutoSize = True
                Properties.DropDownListStyle = lsFixedList
                Properties.DropDownRows = 20
                Properties.ImmediateDropDownWhenActivated = True
                Properties.KeyFieldNames = 'DIETA_ID'
                Properties.ListColumns = <
                  item
                    Caption = 'ID'
                    FieldName = 'DIETA_ID'
                  end
                  item
                    Caption = 'Naziv'
                    FieldName = 'NAZIV'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dsDiete
                Options.ShowEditButtons = isebAlways
                Width = 188
              end
              object grdObroki_tvV_ODHODU_OPIS: TcxGridDBColumn
                Caption = 'V odhodu'
                DataBinding.FieldName = 'V_ODHODU_OPIS'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                Width = 65
              end
              object grdObroki_tvTIP_OBROK_O: TcxGridDBColumn
                Caption = 'Zadnja storitev'
                DataBinding.FieldName = 'TIP_OBROK_O'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'No'#269'itev'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'Zajtrk'
                    Value = 'Z'
                  end
                  item
                    Description = 'Kosilo'
                    Value = 'K'
                  end
                  item
                    Description = 'Ve'#269'erja'
                    Value = 'V'
                  end>
                Options.ShowEditButtons = isebAlways
                Width = 122
              end
              object grdObroki_tvCNT_V_ODHODU: TcxGridDBColumn
                Caption = 'V odhodu'
                DataBinding.FieldName = 'CNT_V_ODHODU'
                Width = 65
              end
              object grdObroki_tvCNT_PRIJAVA: TcxGridDBColumn
                DataBinding.FieldName = 'CNT_PRIJAVA'
                Visible = False
              end
            end
            object grdObroki_lv: TcxGridLevel
              GridView = grdObroki_tv
            end
          end
          object pnlObrokiAllDates: TPanel
            Left = 0
            Top = 0
            Width = 794
            Height = 32
            Align = alTop
            TabOrder = 1
            ExplicitWidth = 790
            DesignSize = (
              794
              32)
            object Label3: TLabel
              Left = 5
              Top = 8
              Width = 133
              Height = 16
              Alignment = taRightJustify
              Caption = 'Nastavi za vse datume:'
            end
            object cbDietaAllDates: TcxLookupComboBox
              Left = 499
              Top = 4
              Properties.DropDownListStyle = lsFixedList
              Properties.KeyFieldNames = 'DIETA_ID'
              Properties.ListColumns = <
                item
                  Caption = 'ID'
                  FieldName = 'DIETA_ID'
                end
                item
                  Caption = 'Naziv'
                  FieldName = 'NAZIV'
                end>
              Properties.ListFieldIndex = 1
              Properties.ListSource = dsDiete1
              TabOrder = 0
              Width = 189
            end
            object btObrokiNastaviAllDates: TBitBtn
              Left = 694
              Top = 4
              Width = 27
              Height = 24
              Anchors = [akRight, akBottom]
              Cancel = True
              ImageIndex = 3
              Images = frmStylesRcp.IkoneRcp
              NumGlyphs = 2
              TabOrder = 1
              OnClick = btObrokiNastaviAllDatesClick
              ExplicitLeft = 690
            end
          end
        end
        object pnlObrokiPrijave: TPanel
          Left = 0
          Top = 336
          Width = 794
          Height = 160
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          ExplicitTop = 335
          ExplicitWidth = 790
          DesignSize = (
            794
            160)
          object Label8: TLabel
            Left = 5
            Top = 0
            Width = 93
            Height = 16
            Caption = 'Bivanje na dan: '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object grdObrokiPrijava: TcxGrid
            AlignWithMargins = True
            Left = 3
            Top = 22
            Width = 788
            Height = 132
            Anchors = [akLeft, akTop, akRight, akBottom]
            BorderStyle = cxcbsNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = grdObrokiPrijavaExit
            LookAndFeel.NativeStyle = True
            LookAndFeel.ScrollbarMode = sbmClassic
            ExplicitWidth = 784
            object grdObrokiPrijava_tv: TcxGridDBTableView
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
              OnCustomDrawCell = grdObrokiPrijava_tvCustomDrawCell
              OnEditing = grdObrokiPrijava_tvEditing
              OnInitEdit = grdObrokiPrijava_tvInitEdit
              DataController.DataSource = dsObrokiPrijave
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              Filtering.MRUItemsList = False
              Filtering.ColumnMRUItemsList = False
              FilterRow.InfoText = 'Vnestite kriterije iskanja'
              FilterRow.ApplyChanges = fracImmediately
              OptionsBehavior.CellHints = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnMoving = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.InvertSelect = False
              OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
              OptionsView.GroupByBox = False
              OptionsView.GroupFooters = gfVisibleWhenExpanded
              OptionsView.Indicator = True
              Preview.AutoHeight = False
              object grdObrokiPrijava_tvPRIJAVA_ID: TcxGridDBColumn
                Caption = #352't. prijave'
                DataBinding.FieldName = 'PRIJAVA_ID'
                Options.Editing = False
                Width = 68
              end
              object grdObrokiPrijava_tvNAZIV: TcxGridDBColumn
                Caption = 'Naziv gosta'
                DataBinding.FieldName = 'NAZIV'
                Options.Editing = False
              end
              object grdObrokiPrijava_tvDAT_ZAC: TcxGridDBColumn
                DataBinding.FieldName = 'DAT_ZAC'
                Visible = False
              end
              object grdObrokiPrijava_tvZ: TcxGridDBColumn
                Caption = 'Zajtrk'
                DataBinding.FieldName = 'Z'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Width = 41
              end
              object grdObrokiPrijava_tvZst: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'Z'
                Options.Editing = False
                Width = 40
              end
              object grdObrokiPrijava_tvK: TcxGridDBColumn
                Caption = 'Kosilo'
                DataBinding.FieldName = 'K'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Width = 39
              end
              object grdObrokiPrijava_tvKst: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'K'
                Options.Editing = False
                Width = 40
              end
              object grdObrokiPrijava_tvV: TcxGridDBColumn
                Caption = 'Ve'#269'erja'
                DataBinding.FieldName = 'V'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.Alignment = taRightJustify
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Width = 50
              end
              object grdObrokiPrijava_tvVst: TcxGridDBColumn
                Caption = '- '#353't.:'
                DataBinding.FieldName = 'V'
                Options.Editing = False
                Width = 40
              end
              object grdObrokiPrijava_tvDIETA_ID: TcxGridDBColumn
                Caption = 'Dieta'
                DataBinding.FieldName = 'DIETA_ID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.AutoSelect = False
                Properties.ClearKey = 46
                Properties.DropDownAutoSize = True
                Properties.DropDownListStyle = lsFixedList
                Properties.DropDownRows = 20
                Properties.ImmediateDropDownWhenActivated = True
                Properties.KeyFieldNames = 'DIETA_ID'
                Properties.ListColumns = <
                  item
                    Caption = 'ID'
                    FieldName = 'DIETA_ID'
                  end
                  item
                    Caption = 'Naziv'
                    FieldName = 'NAZIV'
                  end>
                Properties.ListFieldIndex = 1
                Properties.ListSource = dsDiete
                Options.ShowEditButtons = isebAlways
                Width = 184
              end
              object grdObrokiPrijava_tvPREMESTITEV_ID: TcxGridDBColumn
                Caption = 'PID'
                DataBinding.FieldName = 'PREMESTITEV_ID'
                Visible = False
                Width = 31
              end
              object grdObrokiPrijava_tvV_ODHODU_OPIS: TcxGridDBColumn
                Caption = 'V odhodu'
                DataBinding.FieldName = 'V_ODHODU_OPIS'
                PropertiesClassName = 'TcxLabelProperties'
                Properties.Alignment.Horz = taCenter
                Width = 65
              end
              object grdObrokiPrijava_tvTIP_OBROK_O: TcxGridDBColumn
                Caption = 'Zadnja storitev'
                DataBinding.FieldName = 'TIP_OBROK_O'
                PropertiesClassName = 'TcxImageComboBoxProperties'
                Properties.Items = <
                  item
                    Description = 'No'#269'itev'
                    ImageIndex = 0
                    Value = 'N'
                  end
                  item
                    Description = 'Zajtrk'
                    Value = 'Z'
                  end
                  item
                    Description = 'Kosilo'
                    Value = 'K'
                  end
                  item
                    Description = 'Ve'#269'erja'
                    Value = 'V'
                  end>
                Options.ShowEditButtons = isebAlways
                Width = 113
              end
              object grdObrokiPrijava_tvV_ODHODU: TcxGridDBColumn
                DataBinding.FieldName = 'V_ODHODU'
                Visible = False
              end
            end
            object grdObrokiPrijava_lv: TcxGridLevel
              GridView = grdObrokiPrijava_tv
            end
          end
        end
        object cxSplitter2: TcxSplitter
          Left = 0
          Top = 328
          Width = 794
          Height = 8
          AlignSplitter = salBottom
          ExplicitTop = 327
          ExplicitWidth = 790
        end
        object pnlObrokiPrijaveSoba: TPanel
          Left = 0
          Top = 0
          Width = 794
          Height = 137
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          ExplicitWidth = 790
          DesignSize = (
            794
            137)
          object grdObrokiPrijaveSoba: TcxGrid
            AlignWithMargins = True
            Left = 3
            Top = 5
            Width = 788
            Height = 126
            Anchors = [akLeft, akTop, akRight, akBottom]
            BorderStyle = cxcbsNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            LookAndFeel.NativeStyle = True
            LookAndFeel.ScrollbarMode = sbmClassic
            ExplicitWidth = 784
            object grdObrokiPrijaveSoba_tv: TcxGridDBTableView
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
              OnFocusedRecordChanged = grdObrokiPrijaveSoba_tvFocusedRecordChanged
              DataController.DataSource = dsPrijaveVSobi
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <>
              DataController.Summary.SummaryGroups = <>
              Filtering.MRUItemsList = False
              Filtering.ColumnMRUItemsList = False
              FilterRow.InfoText = 'Vnestite kriterije iskanja'
              FilterRow.ApplyChanges = fracImmediately
              OptionsBehavior.CellHints = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnGrouping = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnMoving = False
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Editing = False
              OptionsData.Inserting = False
              OptionsSelection.CellSelect = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.InvertSelect = False
              OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
              OptionsView.GroupByBox = False
              OptionsView.GroupFooters = gfVisibleWhenExpanded
              OptionsView.Indicator = True
              Preview.AutoHeight = False
              object grdObrokiPrijaveSoba_tvPRIJAVA_ID: TcxGridDBColumn
                Caption = #352't. prijave'
                DataBinding.FieldName = 'PRIJAVA_ID'
              end
              object grdObrokiPrijaveSoba_tvNAZIV: TcxGridDBColumn
                Caption = 'Gost'
                DataBinding.FieldName = 'NAZIV'
                Width = 250
              end
              object grdObrokiPrijaveSoba_tvDAT_PRI: TcxGridDBColumn
                Caption = 'Datum prihoda'
                DataBinding.FieldName = 'DAT_PRI'
              end
              object grdObrokiPrijaveSoba_tvDAT_ODH: TcxGridDBColumn
                Caption = 'Datum odhoda'
                DataBinding.FieldName = 'DAT_ODH'
              end
            end
            object grdObrokiPrijaveSoba_lv: TcxGridLevel
              GridView = grdObrokiPrijaveSoba_tv
            end
          end
        end
      end
      object cxSplitter1: TcxSplitter
        Left = 795
        Top = 1
        Width = 8
        Height = 496
        AlignSplitter = salRight
        ExplicitLeft = 791
        ExplicitHeight = 495
      end
    end
  end
  object sqlObroki_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID;DATUM'
    SQL.Strings = (
      'select DATUM,KOLICINA_Z,KOLICINA_K,KOLICINA_V,'
      '       STORITEV_ID_Z,STORITEV_ID_K,STORITEV_ID_V,'
      '       DIETA,FLAMBE,DIETA_ID,OBRAT_ID,PRIJAVA_ID '
      'from PRIJAVA_OBROKI'
      'where OBRAT_ID=:Obr and'
      '      PRIJAVA_ID=:Prij and'
      '      DATUM>=:Datum'
      'order by DATUM'
      '')
    Left = 456
    Top = 210
    ParamData = <
      item
        Name = 'Obr'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1001011
      end
      item
        Name = 'Prij'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2817
      end
      item
        Name = 'Datum'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 37381d
      end>
    object sqlObroki_oldDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 15
      FieldName = 'DATUM'
      ReadOnly = True
    end
    object sqlObroki_oldKOLICINA_Z: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Zajtrki'
      DisplayWidth = 8
      FieldName = 'KOLICINA_Z'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObroki_oldKOLICINA_K: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Kosila'
      DisplayWidth = 8
      FieldName = 'KOLICINA_K'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObroki_oldKOLICINA_V: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ve'#269'erje'
      DisplayWidth = 8
      FieldName = 'KOLICINA_V'
      ProviderFlags = [pfInUpdate]
      MaxValue = 2.000000000000000000
    end
    object sqlObroki_oldFLAMBE: TStringField
      DisplayLabel = 'Flambe'
      DisplayWidth = 5
      FieldName = 'FLAMBE'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlObroki_oldDIETA: TStringField
      DisplayLabel = 'Dieta'
      DisplayWidth = 5
      FieldName = 'DIETA'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
    object sqlObroki_oldSTORITEV_ID_Z: TFloatField
      FieldName = 'STORITEV_ID_Z'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObroki_oldSTORITEV_ID_K: TFloatField
      FieldName = 'STORITEV_ID_K'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObroki_oldSTORITEV_ID_V: TFloatField
      FieldName = 'STORITEV_ID_V'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObroki_oldDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      ProviderFlags = [pfInUpdate]
      Visible = False
    end
    object sqlObroki_oldNazivDieta: TStringField
      FieldKind = fkCalculated
      FieldName = 'NazivDieta'
      ProviderFlags = []
      Visible = False
      Calculated = True
    end
    object sqlObroki_oldOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      ReadOnly = True
      Visible = False
    end
    object sqlObroki_oldPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      ReadOnly = True
      Visible = False
    end
  end
  object dsObroki: TwwDataSource
    DataSet = sqlObroki
    Left = 256
    Top = 234
  end
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA_ID --,DAT_PRI, DAT_ODH'
      'from PRIJAVA'
      'where OBRAT_ID=:Obrat and'
      '      SKUPINA_ID=:Skup and'
      '      REZERVACIJA_ID=:Rez and'
      '      PRIJAVLJEN = '#39'D'#39)
    Left = 40
    Top = 228
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Skup'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'Rez'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
  end
  object sqlStor_obr: TFDQuery
    OnCalcFields = sqlStor_obrCalcFields
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'select PREMESTITEV.PRIJAVA_ID,PREMESTITEV.STORITEV_ID,STORITEV.N' +
        'AZIV,PREMESTITEV.DAT_ZAC,PREMESTITEV.KOLICINA,'
      
        '       PREMESTITEV.CENA_SIT,PREMESTITEV.CENA_VLT,PREMESTITEV.VAL' +
        'UTA_ID,VALUTA.OZNAKA,'
      
        '       decode(PREMESTITEV.NAC_OBR_STORITEV,0,'#39'hotelski ra'#269'un'#39',1,' +
        #39'prosti ra'#269'un'#39','#39'---'#39') OBRACUN,'
      
        '       decode(nvl(PREMESTITEV.OBLIKA_STORITVE,0),0,'#39'koli'#269'inska'#39',' +
        '1,'#39'trajajo'#269'a'#39','#39'---'#39') OBLIKA,'
      
        '       PREMESTITEV.DAT_PLACILO,PREMESTITEV.RACUN_ID_PLACILO,PREM' +
        'ESTITEV.RACUN_ZAP_PLACILO,'
      '       PREMESTITEV.OSEBA_ID,PREMESTITEV.RECEPTOR_ID'
      'from PREMESTITEV, VALUTA, STORITEV'
      'where PREMESTITEV.VALUTA_ID = VALUTA.VALUTA_ID'
      '  and PREMESTITEV.VRSTA_STORITVE=STORITEV.VRSTA_STORITVE(+)'
      '  and PREMESTITEV.STORITEV_ID=STORITEV.STORITEV_ID(+)'
      '  and PREMESTITEV.PRIJAVA_ID = 1378'
      '  and PREMESTITEV.VRSTA_STORITVE = 5'
      '  and PREMESTITEV.STORITEV_ID in (100,101,102,103)')
    Left = 156
    Top = 295
    object sqlStor_obrPRIJAVA_ID: TFloatField
      DisplayLabel = #352'.prijave'
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlStor_obrSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 7
      FieldName = 'STORITEV_ID'
    end
    object sqlStor_obrNAZIV: TStringField
      DisplayLabel = 'Naziv'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlStor_obrDAT_ZAC: TDateTimeField
      DisplayLabel = 'Datum'
      DisplayWidth = 9
      FieldName = 'DAT_ZAC'
    end
    object sqlStor_obrKOLICINA: TFloatField
      DisplayLabel = 'Koli'#269'ina'
      DisplayWidth = 7
      FieldName = 'KOLICINA'
    end
    object sqlStor_obrCena: TFloatField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'Cena'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStor_obrZnesek: TFloatField
      DisplayWidth = 11
      FieldKind = fkCalculated
      FieldName = 'Znesek'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlStor_obrOZNAKA: TStringField
      DisplayLabel = 'Valuta'
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlStor_obrOBRACUN: TStringField
      DisplayLabel = 'Na'#269'in obra'#269'una'
      DisplayWidth = 14
      FieldName = 'OBRACUN'
      Size = 14
    end
    object sqlStor_obrOBLIKA: TStringField
      DisplayLabel = 'Oblika'
      DisplayWidth = 10
      FieldName = 'OBLIKA'
      Size = 10
    end
    object sqlStor_obrObrat: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Obrat'
      Calculated = True
    end
    object sqlStor_obrOseba: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Oseba'
      Calculated = True
    end
    object sqlStor_obrPlacilo: TStringField
      DisplayLabel = 'Pla'#269'ano'
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Placilo'
      Calculated = True
    end
    object sqlStor_obrVALUTA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'VALUTA_ID'
      Visible = False
    end
    object sqlStor_obrCENA_SIT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_SIT'
      Visible = False
    end
    object sqlStor_obrCENA_VLT: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_VLT'
      Visible = False
    end
    object sqlStor_obrOSEBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OSEBA_ID'
      Visible = False
    end
    object sqlStor_obrDAT_PLACILO: TDateTimeField
      FieldName = 'DAT_PLACILO'
      Visible = False
    end
    object sqlStor_obrRACUN_ID_PLACILO: TFloatField
      FieldName = 'RACUN_ID_PLACILO'
      Visible = False
    end
    object sqlStor_obrRACUN_ZAP_PLACILO: TFloatField
      FieldName = 'RACUN_ZAP_PLACILO'
      Visible = False
    end
    object sqlStor_obrRECEPTOR_ID: TFloatField
      FieldName = 'RECEPTOR_ID'
      Visible = False
    end
  end
  object dsStor_obr: TwwDataSource
    DataSet = sqlStor_obr
    Left = 254
    Top = 295
  end
  object sqlPrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        '--select PREMESTITEV.PRIJAVA_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_OD' +
        'H'
      'select PREMESTITEV.PRIJAVA_ID'
      'from PREMESTITEV,PRIJAVA'
      'where PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND '
      '      PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.PROSTOR_ID = :Soba'
      '')
    Left = 42
    Top = 292
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlPrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
  end
  object sqlObroki: TFDQuery
    BeforeEdit = sqlObrokiBeforeEdit
    AfterEdit = sqlObrokiAfterEdit
    AfterPost = sqlObrokiAfterPost
    CachedUpdates = True
    Connection = ConnLocal
    FormatOptions.AssignedValues = [fvMapRules, fvFmtDisplayDate]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtWideString
        TargetDataType = dtAnsiString
      end>
    FormatOptions.FmtDisplayDate = 'dd.mm.yyyy'
    SQL.Strings = (
      
        '--select DATUM, 0 AS Z, 0 AS K, 0 AS V, 0 AS DIETA_ID, 0 AS CNT_' +
        'Z, 0 AS CNT_K, 0 AS CNT_V, '#39'N'#39' AS TIP_OBROK_O, 0 AS CNT_V_ODHODU' +
        ', '#39'NE'#39' AS V_ODHODU_OPIS, 0 AS CNT_PRIJAVA'
      '--from memObrokiPrijave'
      '--order by DATUM'
      ''
      'SELECT DATUM, '
      
        '    CASE WHEN SUM(Z) = COUNT(PRIJAVA_ID) THEN '#39'1'#39' WHEN SUM(Z) = ' +
        '0.0 AND COUNT(PRIJAVA_ID) > 0 THEN '#39'0'#39' ELSE NULL END AS Z, '
      
        '    CASE WHEN SUM(K) = COUNT(PRIJAVA_ID) THEN '#39'1'#39' WHEN SUM(K) = ' +
        '0.0 AND COUNT(PRIJAVA_ID) > 0 THEN '#39'0'#39' ELSE NULL END AS K, '
      
        '    CASE WHEN SUM(V) = COUNT(PRIJAVA_ID) THEN '#39'1'#39' WHEN SUM(V) = ' +
        '0.0 AND COUNT(PRIJAVA_ID) > 0 THEN '#39'0'#39' ELSE NULL END AS V, '
      '    SUM(Z) AS CNT_Z, '
      '    SUM(K) AS CNT_K, '
      '    SUM(V) AS CNT_V, '
      '    COUNT(PRIJAVA_ID) AS CNT_PRIJAVA, '
      '    SUM(V_ODHODU) AS CNT_V_ODHODU,  '
      '    0.0 AS DIETA_ID, '
      '    '#39#39' AS TIP_OBROK_O, '
      '    '#39#39' AS V_ODHODU_OPIS '
      'FROM  memObrokiPrijave  '
      'GROUP BY DATUM --, DIETA_ID, TIP_OBROK_O '
      'ORDER BY DATUM')
    Left = 160
    Top = 226
    object sqlObrokiTIP_OBROK_O: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TIP_OBROK_O'
      Origin = 'TIP_OBROK_O'
      ProviderFlags = []
      Size = 32767
    end
    object sqlObrokiV_ODHODU_OPIS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'V_ODHODU_OPIS'
      Origin = 'V_ODHODU_OPIS'
      ProviderFlags = []
      ReadOnly = True
      Size = 32767
    end
    object sqlObrokiDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
    end
    object sqlObrokiCNT_Z: TFloatField
      FieldName = 'CNT_Z'
    end
    object sqlObrokiCNT_K: TFloatField
      FieldName = 'CNT_K'
    end
    object sqlObrokiCNT_V: TFloatField
      FieldName = 'CNT_V'
    end
    object sqlObrokiCNT_V_ODHODU: TFloatField
      FieldName = 'CNT_V_ODHODU'
    end
    object sqlObrokiCNT_PRIJAVA: TLargeintField
      FieldName = 'CNT_PRIJAVA'
    end
    object sqlObrokiDATUM: TDateTimeField
      FieldName = 'DATUM'
    end
    object sqlObrokiZ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'Z'
      Origin = 'Z'
      ProviderFlags = []
      Size = 32767
    end
    object sqlObrokiK: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'K'
      Origin = 'K'
      ProviderFlags = []
      Size = 32767
    end
    object sqlObrokiV: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'V'
      Origin = 'V'
      ProviderFlags = []
      Size = 32767
    end
  end
  object sqlDiete: TFDQuery
    OnCalcFields = sqlStor_obrCalcFields
    IndexFieldNames = 'DIETA_ID'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM ('
      'SELECT -1 AS DIETA_ID, '#39'Pobri'#353'i diete'#39' AS NAZIV FROM DUAL'
      'UNION ALL'
      'SELECT 0 AS DIETA_ID, '#39' '#39' AS NAZIV FROM DUAl ) X'
      'UNION ALL'
      'SELECT * FROM ('
      'SELECT DIETA_ID, NAZIV FROM DIETA ORDER BY NAZIV) Y')
    Left = 156
    Top = 367
    object sqlDieteDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      Origin = 'DIETA_ID'
    end
    object sqlDieteNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object dsDiete: TwwDataSource
    DataSet = sqlDiete
    Left = 254
    Top = 367
  end
  object sqlObrokiPrijaveMSSQL: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID;DATUM'
    SQL.Strings = (
      ''
      'select PRIJAVA_ID,'
      '       PREMESTITEV_ID,'
      '       PROSTOR_ID,'
      '       GOSTNAZIV,'
      '       DATUM,'
      '       TIP_OBROK_P,'
      
        '       CASE WHEN V_ODHODU = 1 THEN TIP_OBROK_O ELSE NULL END AS ' +
        'TIP_OBROK_O,'
      '       Z,'
      '       K,'
      '       V,'
      '       DIETA_ID,'
      '       V_ODHODU'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.PRIJAVA_ID, PR.PREMESTITEV_ID,'
      '       PR.PROSTOR_ID,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.NAZIV AS GOSTNAZIV,'
      '       PR.DATUM,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,1,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0) Z,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,2,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0) K,'
      
        '       case when PR.DATUM = CAST(CAST(PRIJAVA.DAT_PRI AS DATE) A' +
        'S DATETIME)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      
        '            when PR.DATUM = CAST(CAST(PRIJAVA.DAT_ODH AS DATE) A' +
        'S DATETIME)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '                 else 0'
      '                 end'
      '            else cast(SUBSTRING(PR.OBROKI,3,1) as float)'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0) V,'
      '            PR.DIETA_ID,'
      
        '            CASE WHEN PRIJAVA.DAT_ODH = PR.DATUM THEN 1.0 ELSE 0' +
        '.0 END AS V_ODHODU '
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '                         --PRIJAVE_V_SKUPINI_FILTER'
      'inner join GOST ON GOST.GOST_ID = PRIJAVA.GOST_ID'#9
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
        '_V,'
      '                               PR.DIETA_ID'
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
      
        '                          --and DATUM.DATUM >= PR.DAT_ZAC -- '#39'01' +
        'maj23'#39'--:DatumOd'
      
        '                          --and DATUM.DATUM <= PR.DAT_KON -- '#39'15' +
        'maj23'#39'--:DatumDo'
      '                          AND DATUM.DATUM >= :MinDatum'
      '                          AND DATUM.DATUM <= :MaxDatum'
      '                          AND PR.DAT_ZAC >= :MinDatum'
      '                          AND PR.DAT_KON <= :MaxDatum'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA, PR.DIETA_ID) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '                        and DS.DATUM = PR.DATUM'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             --and (TIP_PROSTOR.KATEGORIJA_ID=:K' +
        'at OR 0=:Kat )'
      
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
      '     --ENA_PRIJAVA_FILTER'
      '     --PRIJAVE_V_SOBI_FILTER'
      '     --where PR.PRIJAVA_ID in (PRIJAVE_REPLACE)'
      '   --WHERE PR.PRIJAVA_ID in (121320,121321)'
      ') K'
      '')
    Left = 704
    Top = 274
    ParamData = <
      item
        Name = 'MINDATUM'
        ParamType = ptInput
      end
      item
        Name = 'MAXDATUM'
        ParamType = ptInput
      end>
  end
  object sqlObrokiPrijaveORACLE: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID;DATUM'
    SQL.Strings = (
      ''
      'select PRIJAVA_ID,'
      #9'   PREMESTITEV_ID,'
      '       PROSTOR_ID,'
      '       GOSTNAZIV,'
      '       DATUM,'
      '       TIP_OBROK_P,'
      
        '       CASE WHEN V_ODHODU = 1 THEN TIP_OBROK_O ELSE NULL END AS ' +
        'TIP_OBROK_O,'
      '       Z,'
      '       K,'
      '       V,'
      '       DIETA_ID,'
      '       V_ODHODU'
      'from ('
      'select PR.OBRAT_ID,'
      '       PR.PRIJAVA_ID, PR.PREMESTITEV_ID,'
      '       PR.PROSTOR_ID,'
      '       PRIJAVA.DAT_PRI as DatumPrih,'
      '       PRIJAVA.DAT_ODH as DatumOdh,'
      '       GOST.NAZIV AS GOSTNAZIV,'
      '       PR.DATUM,'
      '       PRIJAVA.TIP_OBROK_P, PRIJAVA.TIP_OBROK_O,'
      '       PRIJAVA.URA_Z, PRIJAVA.URA_K, PRIJAVA.URA_V,'
      '       case when PR.DATUM = TRUNC(PRIJAVA.DAT_PRI)'
      '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,1,1))'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = TRUNC(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'K'#39' or PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,1,1))'
      '                 else 0'
      '                 end'
      '            else TO_NUMBER(SUBSTR(PR.OBROKI,1,1))'
      '            end'
      '            + coalesce(DS.KOLICINA_Z,0) Z,'
      '       case when PR.DATUM = TRUNC(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,2,1))'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = TRUNC(PRIJAVA.DAT_ODH)'
      
        '            then case when PRIJAVA.TIP_OBROK_O='#39'K'#39' or PRIJAVA.TI' +
        'P_OBROK_O='#39'V'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,2,1))'
      '                 else 0'
      '                 end'
      '            else TO_NUMBER(SUBSTR(PR.OBROKI,2,1))'
      '            end'
      '            + coalesce(DS.KOLICINA_K,0) K,'
      '       case when PR.DATUM = TRUNC(PRIJAVA.DAT_PRI)'
      
        '            then case when PRIJAVA.TIP_OBROK_P='#39'Z'#39' or PRIJAVA.TI' +
        'P_OBROK_P='#39'K'#39' or PRIJAVA.TIP_OBROK_P='#39'V'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,3,1))'
      '                 else 0'
      '                 end'
      '            when PR.DATUM = TRUNC(PRIJAVA.DAT_ODH)'
      '            then case when PRIJAVA.TIP_OBROK_O='#39'V'#39
      '                 then TO_NUMBER(SUBSTR(PR.OBROKI,3,1))'
      '                 else 0'
      '                 end'
      '            else TO_NUMBER(SUBSTR(PR.OBROKI,3,1))'
      '            end'
      '            + coalesce(DS.KOLICINA_V,0) V,'
      '       PR.DIETA_ID,'
      
        '       CASE WHEN PRIJAVA.DAT_ODH = PR.DATUM THEN 1 ELSE 0 END AS' +
        ' V_ODHODU'
      'from PRIJ PR'
      '       inner join PRIJAVA on PRIJAVA.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                         and PRIJAVA.PRIJAVLJEN <> '#39'S'#39
      '                         --ENA_PRIJAVA_FILTER'
      '                         --PRIJAVE_V_SKUPINI_FILTER'
      '       inner join GOST ON GOST.GOST_ID = PRIJAVA.GOST_ID'
      '       left outer join (select PR.PRIJAVA_ID,DATUM.DATUM,'
      '                               S.TIP_OBROKA as TIP_OBROKA,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,1' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1.0 else PR.KO' +
        'LICINA end else 0.0 end) as KOLICINA_Z,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,2' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1.0 else PR.KO' +
        'LICINA end else 0.0 end) as KOLICINA_K,'
      
        '                               sum(case when (SUBSTR(PR.OBROKI,3' +
        ',1)) > 0 then case when PR.OBLIKA_STORITVE=1 then 1.0 else PR.KO' +
        'LICINA end else 0.0 end) as KOLICINA_V,'
      
        '                               max(PR.KUHINJA_ID) KUHINJA_ID, ma' +
        'x(PR.KUHINJA_ID_K) KUHINJA_ID_K, max(PR.KUHINJA_ID_V) KUHINJA_ID' +
        '_V,'
      '                               PR.DIETA_ID'
      '                        from DATUM, PREMESTITEV PR'
      
        '                             left outer join STORITEV S on S.STO' +
        'RITEV_ID = PR.STORITEV_ID'
      
        '                                                     AND S.VRSTA' +
        '_STORITVE = PR.VRSTA_STORITVE'
      '                        where PR.VRSTA_STORITVE = 5'
      '                          and coalesce(PR.OBROKI,'#39' '#39') <> '#39' '#39
      
        '                          and ((PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK='#39'Z'#39'  and DATUM.DATUM between TRUNC(PR.DAT_ZAC)+1 and TRUNC(' +
        'PR.DAT_KON)) or'
      
        '                               (PR.OBLIKA_STORITVE=1 and S.TIP_O' +
        'BROK<>'#39'Z'#39' and DATUM.DATUM between TRUNC(PR.DAT_ZAC) and TRUNC(PR' +
        '.DAT_KON)-1) or'
      
        '                               (PR.OBLIKA_STORITVE=0 and DATUM.D' +
        'ATUM between TRUNC(PR.DAT_ZAC) and TRUNC(PR.DAT_KON )) )'
      
        '                          --and DATUM.DATUM >= '#39'01maj23'#39'--:Datum' +
        'Od'
      
        '                          --and DATUM.DATUM <= '#39'15maj23'#39'--:Datum' +
        'Do'
      '                          AND DATUM.DATUM >= :MinDatum'
      '                          AND DATUM.DATUM <= :MaxDatum'
      '                          AND PR.DAT_ZAC >= :MinDatum'
      '                          AND PR.DAT_KON <= :MaxDatum'
      
        '                        group by PR.PRIJAVA_ID,DATUM.DATUM,S.TIP' +
        '_OBROKA, DIETA_ID) DS on DS.PRIJAVA_ID = PR.PRIJAVA_ID'
      
        '                                                                ' +
        '                          and DS.DATUM = PR.DATUM'
      '       inner join PROSTOR on PROSTOR.PROSTOR_ID = PR.PROSTOR_ID'
      '                         and PROSTOR.OBRAT_ID = PR.OBRAT_ID'
      
        '       inner join TIP_PROSTOR on TIP_PROSTOR.TIP_PROSTOR_ID = PR' +
        'OSTOR.TIP_PROSTOR_ID'
      
        '                             and TIP_PROSTOR.VRSTA_PROSTORA = PR' +
        'OSTOR.VRSTA_PROSTORA'
      
        '                             --and (TIP_PROSTOR.KATEGORIJA_ID=:K' +
        'at OR 0=:Kat )'
      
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
      '     --PRIJAVE_V_SOBI_FILTER'
      '     --where PR.PRIJAVA_ID in (PRIJAVE_REPLACE)'
      '   --WHERE PR.PRIJAVA_ID in (121320,121321)'
      ') K'
      '')
    Left = 704
    Top = 322
    ParamData = <
      item
        Name = 'MINDATUM'
        ParamType = ptInput
      end
      item
        Name = 'MAXDATUM'
        ParamType = ptInput
      end>
  end
  object sqlObrokiPrijavePrefix: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.KeyFields = 'PRIJAVA_ID;OBRAT_ID;DATUM'
    SQL.Strings = (
      'with PRIJ as ('
      '  select distinct'
      '    OBRAT_ID,'
      '    DATUM,'
      '    PRIJAVA_ID,'
      '    PREMESTITEV_ID,'
      '    PROSTOR_ID,'
      
        '    CASE WHEN OBROKI IS NULL OR LENGTH(OBROKI) < 3 THEN '#39'000'#39' EL' +
        'SE OBROKI END AS OBROKI,'
      '    --KUHINJA_ID,'
      '    --KUHINJA_ID_K,'
      '    --KUHINJA_ID_V,'
      '    CENIK_AI,'
      '    DIETA_ID'
      '  from ('
      '    select PR.OBRAT_ID,'
      '      PR.DAT_ZAC as DATUM,'
      '      PR.PRIJAVA_ID,'
      '      PR.PREMESTITEV_ID,'
      '      PR.PROSTOR_ID,'
      '      PR.OBROKI,'
      '      --PR.KUHINJA_ID,'
      '      --PR.KUHINJA_ID_K,'
      '     -- PR.KUHINJA_ID_V,'
      '      PR.CENIK_AI,'
      '      PR.DIETA_ID'
      '    from PREMESTITEV PR'
      '    where PR.VRSTA_STORITVE = 3'
      '      and PR.VRSTA_PROSTORA = 0'
      '      and PR.PRIJAVLJEN <> '#39'S'#39
      '      AND PR.DAT_ZAC >= :MinDatum'
      '    union all'
      '    select PR.OBRAT_ID,'
      '           PR.DAT_KON as DATUM,'
      '           PR.PRIJAVA_ID,'
      '           PR.PREMESTITEV_ID,'
      '           PR.PROSTOR_ID,'
      '           PR.OBROKI,'
      '           --PR.KUHINJA_ID,'
      '           --PR.KUHINJA_ID_K,'
      '           --PR.KUHINJA_ID_V,'
      '           PR.CENIK_AI,'
      '           PR.DIETA_ID'
      '    from PREMESTITEV PR'
      '      inner join PRIJAVA P on P.PRIJAVA_ID = PR.PRIJAVA_ID'
      '                     and P.DAT_ODH = PR.DAT_KON'
      '    where PR.VRSTA_STORITVE = 3'
      '      and PR.VRSTA_PROSTORA = 0'
      '      and PR.PRIJAVLJEN <> '#39'S'#39
      '      AND P.DAT_ODH <= :MaxDatum'
      '    ) P'
      ')')
    Left = 544
    Top = 266
    ParamData = <
      item
        Name = 'MINDATUM'
        ParamType = ptInput
      end
      item
        Name = 'MAXDATUM'
        ParamType = ptInput
      end>
  end
  object sqlObrokiPrijave: TFDQuery
    BeforeEdit = sqlObrokiPrijaveBeforeEdit
    AfterPost = sqlObrokiPrijaveAfterPost
    CachedUpdates = True
    Connection = ConnLocal
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtWideString
        TargetDataType = dtAnsiString
      end>
    SQL.Strings = (
      
        'SELECT PRIJAVA_ID, '#39' '#39' AS NAZIV, PREMESTITEV_ID, DATUM AS DAT_ZA' +
        'C, 0.0 AS Z, 0.0 AS K, 0.0 AS V, 0.0 AS DIETA_ID, '
      #39' '#39' AS TIP_OBROK_O, 0.0 AS V_ODHODU, '#39'  '#39' AS V_ODHODU_OPIS'
      'FROM memObrokiPrijave')
    Left = 48
    Top = 482
    object sqlObrokiPrijavePRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlObrokiPrijaveNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      FixedChar = True
    end
    object sqlObrokiPrijavePREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
      Origin = 'PREMESTITEV_ID'
      Required = True
    end
    object sqlObrokiPrijaveDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
      Origin = 'DAT_ZAC'
    end
    object sqlObrokiPrijaveDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      Origin = 'DIETA_ID'
    end
    object sqlObrokiPrijaveTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Origin = 'TIP_OBROK_O'
      FixedChar = True
      Size = 1
    end
    object sqlObrokiPrijaveV_ODHODU: TFloatField
      FieldName = 'V_ODHODU'
      Origin = 'V_ODHODU'
    end
    object sqlObrokiPrijaveV_ODHODU_OPIS: TStringField
      FieldName = 'V_ODHODU_OPIS'
      Origin = 'V_ODHODU_OPIS'
      FixedChar = True
      Size = 2
    end
    object sqlObrokiPrijaveZ: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'Z'
      Origin = 'Z'
      ProviderFlags = []
    end
    object sqlObrokiPrijaveK: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'K'
      Origin = 'K'
      ProviderFlags = []
    end
    object sqlObrokiPrijaveV: TFloatField
      AutoGenerateValue = arDefault
      FieldName = 'V'
      Origin = 'V'
      ProviderFlags = []
    end
  end
  object dsObrokiPrijave: TwwDataSource
    DataSet = sqlObrokiPrijave
    Left = 144
    Top = 482
  end
  object sqlWork: TFDQuery
    ConnectionName = 'dbRecepc'
    Left = 1080
    Top = 220
  end
  object popMenu: TPopupMenu
    OnPopup = popMenuPopup
    Left = 1057
    Top = 44
    object menuNastaviizbranodietozavsedni: TMenuItem
      Caption = 'Nastavi izbrano dieto za vse dni'
      OnClick = menuNastaviizbranodietozavsedniClick
    end
    object menuPocistidietezavsedni: TMenuItem
      Caption = 'Po'#269'isti diete za vse dni'
      OnClick = menuPocistidietezavsedniClick
    end
  end
  object grdObrokiPopupMenu: TcxGridPopupMenu
    Grid = grdObroki
    PopupMenus = <
      item
        GridView = grdObroki_tv
        HitTypes = [gvhtCell]
        Index = 0
        PopupMenu = popMenu
      end>
    OnPopup = grdObrokiPopupMenuPopup
    Left = 953
    Top = 44
  end
  object ConnLocal: TFDConnection
    Params.Strings = (
      'DriverID=SQLite'
      'DateTimeFormat=String')
    Connected = True
    LoginPrompt = False
    Left = 1072
    Top = 328
  end
  object memObrokiPrijave: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'PRIJAVA_ID'
        DataType = ftFloat
      end
      item
        Name = 'PREMESTITEV_ID'
        DataType = ftFloat
      end
      item
        Name = 'PROSTOR_ID'
        DataType = ftFloat
      end
      item
        Name = 'GOSTNAZIV'
        DataType = ftString
        Size = 200
      end
      item
        Name = 'DATUM'
        DataType = ftDateTime
      end
      item
        Name = 'TIP_OBROK_P'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'TIP_OBROK_O'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Z'
        DataType = ftFloat
      end
      item
        Name = 'K'
        DataType = ftFloat
      end
      item
        Name = 'V'
        DataType = ftFloat
      end
      item
        Name = 'DIETA_ID'
        DataType = ftFloat
      end
      item
        Name = 'V_ODHODU'
        DataType = ftFloat
      end>
    IndexDefs = <
      item
        Name = 'memObrokiPrijaveIndex1'
        Fields = 'DATUM;PRIJAVA_ID'
        Options = [ixNonMaintained]
      end>
    Indexes = <
      item
        Name = 'memObrokiPrijaveIndex1'
        Fields = 'DATUM;PRIJAVA_ID'
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    LocalSQL = LocalDatasets
    StoreDefs = True
    Left = 980
    Top = 223
    Content = {
      4144425310000000EE0C0000FF00010001FF02FF030400200000006D0065006D
      004F00620072006F006B0069005000720069006A006100760065000500200000
      006D0065006D004F00620072006F006B0069005000720069006A006100760065
      00060000000000070000080032000000090000FF0AFF0B040014000000500052
      0049004A004100560041005F00490044000500140000005000520049004A0041
      00560041005F00490044000C00010000000E000D000F00011000011100011200
      011300011400011500140000005000520049004A004100560041005F00490044
      00FEFF0B04001C0000005000520045004D004500530054004900540045005600
      5F004900440005001C0000005000520045004D00450053005400490054004500
      56005F00490044000C00020000000E000D000F00011000011100011200011300
      0114000115001C0000005000520045004D004500530054004900540045005600
      5F0049004400FEFF0B040014000000500052004F00530054004F0052005F0049
      004400050014000000500052004F00530054004F0052005F00490044000C0003
      0000000E000D000F000110000111000112000113000114000115001400000050
      0052004F00530054004F0052005F0049004400FEFF0B04001200000047004F00
      530054004E0041005A004900560005001200000047004F00530054004E004100
      5A00490056000C00040000000E0016001700C80000000F000110000111000112
      000113000114000115001200000047004F00530054004E0041005A0049005600
      1800C8000000FEFF0B04000A00000044004100540055004D0005000A00000044
      004100540055004D000C00050000000E0019000F000110000111000112000113
      000114000115000A00000044004100540055004D00FEFF0B0400160000005400
      490050005F004F00420052004F004B005F005000050016000000540049005000
      5F004F00420052004F004B005F0050000C00060000000E001600170014000000
      0F00011000011100011200011300011400011500160000005400490050005F00
      4F00420052004F004B005F005000180014000000FEFF0B040016000000540049
      0050005F004F00420052004F004B005F004F000500160000005400490050005F
      004F00420052004F004B005F004F000C00070000000E0016001700140000000F
      00011000011100011200011300011400011500160000005400490050005F004F
      00420052004F004B005F004F00180014000000FEFF0B0400020000005A000500
      020000005A000C00080000000E000D000F000110000111000112000113000114
      00011500020000005A00FEFF0B0400020000004B000500020000004B000C0009
      0000000E000D000F00011000011100011200011300011400011500020000004B
      00FEFF0B040002000000560005000200000056000C000A0000000E000D000F00
      011000011100011200011300011400011500020000005600FEFF0B0400100000
      00440049004500540041005F0049004400050010000000440049004500540041
      005F00490044000C000B0000000E000D000F0001100001110001120001130001
      140001150010000000440049004500540041005F0049004400FEFF0B04001000
      000056005F004F00440048004F004400550005001000000056005F004F004400
      48004F00440055000C000C0000000E000D000F00011000011100011200011300
      0114000115001000000056005F004F00440048004F0044005500FEFEFF1AFEFF
      1BFEFF1CFF1D1E000000000020001F00FF210000000000008077FD4001000000
      000000D0904002000000000000A0834003000D0000004E494C4C204B4F4E5241
      44203104000000DCEE9806CD42050001000000560600010000004E0700000000
      000000F03F08000000000000000000090000000000000000000A000000000000
      0000000B00000000000000F03FFEFEFF1D1E0001000000FF2100000000000090
      77FD40010000000000007C904002000000000000A0834003001D0000004E494C
      4C204E49434F4C4153204241535449414E2053414E544941474F04000000DCEE
      9806CD42050001000000560600010000005A0700000000000000F03F08000000
      000000000000090000000000000000000A0000000000000000000B0000000000
      0000F03FFEFEFF1D1E0002000000FF21000000000000E085FD40010000000000
      007090400200000000000078834003001000000047555445524D414E4E205448
      454B4C4104000000DCEE9806CD420500010000004E0600010000004E07000000
      00000000000008000000000000000000090000000000000000000A0000000000
      000000000B00000000000000F03FFEFEFF1D1E0003000000FF21000000000000
      D085FD4001000000000000749040020000000000007883400300100000004755
      5445524D414E4E2044494554455204000000DCEE9806CD420500010000004E06
      00010000004E0700000000000000000008000000000000000000090000000000
      000000000A0000000000000000000B00000000000000F03FFEFEFF1D1E000400
      0000FF21000000000000F085FD40010000000000007490400200000000000078
      834003001700000047555445524D414E4E20524F42494E205048494C49505004
      000000DCEE9806CD420500010000004E0600010000004E070000000000000000
      0008000000000000000000090000000000000000000A0000000000000000000B
      00000000000000F03FFEFEFF1D1E0005000000FF21000000000000A077FD4001
      000000000000BC904002000000000000A083400300200000004E494C4C20434F
      4E5354414E54494E20444F4D494E494355532053414E544F5304000000DCEE98
      06CD4205000100000056060001000000560700000000000000F03F0800000000
      00000000000900000000000000F03F0A0000000000000000000B000000000000
      00F03FFEFEFF1D1E0006000000FF210000000000000086FD4001000000000000
      6C90400200000000000078834003001400000047555445524D414E4E20544F4D
      2047455252495404000000DCEE9806CD420500010000004E0600010000004E07
      00000000000000000008000000000000000000090000000000000000000A0000
      000000000000000B00000000000000F03FFEFEFF1D1E0007000000FF21000000
      0000006089FD4001000000000000A49040020000000000009083400300150000
      00474F4C45545A205349454746524945442054494C4F04000000DCEE9806CD42
      050001000000560600010000004E070000000000000000000800000000000000
      0000090000000000000000000A0000000000000000000B00000000000000F03F
      FEFEFF1D1E0008000000FF210000000000008089FD4001000000000000749040
      0200000000000090834003000F000000474F4C45545A204D41582054494C4F04
      000000DCEE9806CD42050001000000560600010000004E070000000000000000
      0008000000000000000000090000000000000000000A0000000000000000000B
      00000000000000F03FFEFEFF1D1E0009000000FF210000000000007089FD4001
      000000000000A4904002000000000000908340030014000000474F4C45545A20
      4341524F4C594E204552494B4104000000DCEE9806CD42050001000000560600
      010000004E070000000000000000000800000000000000000009000000000000
      0000000A0000000000000000000B00000000000000F03FFEFEFF1D1E000A0000
      00FF210000000000009089FD4001000000000000749040020000000000009083
      40030011000000474F4C45545A2053544F4D204B4C41555304000000DCEE9806
      CD42050001000000560600010000004E07000000000000000000080000000000
      00000000090000000000000000000A0000000000000000000B00000000000000
      F03FFEFEFF1D1E000B000000FF21000000000000808FFD400100000000000084
      904002000000000000988340030011000000455248415254204B4C415553204B
      41524C04000000DCEE9806CD420500010000004E0600010000004E0700000000
      000000000008000000000000000000090000000000000000000A000000000000
      0000000B00000000000000F03FFEFEFF1D1E000C000000FF2100000000000090
      8FFD400100000000000078904002000000000000988340030023000000455248
      4152542047454220204449454E4720535553414E4E45204B4154484152494E41
      04000000DCEE9806CD420500010000004E0600010000004E0700000000000000
      000008000000000000000000090000000000000000000A000000000000000000
      0B00000000000000F03FFEFEFF1D1E000D000000FF21000000000000A08FFD40
      0100000000000074904002000000000000988340030015000000455248415254
      20414E4E41204B4154484152494E4104000000DCEE9806CD420500010000004E
      0600010000004E07000000000000000000080000000000000000000900000000
      00000000000A0000000000000000000B00000000000000F03FFEFEFEFEFEFF22
      FEFF2324008E000000FF25FEFEFE0E004D0061006E0061006700650072001E00
      5500700064006100740065007300520065006700690073007400720079001200
      5400610062006C0065004C006900730074000A005400610062006C0065000800
      4E0061006D006500140053006F0075007200630065004E0061006D0065000A00
      54006100620049004400240045006E0066006F0072006300650043006F006E00
      730074007200610069006E00740073001E004D0069006E0069006D0075006D00
      43006100700061006300690074007900180043006800650063006B004E006F00
      74004E0075006C006C00140043006F006C0075006D006E004C00690073007400
      0C0043006F006C0075006D006E00100053006F00750072006300650049004400
      10006400740044006F00750062006C0065001000440061007400610054007900
      700065001400530065006100720063006800610062006C006500120041006C00
      6C006F0077004E0075006C006C000800420061007300650014004F0041006C00
      6C006F0077004E0075006C006C0012004F0049006E0055007000640061007400
      650010004F0049006E00570068006500720065001A004F007200690067006900
      6E0043006F006C004E0061006D00650018006400740041006E00730069005300
      7400720069006E0067000800530069007A006500140053006F00750072006300
      6500530069007A0065001400640074004400610074006500540069006D006500
      1C0043006F006E00730074007200610069006E0074004C006900730074001000
      56006900650077004C006900730074000E0052006F0077004C00690073007400
      060052006F0077000A0052006F0077004900440016007200730055006E006300
      680061006E006700650064001A0052006F0077005000720069006F0072005300
      740061007400650010004F0072006900670069006E0061006C00180052006500
      6C006100740069006F006E004C006900730074001C0055007000640061007400
      650073004A006F00750072006E0061006C001200530061007600650050006F00
      69006E0074000E004300680061006E00670065007300}
  end
  object LocalDatasets: TFDLocalSQL
    Connection = ConnLocal
    Active = True
    DataSets = <>
    Left = 986
    Top = 318
  end
  object sqlObrokiPrijaveMemLoad: TFDQuery
    BeforeEdit = sqlObrokiPrijaveBeforeEdit
    AfterPost = sqlObrokiPrijaveAfterPost
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'SELECT PRIJAVA_ID, '#39' '#39' AS GOSTNAZIV, PREMESTITEV_ID, DAT_ZAC AS ' +
        'DATUM, 0.0 AS Z, 0.0 AS K, 0.0 AS V, 0.0 AS DIETA_ID, '#39' '#39' AS TIP' +
        '_OBROK_P,'
      #39' '#39' AS TIP_OBROK_O, 0.0 AS V_ODHODU, 0.0 AS PROSTOR_ID'
      'FROM PREMESTITEV')
    Left = 976
    Top = 138
    object sqlObrokiPrijaveMemLoadPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlObrokiPrijaveMemLoadGOSTNAZIV: TStringField
      FieldName = 'GOSTNAZIV'
      Origin = 'GOSTNAZIV'
      FixedChar = True
      Size = 200
    end
    object sqlObrokiPrijaveMemLoadPREMESTITEV_ID: TFloatField
      FieldName = 'PREMESTITEV_ID'
      Origin = 'PREMESTITEV_ID'
      Required = True
    end
    object sqlObrokiPrijaveMemLoadDATUM: TDateTimeField
      FieldName = 'DATUM'
      Origin = 'DATUM'
    end
    object sqlObrokiPrijaveMemLoadZ: TFloatField
      FieldName = 'Z'
      Origin = 'Z'
    end
    object sqlObrokiPrijaveMemLoadK: TFloatField
      FieldName = 'K'
      Origin = 'K'
    end
    object sqlObrokiPrijaveMemLoadV: TFloatField
      FieldName = 'V'
      Origin = 'V'
    end
    object sqlObrokiPrijaveMemLoadDIETA_ID: TFloatField
      FieldName = 'DIETA_ID'
      Origin = 'DIETA_ID'
    end
    object sqlObrokiPrijaveMemLoadTIP_OBROK_O: TStringField
      FieldName = 'TIP_OBROK_O'
      Origin = 'TIP_OBROK_O'
      FixedChar = True
      Size = 1
    end
    object sqlObrokiPrijaveMemLoadV_ODHODU: TFloatField
      FieldName = 'V_ODHODU'
      Origin = 'V_ODHODU'
    end
    object sqlObrokiPrijaveMemLoadPROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
    end
    object sqlObrokiPrijaveMemLoadTIP_OBROK_P: TStringField
      FieldName = 'TIP_OBROK_P'
      Origin = 'TIP_OBROK_P'
      FixedChar = True
      Size = 1
    end
  end
  object FDStanStorageXMLLink1: TFDStanStorageXMLLink
    Left = 1057
    Top = 428
  end
  object sqlObrokiDieteCalc: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      '/*'
      'SELECT M.DATUM, A.DIETA_ID'
      'FROM memObrokiPrijave M'
      'LEFT JOIN ('
      '  SELECT M1.DATUM,'
      '    CASE WHEN (SELECT COUNT(*) FROM ('
      '                 SELECT DIETA_ID --, COUNT(DIETA_ID) '
      '                 FROM memObrokiPrijave'
      '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '                 GROUP BY DIETA_ID'
      '              ))  > 1 THEN -2'
      '    ELSE '
      '      CASE WHEN (SELECT DIETA_ID '
      '                 FROM memObrokiPrijave'
      '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '                 GROUP BY DIETA_ID'
      '                ) > 0 '
      '        THEN (SELECT DIETA_ID '
      '              FROM memObrokiPrijave'
      '              WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '              GROUP BY DIETA_ID'
      '              )'
      '        ELSE 0'
      '      END'
      '   END DIETA_ID'
      '   FROM memObrokiPrijave M1'
      ') A ON A.DATUM = M.DATUM'
      'GROUP BY M.DATUM'
      '--WHERE DATUM = :datum'
      '*/'
      ''
      ''
      'SELECT X.*, D.DIETA_ID  '
      'FROM ('
      'SELECT memObrokiPrijave.DATUM, '
      
        'CASE WHEN SUM(Z) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(Z) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS Z, '
      
        'CASE WHEN SUM(K) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(K) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS K, '
      
        'CASE WHEN SUM(V) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(V) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS V, '
      'SUM(Z) AS CNT_Z, '
      'SUM(K) AS CNT_K, '
      'SUM(V) AS CNT_V, '
      'COUNT(PRIJAVA_ID) AS CNT_PRIJAVA, '
      'SUM(V_ODHODU) AS CNT_V_ODHODU,  '
      '--D.DIETA_ID, '
      #39' '#39' AS TIP_OBROK_O, '#39' '#39' AS V_ODHODU_OPIS '
      'FROM  memObrokiPrijave  '
      'GROUP BY memObrokiPrijave.DATUM ORDER BY memObrokiPrijave.DATUM'
      ') X'
      'LEFT JOIN ('
      ''
      
        'SELECT DISTINCT M.DATUM, (A.DIETA_ID * 1.0) AS DIETA_ID FROM mem' +
        'ObrokiPrijave M LEFT JOIN (   SELECT M1.DATUM,     CASE WHEN (SE' +
        'LECT COUNT(*) FROM (                  SELECT DIETA_ID           ' +
        '       FROM memObrokiPrijave                  WHERE DATUM = M1.D' +
        'ATUM AND V_ODHODU = 0                  GROUP BY DIETA_ID        ' +
        '       ))  > 1 THEN -2     ELSE       CASE WHEN (SELECT DIETA_ID' +
        '                  FROM memObrokiPrijave                  WHERE D' +
        'ATUM = M1.DATUM AND V_ODHODU = 0                  GROUP BY DIETA' +
        '_ID                 ) > 0         THEN (SELECT DIETA_ID         ' +
        '      FROM memObrokiPrijave               WHERE DATUM = M1.DATUM' +
        ' AND V_ODHODU = 0              GROUP BY DIETA_ID               )' +
        '         ELSE 0       END    END AS DIETA_ID    FROM memObrokiPr' +
        'ijave M1   ) A ON A.DATUM = M.DATUM '
      ''
      ') D on D.DATUM = X.DATUM  '
      ''
      '                             ')
    Left = 928
    Top = 412
  end
  object sqlWordLocal: TFDQuery
    Connection = ConnLocal
    SQL.Strings = (
      '/*'
      'SELECT M.DATUM, A.DIETA_ID'
      'FROM memObrokiPrijave M'
      'LEFT JOIN ('
      '  SELECT M1.DATUM,'
      '    CASE WHEN (SELECT COUNT(*) FROM ('
      '                 SELECT DIETA_ID --, COUNT(DIETA_ID) '
      '                 FROM memObrokiPrijave'
      '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '                 GROUP BY DIETA_ID'
      '              ))  > 1 THEN -2'
      '    ELSE '
      '      CASE WHEN (SELECT DIETA_ID '
      '                 FROM memObrokiPrijave'
      '                 WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '                 GROUP BY DIETA_ID'
      '                ) > 0 '
      '        THEN (SELECT DIETA_ID '
      '              FROM memObrokiPrijave'
      '              WHERE DATUM = M1.DATUM AND V_ODHODU = 0 '
      '              GROUP BY DIETA_ID'
      '              )'
      '        ELSE 0'
      '      END'
      '   END DIETA_ID'
      '   FROM memObrokiPrijave M1'
      ') A ON A.DATUM = M.DATUM'
      'GROUP BY M.DATUM'
      '--WHERE DATUM = :datum'
      '*/'
      ''
      ''
      'SELECT X.*, D.DIETA_ID  '
      'FROM ('
      'SELECT memObrokiPrijave.DATUM, '
      
        'CASE WHEN SUM(Z) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(Z) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS Z, '
      
        'CASE WHEN SUM(K) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(K) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS K, '
      
        'CASE WHEN SUM(V) = COUNT(PRIJAVA_ID) THEN 1.0 WHEN SUM(V) = 0.0 ' +
        'AND COUNT(PRIJAVA_ID) > 0 THEN 0.0 ELSE NULL END AS V, '
      'SUM(Z) AS CNT_Z, '
      'SUM(K) AS CNT_K, '
      'SUM(V) AS CNT_V, '
      'COUNT(PRIJAVA_ID) AS CNT_PRIJAVA, '
      'SUM(V_ODHODU) AS CNT_V_ODHODU,  '
      '--D.DIETA_ID, '
      #39' '#39' AS TIP_OBROK_O, '#39' '#39' AS V_ODHODU_OPIS '
      'FROM  memObrokiPrijave  '
      'GROUP BY memObrokiPrijave.DATUM ORDER BY memObrokiPrijave.DATUM'
      ') X'
      'LEFT JOIN ('
      ''
      
        'SELECT DISTINCT M.DATUM, (A.DIETA_ID * 1.0) AS DIETA_ID FROM mem' +
        'ObrokiPrijave M LEFT JOIN (   SELECT M1.DATUM,     CASE WHEN (SE' +
        'LECT COUNT(*) FROM (                  SELECT DIETA_ID           ' +
        '       FROM memObrokiPrijave                  WHERE DATUM = M1.D' +
        'ATUM AND V_ODHODU = 0                  GROUP BY DIETA_ID        ' +
        '       ))  > 1 THEN -2     ELSE       CASE WHEN (SELECT DIETA_ID' +
        '                  FROM memObrokiPrijave                  WHERE D' +
        'ATUM = M1.DATUM AND V_ODHODU = 0                  GROUP BY DIETA' +
        '_ID                 ) > 0         THEN (SELECT DIETA_ID         ' +
        '      FROM memObrokiPrijave               WHERE DATUM = M1.DATUM' +
        ' AND V_ODHODU = 0              GROUP BY DIETA_ID               )' +
        '         ELSE 0       END    END AS DIETA_ID    FROM memObrokiPr' +
        'ijave M1   ) A ON A.DATUM = M.DATUM '
      ''
      ') D on D.DATUM = X.DATUM  '
      ''
      '                             ')
    Left = 936
    Top = 492
  end
  object dsPrijaveVSobi: TDataSource
    DataSet = sqlPrijaveVSobi
    Left = 161
    Top = 153
  end
  object sqlPrijaveVSobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      
        'select PREMESTITEV.PRIJAVA_ID, GOST.NAZIV, PRIJAVA.DAT_PRI, PRIJ' +
        'AVA.DAT_ODH'
      'from PREMESTITEV'
      'LEFT JOIN PRIJAVA ON PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '                     PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID'
      'LEFT JOIN GOST ON PRIJAVA.GOST_ID = GOST.GOST_ID'
      'where PRIJAVA.PRIJAVLJEN = '#39'D'#39' AND '
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.PROSTOR_ID = :Soba'
      '')
    Left = 50
    Top = 148
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Soba'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object FloatField1: TFloatField
      FieldName = 'PRIJAVA_ID'
      Origin = 'PRIJAVA_ID'
      Required = True
    end
    object sqlPrijaveVSobiNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 100
    end
    object sqlPrijaveVSobiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
      Origin = 'DAT_PRI'
      Required = True
    end
    object sqlPrijaveVSobiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
      Origin = 'DAT_ODH'
    end
  end
  object sqlDiete1: TFDQuery
    OnCalcFields = sqlStor_obrCalcFields
    IndexFieldNames = 'DIETA_ID'
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT * FROM ('
      'SELECT -1 AS DIETA_ID, '#39'Pobri'#353'i diete'#39' AS NAZIV FROM DUAL'
      'UNION ALL'
      'SELECT 0 AS DIETA_ID, '#39' '#39' AS NAZIV FROM DUAl ) X'
      'UNION ALL'
      'SELECT * FROM ('
      'SELECT DIETA_ID, NAZIV FROM DIETA ORDER BY NAZIV) Y')
    Left = 160
    Top = 423
    object FloatField2: TFloatField
      FieldName = 'DIETA_ID'
      Origin = 'DIETA_ID'
    end
    object StringField1: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 30
    end
  end
  object dsDiete1: TwwDataSource
    DataSet = sqlDiete1
    Left = 254
    Top = 427
  end
end
