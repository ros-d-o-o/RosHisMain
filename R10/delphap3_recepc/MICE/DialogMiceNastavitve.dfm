object dlgMiceNastavitve: TdlgMiceNastavitve
  Left = 0
  Top = 0
  Caption = 'MICE nastavitve'
  ClientHeight = 768
  ClientWidth = 1235
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pcNastavitve: TcxPageControl
    Left = 0
    Top = 0
    Width = 1235
    Height = 730
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    Properties.ActivePage = tbsPredlogeOpomb
    Properties.CustomButtons.Buttons = <>
    Properties.TabHeight = 30
    ClientRectBottom = 726
    ClientRectLeft = 4
    ClientRectRight = 1231
    ClientRectTop = 36
    object tbsTipStoritve: TcxTabSheet
      Caption = 'Tipi storitev'
      ImageIndex = 0
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdMiceTip: TcxGrid
        Left = 0
        Top = 36
        Width = 1227
        Height = 654
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnExit = grdMiceTipExit
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdMiceTip_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdMiceTip_tvCustomDrawCell
          OnSelectionChanged = grdMiceTip_tvSelectionChanged
          DataController.DataSource = dmMICE.dsTip
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DataController.OnDataChanged = grdMiceTip_tvDataControllerDataChanged
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdMiceTip_tvMICE_TIP_ID: TcxGridDBColumn
            Caption = 'ID'
            DataBinding.FieldName = 'MICE_TIP_ID'
            Options.Editing = False
          end
          object grdMiceTip_tvNAZIV: TcxGridDBColumn
            Caption = 'Naziv tipa storitve'
            DataBinding.FieldName = 'NAZIV'
          end
          object grdMiceTip_tvTIP: TcxGridDBColumn
            Caption = 'Tip storitve'
            DataBinding.FieldName = 'TIP'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'TIP_NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsTipBasic
            Width = 156
          end
          object grdMiceTip_tvPRIKAZ_NA_PLAHTI_DANE: TcxGridDBColumn
            Caption = 'Prikaz na plahti'
            DataBinding.FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.DisplayChecked = '1'
            Properties.DisplayUnchecked = '0'
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 100
          end
          object grdMiceTip_tvFAKTURA_DANE: TcxGridDBColumn
            Caption = 'Fakturanje'
            DataBinding.FieldName = 'FAKTURA_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
          end
          object grdMiceTip_tvSORT: TcxGridDBColumn
            Caption = 'Sort'
            DataBinding.FieldName = 'SORT'
          end
        end
        object grdMiceTip_lv: TcxGridLevel
          GridView = grdMiceTip_tv
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1227
        Height = 36
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object btTipStorDodaj: TcxButton
          Left = 3
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 0
          OnClick = btTipStorDodajClick
        end
        object btTipStorBrisi: TcxButton
          Left = 246
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 3
          OnClick = btTipStorBrisiClick
        end
        object btTipStorUredi: TcxButton
          Left = 84
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 1
          OnClick = btTipStorUrediClick
        end
        object btTipStorKopiraj: TcxButton
          Left = 165
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 20
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 2
          OnClick = btTipStorKopirajClick
        end
      end
    end
    object tbsStoritve: TcxTabSheet
      Caption = 'Storitve'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlMiceStoritveTop: TPanel
        Left = 0
        Top = 0
        Width = 1227
        Height = 36
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 331
          Top = 10
          Width = 69
          Height = 16
          Caption = 'Tip storitve:'
        end
        object btStorDodaj: TcxButton
          Left = 3
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 0
          OnClick = btStorDodajClick
        end
        object btStorBrisi: TcxButton
          Left = 246
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 3
          OnClick = btStorBrisiClick
        end
        object btStorUredi: TcxButton
          Left = 84
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 1
          OnClick = btStorUrediClick
        end
        object cbTip: TcxLookupComboBox
          Left = 406
          Top = 6
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'MICE_TIP_ID'
          Properties.ListColumns = <
            item
              FieldName = 'NAZIV'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmMICE.dsTip
          Properties.OnChange = cbTipPropertiesChange
          StyleFocused.Color = clHighlightText
          TabOrder = 4
          Width = 273
        end
        object btStorKopiraj: TcxButton
          Left = 165
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 20
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 2
          OnClick = btStorKopirajClick
        end
      end
      object grdMiceStoritve: TcxGrid
        Left = 0
        Top = 36
        Width = 1227
        Height = 360
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnExit = grdMiceStoritveExit
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdMiceStoritve_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdMiceStoritve_tvCustomDrawCell
          OnFocusedRecordChanged = grdMiceStoritve_tvFocusedRecordChanged
          OnInitEdit = grdMiceStoritve_tvInitEdit
          DataController.DataSource = dmMICE.dsStoritveNast
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          FilterRow.InfoText = 'Vnesite kriterije iskanja'
          FilterRow.Visible = True
          FilterRow.ApplyChanges = fracImmediately
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdMiceStoritve_tvMICE_VIR_ID: TcxGridDBColumn
            Caption = 'ID'
            DataBinding.FieldName = 'MICE_VIR_ID'
            Options.Editing = False
            Width = 42
          end
          object grdMiceStoritve_tvMICE_TIP_ID: TcxGridDBColumn
            Caption = 'Tip storitve'
            DataBinding.FieldName = 'MICE_TIP_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'MICE_TIP_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmMICE.dsTip
            Width = 122
          end
          object grdMiceStoritve_tvNAZIV: TcxGridDBColumn
            Caption = 'Naziv'
            DataBinding.FieldName = 'NAZIV'
            Width = 200
          end
          object grdMiceStoritve_tvTARIFA_ID: TcxGridDBColumn
            Caption = 'Tarifa'
            DataBinding.FieldName = 'TARIFA_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'TARIFA_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmTarifa.dsTarifa
            Width = 150
          end
          object grdMiceStoritve_tvKONTO_ID: TcxGridDBColumn
            Caption = 'Konto'
            DataBinding.FieldName = 'KONTO_ID'
            Width = 90
          end
          object grdMiceStoritve_tvDESTINACIJA_ID: TcxGridDBColumn
            Caption = 'Destinacija'
            DataBinding.FieldName = 'DESTINACIJA_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'DESTINACIJA_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmMICE.dsDestinacijeAll
            Properties.OnEditValueChanged = grdMiceStoritve_tvDESTINACIJA_IDPropertiesEditValueChanged
            OnGetProperties = grdMiceStoritve_tvDESTINACIJA_IDGetProperties
            Width = 157
          end
          object grdMiceStoritve_tvSTRM_ID: TcxGridDBColumn
            Caption = 'Str. mesto'
            DataBinding.FieldName = 'STRM_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'STRM_ID'
            Properties.ListColumns = <
              item
                Caption = 'Naziv STRM'
                FieldName = 'NAZIV'
              end
              item
                Caption = 'STRM ID'
                FieldName = 'STRM_ID'
              end
              item
                Caption = 'DESTINACIJA_ID'
                MinWidth = 0
                Width = 0
                FieldName = 'DESTINACIJA_ID'
              end
              item
                Caption = 'Tip str. mesta'
                FieldName = 'TIP_STR_MESTO_NAZIV'
              end>
            Properties.ListSource = dmMICE.dsStrMestoAll
            OnGetProperties = grdMiceStoritve_tvSTRM_IDGetProperties
            Width = 225
          end
          object grdMiceStoritve_tvCENA: TcxGridDBColumn
            Caption = 'Cena'
            DataBinding.FieldName = 'CENA'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            Width = 60
          end
          object grdMiceStoritve_tvPONUDBA_DANE: TcxGridDBColumn
            Caption = 'Ponudba'
            DataBinding.FieldName = 'PONUDBA_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 55
          end
          object grdMiceStoritve_tvFAKTURA_DANE: TcxGridDBColumn
            Caption = 'Faktura'
            DataBinding.FieldName = 'FAKTURA_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 55
          end
          object grdMiceStoritve_tvPOPUST_DANE: TcxGridDBColumn
            Caption = 'Popust'
            DataBinding.FieldName = 'POPUST_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 55
          end
          object grdMiceStoritve_tvDN_DANE: TcxGridDBColumn
            Caption = 'Delovni nalog'
            DataBinding.FieldName = 'DN_DANE'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 82
          end
          object grdMiceStoritve_tvV_UPORABI: TcxGridDBColumn
            Caption = 'V uporabi'
            DataBinding.FieldName = 'V_UPORABI'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            Width = 64
          end
          object grdMiceStoritve_tvST_NA_VOLJO: TcxGridDBColumn
            Caption = 'Koli'#269'ina'
            DataBinding.FieldName = 'ST_NA_VOLJO'
            HeaderHint = 'Koliko enot je lahko na voljo v dolo'#269'enem '#269'asovnem obdobju'
          end
          object grdMiceStoritve_tvSORT: TcxGridDBColumn
            Caption = 'Sort'
            DataBinding.FieldName = 'SORT'
          end
        end
        object grdMiceStoritve_lv: TcxGridLevel
          GridView = grdMiceStoritve_tv
        end
      end
      object pnlMiceStoritveOpombe: TPanel
        Left = 0
        Top = 404
        Width = 1227
        Height = 286
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 2
        object pnlMiceStoritveOpombeTop: TPanel
          Left = 0
          Top = 0
          Width = 1227
          Height = 32
          Align = alTop
          BevelOuter = bvNone
          Color = 12477460
          ParentBackground = False
          TabOrder = 0
          object Label4: TLabel
            Left = 4
            Top = 8
            Width = 181
            Height = 16
            Caption = 'PRIVZETE PREDLOGE OPOMB:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clHighlightText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btMiceVrDodajOp: TcxButton
            Left = 198
            Top = 3
            Width = 202
            Height = 25
            Caption = 'Dodaj opombo iz predloge'
            DropDownMenu = pmOpombePredloga
            Kind = cxbkOfficeDropDown
            OptionsImage.ImageIndex = 0
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            OptionsImage.Margin = 5
            OptionsImage.Spacing = 5
            TabOrder = 0
            TabStop = False
          end
        end
        object pnlMiceStoritveOpombeHTML: TPanel
          Left = 0
          Top = 32
          Width = 1227
          Height = 254
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          OnExit = pnlMiceStoritveOpombeHTMLExit
          object pcStoritveOpomba: TPageControl
            Left = 0
            Top = 0
            Width = 1227
            Height = 254
            ActivePage = tsStorOpOpomba1
            Align = alClient
            TabOrder = 0
            object tsStorOpOpomba1: TTabSheet
              Caption = 'Opomba 1'
            end
            object tsStorOpOpomba2: TTabSheet
              Caption = 'Opomba 2'
              ImageIndex = 1
            end
          end
        end
      end
      object cxSplitter2: TcxSplitter
        Left = 0
        Top = 396
        Width = 1227
        Height = 8
        Cursor = crHandPoint
        ParentCustomHint = False
        HotZoneClassName = 'TcxSimpleStyle'
        AlignSplitter = salTop
        AllowHotZoneDrag = False
        PositionAfterOpen = 581
        Control = grdMiceStoritve
        Color = clGradientActiveCaption
        ShowHint = True
        ParentColor = False
        ParentShowHint = False
        ExplicitWidth = 8
      end
    end
    object tbsLokacije: TcxTabSheet
      Caption = 'Lokacije'
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 1227
        Height = 36
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label5: TLabel
          Left = 335
          Top = 10
          Width = 65
          Height = 16
          Caption = 'Str. mesto:'
        end
        object btLokacijeDodaj: TcxButton
          Left = 3
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 0
          OnClick = btLokacijeDodajClick
        end
        object btLokacijeBrisi: TcxButton
          Left = 246
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 3
          OnClick = btLokacijeBrisiClick
        end
        object btLokacijeUredi: TcxButton
          Left = 84
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 1
          OnClick = btLokacijeUrediClick
        end
        object btLokacijeKopiraj: TcxButton
          Left = 165
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 20
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 2
          OnClick = btLokacijeKopirajClick
        end
        object cbStrMesto: TcxLookupComboBox
          Left = 406
          Top = 6
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'STRM_ID'
          Properties.ListColumns = <
            item
              Caption = 'Naziv STRM'
              FieldName = 'NAZIV'
            end
            item
              Caption = 'STRM ID'
              FieldName = 'STRM_ID'
            end
            item
              Caption = 'Destinacija ID'
              FieldName = 'DESTINACIJA_ID'
            end
            item
              Caption = 'Tip str. mesta'
              FieldName = 'TIP_STR_MESTO_NAZIV'
            end>
          Properties.ListSource = dmMICE.dsStrMestoAll
          Properties.OnChange = cbStrMestoPropertiesChange
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.Color = clHighlightText
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 4
          Width = 375
        end
      end
      object grdLokacije: TcxGrid
        Left = 0
        Top = 36
        Width = 1227
        Height = 654
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnExit = grdLokacijeExit
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdLokacije_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdLokacije_tvCustomDrawCell
          OnInitEdit = grdLokacije_tvInitEdit
          OnSelectionChanged = grdLokacije_tvSelectionChanged
          DataController.DataSource = dmMICE.dsLokacijaNast
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DataController.OnDataChanged = grdLokacije_tvDataControllerDataChanged
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdLokacije_tvMICE_LOKACIJA_ID: TcxGridDBColumn
            Caption = 'ID'
            DataBinding.FieldName = 'MICE_LOKACIJA_ID'
            Options.Editing = False
          end
          object grdLokacije_tvDESTINACIJA_ID: TcxGridDBColumn
            Caption = 'Destinacija'
            DataBinding.FieldName = 'DESTINACIJA_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'DESTINACIJA_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmMICE.dsDestinacijeAll
            Properties.OnEditValueChanged = grdLokacije_tvDESTINACIJA_IDPropertiesEditValueChanged
            OnGetProperties = grdLokacije_tvDESTINACIJA_IDGetProperties
            Width = 167
          end
          object grdLokacije_tvSTRM_ID: TcxGridDBColumn
            Caption = 'Str. mesto'
            DataBinding.FieldName = 'STRM_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'STRM_ID'
            Properties.ListColumns = <
              item
                Caption = 'Naziv STRM'
                FieldName = 'NAZIV'
              end
              item
                Caption = 'STRM ID'
                FieldName = 'STRM_ID'
              end
              item
                MinWidth = 0
                Width = 0
                FieldName = 'DESTINACIJA_ID'
              end
              item
                Caption = 'Tip str. mesta'
                FieldName = 'TIP_STR_MESTO_NAZIV'
              end>
            Properties.ListSource = dmMICE.dsStrMestoAll
            OnGetProperties = grdLokacije_tvSTRM_IDGetProperties
            Width = 299
          end
          object grdLokacije_tvNAZIV: TcxGridDBColumn
            Caption = 'Naziv lokacije'
            DataBinding.FieldName = 'NAZIV'
            Width = 582
          end
          object grdLokacije_tvV_UPORABI: TcxGridDBColumn
            Caption = 'V uporabi'
            DataBinding.FieldName = 'V_UPORABI'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
          end
        end
        object strMesto_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmMICE.dsStrMesto
          DataController.KeyFieldNames = 'STRM_ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          object strMesto_tvSTRM_ID: TcxGridDBColumn
            Caption = 'Str. mesto ID'
            DataBinding.FieldName = 'STRM_ID'
          end
          object strMesto_tvNAZIV: TcxGridDBColumn
            Caption = 'Naziv'
            DataBinding.FieldName = 'NAZIV'
          end
          object strMesto_tvTIP_STR_MESTO: TcxGridDBColumn
            Caption = 'Tip str. mesta ID'
            DataBinding.FieldName = 'TIP_STR_MESTO'
          end
          object strMesto_tvTIP_STR_MESTO_NAZIV: TcxGridDBColumn
            Caption = 'Tip str. mesta'
            DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
          end
        end
        object grdLokacije_lv: TcxGridLevel
          GridView = grdLokacije_tv
        end
      end
    end
    object tbsTipiPostavitev: TcxTabSheet
      Caption = 'Tipi postavitev'
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdTipPost: TcxGrid
        Left = 0
        Top = 36
        Width = 1227
        Height = 654
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnExit = grdTipPostExit
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdTipPost_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdLokacije_tvCustomDrawCell
          OnInitEdit = grdLokacije_tvInitEdit
          OnSelectionChanged = grdTipPost_tvSelectionChanged
          DataController.DataSource = dmMICE.dsTipPostNast
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DataController.OnDataChanged = grdLokacije_tvDataControllerDataChanged
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdTipPost_tvMICE_NASTAVITEV_AI: TcxGridDBColumn
            DataBinding.FieldName = 'MICE_NASTAVITEV_AI'
            Visible = False
          end
          object grdTipPost_tvTIP_NAST: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_NAST'
            Visible = False
          end
          object grdTipPost_tvDESTINACIJA_ID: TcxGridDBColumn
            Caption = 'Destinacija'
            DataBinding.FieldName = 'DESTINACIJA_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'DESTINACIJA_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListSource = dmMICE.dsDestinacijeAll
            Visible = False
            Width = 167
          end
          object grdTipPost_tvSTRM_ID: TcxGridDBColumn
            Caption = 'Str. mesto'
            DataBinding.FieldName = 'STRM_ID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'STRM_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end
              item
                FieldName = 'STRM_ID'
              end
              item
                FieldName = 'DESTINACIJA_ID'
              end
              item
                FieldName = 'TIP_STR_MESTO_NAZIV'
              end>
            Properties.ListSource = dmMICE.dsStrMestoAll
            Visible = False
            Width = 299
          end
          object grdTipPost_tvNAZIV: TcxGridDBColumn
            Caption = 'Opis tipa postavitve'
            DataBinding.FieldName = 'NAZIV'
            Width = 323
          end
          object grdTipPost_tvV_UPORABI: TcxGridDBColumn
            Caption = 'V uporabi'
            DataBinding.FieldName = 'V_UPORABI'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
          end
          object grdTipPost_tvSORT: TcxGridDBColumn
            Caption = 'Sort'
            DataBinding.FieldName = 'SORT'
          end
        end
        object cxGridDBTableView2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmMICE.dsStrMesto
          DataController.KeyFieldNames = 'STRM_ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          object cxGridDBColumn6: TcxGridDBColumn
            Caption = 'Str. mesto ID'
            DataBinding.FieldName = 'STRM_ID'
          end
          object cxGridDBColumn7: TcxGridDBColumn
            Caption = 'Naziv'
            DataBinding.FieldName = 'NAZIV'
          end
          object cxGridDBColumn8: TcxGridDBColumn
            Caption = 'Tip str. mesta ID'
            DataBinding.FieldName = 'TIP_STR_MESTO'
          end
          object cxGridDBColumn9: TcxGridDBColumn
            Caption = 'Tip str. mesta'
            DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
          end
        end
        object grdTipPost_lv: TcxGridLevel
          GridView = grdTipPost_tv
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 1227
        Height = 36
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object Label2: TLabel
          Left = 335
          Top = 10
          Width = 65
          Height = 16
          Caption = 'Str. mesto:'
          Visible = False
        end
        object btTipPostDodaj: TcxButton
          Left = 3
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 0
          OnClick = btTipPostDodajClick
        end
        object btTipPostBrisi: TcxButton
          Left = 246
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 3
          OnClick = btTipPostBrisiClick
        end
        object btTipPostUredi: TcxButton
          Left = 84
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 1
          OnClick = btTipPostUrediClick
        end
        object btTipPostKopiraj: TcxButton
          Left = 165
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 20
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 2
          OnClick = btTipPostKopirajClick
        end
        object cbTipPostStrMesto: TcxLookupComboBox
          Left = 406
          Top = 6
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'STRM_ID'
          Properties.ListColumns = <
            item
              Caption = 'Naziv STRM'
              FieldName = 'NAZIV'
            end
            item
              Caption = 'STRM ID'
              FieldName = 'STRM_ID'
            end
            item
              Caption = 'Destinacija ID'
              FieldName = 'DESTINACIJA_ID'
            end
            item
              Caption = 'Tip str. mesta'
              FieldName = 'TIP_STR_MESTO_NAZIV'
            end>
          Properties.ListSource = dmMICE.dsStrMestoAll
          Properties.OnChange = cbTipPostStrMestoPropertiesChange
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.Color = clHighlightText
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 4
          Visible = False
          Width = 375
        end
      end
    end
    object tbsPredlogeOpomb: TcxTabSheet
      Caption = 'Predloge opomb'
      ImageIndex = 4
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 1227
        Height = 36
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label3: TLabel
          Left = 335
          Top = 10
          Width = 65
          Height = 16
          Caption = 'Str. mesto:'
          Visible = False
        end
        object btPredOpDodaj: TcxButton
          Left = 3
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Dodaj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 0
          OnClick = btPredOpDodajClick
        end
        object btPredOpBrisi: TcxButton
          Left = 246
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Bri'#353'i'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 7
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 3
          OnClick = btPredOpBrisiClick
        end
        object btPredOpUredi: TcxButton
          Left = 84
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Uredi'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 6
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 1
          OnClick = btPredOpUrediClick
        end
        object btPredOpKopiraj: TcxButton
          Left = 165
          Top = 5
          Width = 75
          Height = 25
          Caption = 'Kopiraj'
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 20
          OptionsImage.Images = frmStyles.ikoneOffice16
          TabOrder = 2
          OnClick = btPredOpKopirajClick
        end
        object cbbtPredOpStrMesto: TcxLookupComboBox
          Left = 406
          Top = 6
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'STRM_ID'
          Properties.ListColumns = <
            item
              Caption = 'Naziv STRM'
              FieldName = 'NAZIV'
            end
            item
              Caption = 'STRM ID'
              FieldName = 'STRM_ID'
            end
            item
              Caption = 'Destinacija ID'
              FieldName = 'DESTINACIJA_ID'
            end
            item
              Caption = 'Tip str. mesta'
              FieldName = 'TIP_STR_MESTO_NAZIV'
            end>
          Properties.ListSource = dmMICE.dsStrMestoAll
          Properties.OnChange = cbTipPostStrMestoPropertiesChange
          Style.LookAndFeel.ScrollbarMode = sbmClassic
          StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
          StyleFocused.Color = clHighlightText
          StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
          StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
          StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
          TabOrder = 4
          Visible = False
          Width = 375
        end
      end
      object grdMicePredlOp: TcxGrid
        Left = 0
        Top = 36
        Width = 1227
        Height = 324
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnExit = grdTipPostExit
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdMicePredlOp_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdMicePredlOp_tvCustomDrawCell
          OnEditing = grdMicePredlOp_tvEditing
          OnFocusedRecordChanged = grdMicePredlOp_tvFocusedRecordChanged
          OnInitEdit = grdLokacije_tvInitEdit
          DataController.DataSource = dmMICE.dsPredlOpNast
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DataController.OnDataChanged = grdLokacije_tvDataControllerDataChanged
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdMicePredlOp_tvMICE_NASTAVITEV_AI: TcxGridDBColumn
            DataBinding.FieldName = 'MICE_NASTAVITEV_AI'
            Visible = False
          end
          object grdMicePredlOp_tvTIP_NAST: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_NAST'
            Visible = False
          end
          object grdMicePredlOp_tvDESTINACIJA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DESTINACIJA_ID'
            Visible = False
          end
          object grdMicePredlOp_tvSTRM_ID: TcxGridDBColumn
            DataBinding.FieldName = 'STRM_ID'
            Visible = False
          end
          object grdMicePredlOp_tvFILTER1: TcxGridDBColumn
            Caption = 'Vrsta opombe'
            DataBinding.FieldName = 'FILTER1'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'VRSTA_NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsVrstaOpombe
            Width = 186
          end
          object grdMicePredlOp_tvFILTER2: TcxGridDBColumn
            Caption = 'Tip storitve'
            DataBinding.FieldName = 'FILTER2'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'MICE_TIP_ID'
            Properties.ListColumns = <
              item
                FieldName = 'NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsTipAll
            Width = 200
          end
          object grdMicePredlOp_tvNAZIV: TcxGridDBColumn
            Caption = 'Naziv predloge'
            DataBinding.FieldName = 'NAZIV'
            Width = 441
          end
          object grdMicePredlOp_tvV_UPORABI: TcxGridDBColumn
            Caption = 'V uporabi'
            DataBinding.FieldName = 'V_UPORABI'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
          end
          object grdMicePredlOp_tvSORT: TcxGridDBColumn
            Caption = 'Sort'
            DataBinding.FieldName = 'SORT'
          end
        end
        object cxGridDBTableView3: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmMICE.dsStrMesto
          DataController.KeyFieldNames = 'STRM_ID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          object cxGridDBColumn12: TcxGridDBColumn
            Caption = 'Str. mesto ID'
            DataBinding.FieldName = 'STRM_ID'
          end
          object cxGridDBColumn13: TcxGridDBColumn
            Caption = 'Naziv'
            DataBinding.FieldName = 'NAZIV'
          end
          object cxGridDBColumn14: TcxGridDBColumn
            Caption = 'Tip str. mesta ID'
            DataBinding.FieldName = 'TIP_STR_MESTO'
          end
          object cxGridDBColumn15: TcxGridDBColumn
            Caption = 'Tip str. mesta'
            DataBinding.FieldName = 'TIP_STR_MESTO_NAZIV'
          end
        end
        object grdMicePredlOp_lv: TcxGridLevel
          GridView = grdMicePredlOp_tv
        end
      end
      object pnlPredOpHTML: TPanel
        Left = 0
        Top = 368
        Width = 1227
        Height = 322
        Align = alClient
        TabOrder = 2
        OnExit = pnlPredOpHTMLExit
      end
      object cxSplitter1: TcxSplitter
        Left = 0
        Top = 360
        Width = 1227
        Height = 8
        Cursor = crHandPoint
        ParentCustomHint = False
        HotZoneClassName = 'TcxSimpleStyle'
        AlignSplitter = salTop
        AllowHotZoneDrag = False
        PositionAfterOpen = 581
        Control = grdMicePredlOp
        Color = clGradientActiveCaption
        ShowHint = True
        ParentColor = False
        ParentShowHint = False
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 730
    Width = 1235
    Height = 38
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1235
      38)
    object btZapri: TcxButton
      Left = 1144
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 14
      OptionsImage.Images = frmStyles.ikoneOffice16
      TabOrder = 0
      OnClick = btZapriClick
    end
  end
  object sqlTipBasic: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT 0.0 AS ID, '#39'Neaktivno'#39' AS TIP_NAZIV FROM DUAL'
      'UNION SELECT 1.0 AS ID, '#39'Prostori'#39' AS TIP_NAZIV FROM DUAL'
      'UNION SELECT 2.0 AS ID, '#39'Gastro'#39' FROM DUAL'
      'UNION SELECT 3.0 AS ID, '#39'Oprema'#39' FROM DUAL'
      'UNION SELECT 4.0 AS ID, '#39'Zunanje storitve'#39' FROM DUAL'
      'UNION SELECT 99.0 AS ID, '#39'Ostalo'#39' FROM DUAL'
      'ORDER BY ID')
    Left = 1028
    Top = 136
    object sqlTipBasicID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object sqlTipBasicTIP_NAZIV: TStringField
      FieldName = 'TIP_NAZIV'
      Origin = 'TIP_NAZIV'
      Size = 16
    end
  end
  object cxEditRepository1: TcxEditRepository
    Left = 924
    Top = 203
    PixelsPerInch = 96
    object cxEditRepository1TextItem1: TcxEditRepositoryTextItem
    end
  end
  object dsTipBasic: TDataSource
    DataSet = sqlTipBasic
    Left = 1028
    Top = 188
  end
  object sqlVrstaOpombe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT 0.0 AS ID, '#39'VSE VRSTE OPOMB'#39' AS VRSTA_NAZIV FROM DUAL'
      
        'UNION SELECT 1.0 AS ID, '#39'OPOMBA ZA GLAVO DOGODKA'#39' AS VRSTA_NAZIV' +
        ' FROM DUAL'
      'UNION SELECT 2.0 AS ID, '#39'OPOMBA ZA STORITEV'#39' FROM DUAL'
      'ORDER BY ID')
    Left = 1148
    Top = 136
    object sqlVrstaOpombeID: TFloatField
      FieldName = 'ID'
      Origin = 'ID'
    end
    object sqlVrstaOpombeVRSTA_NAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'VRSTA_NAZIV'
      Origin = 'VRSTA_NAZIV'
      Size = 25
    end
  end
  object dsVrstaOpombe: TDataSource
    DataSet = sqlVrstaOpombe
    Left = 1148
    Top = 188
  end
  object pmOpombePredloga: TPopupMenu
    Left = 921
    Top = 138
    object pmOpombepredlogaNASLOV: TMenuItem
      Caption = '>>Naslov<<'
    end
    object MenuItem11: TMenuItem
      Caption = '-'
    end
    object M1: TMenuItem
      Caption = 'M1'
      GroupIndex = 1
    end
    object M2: TMenuItem
      Caption = 'M2'
      GroupIndex = 1
    end
  end
  object sqlTipAll: TFDQuery
    CachedUpdates = True
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'MICE_TIP_ID'
    SQL.Strings = (
      'SELECT * FROM MICE_TIP '
      'ORDER BY MICE_TIP_ID')
    Left = 782
    Top = 140
    object sqlTipAllMICE_TIP_ID: TFloatField
      FieldName = 'MICE_TIP_ID'
      Origin = 'MICE_TIP_ID'
      Required = True
    end
    object sqlTipAllNAZIV: TStringField
      FieldName = 'NAZIV'
      Origin = 'NAZIV'
      Size = 80
    end
    object sqlTipAllTIP: TFloatField
      FieldName = 'TIP'
      Origin = 'TIP'
    end
    object sqlTipAllPRIKAZ_NA_PLAHTI_DANE: TFloatField
      FieldName = 'PRIKAZ_NA_PLAHTI_DANE'
      Origin = 'PRIKAZ_NA_PLAHTI_DANE'
    end
    object sqlTipAllFAKTURA_DANE: TFloatField
      FieldName = 'FAKTURA_DANE'
      Origin = 'FAKTURA_DANE'
    end
    object sqlTipAllSORT: TFloatField
      FieldName = 'SORT'
      Origin = '"SORT"'
    end
  end
  object dsTipAll: TDataSource
    DataSet = sqlTipAll
    Left = 783
    Top = 196
  end
end
