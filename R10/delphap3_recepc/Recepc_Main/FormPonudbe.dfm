object frmPonudbe: TfrmPonudbe
  Left = 28
  Top = 92
  ActiveControl = pnl_zasedenost
  Caption = 'Ponudbe'
  ClientHeight = 689
  ClientWidth = 1399
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 242
    Top = 604
    Width = 3
    Height = 13
    Caption = 'I'
  end
  object grd: TcxGrid
    Left = 0
    Top = 379
    Width = 1399
    Height = 275
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = cxcbsNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfOffice11
    object grdw: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPonudbe
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Images = frmStylesRcp.IkoneRcp
      OptionsBehavior.ShowHourglassCursor = False
      OptionsCustomize.ColumnGrouping = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.GroupByBox = False
      OptionsView.GroupRowStyle = grsOffice11
      OptionsView.GroupSummaryLayout = gslAlignWithColumnsAndDistribute
      OptionsView.Indicator = True
      Styles.Selection = frmStylesRcp.styleCxGridSelection
      object grdwcponudba: TcxGridDBColumn
        Caption = 'Pon.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'Ponudba'
            Default = True
            ImageIndex = 292
            Hint = 'Izdelaj ponudbo'
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.IncrementalSearch = False
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwcponudbaPropertiesButtonClick
        HeaderHint = 'Ponudba'
        MinWidth = 50
        Options.Filtering = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.ShowEditButtons = isebAlways
        Options.GroupFooters = False
        Options.Grouping = False
        Options.HorzSizing = False
        Options.Moving = False
        Options.Sorting = False
        Width = 50
      end
      object grdwcrezervacija: TcxGridDBColumn
        Caption = 'Rez.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'Rezerviraj'
            Default = True
            ImageIndex = 290
            Hint = 'Rezerviraj'
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwcrezervacijaPropertiesButtonClick
        HeaderHint = 'Rezervacija'
        MinWidth = 50
        Options.Filtering = False
        Options.IgnoreTimeForFiltering = False
        Options.IncSearch = False
        Options.FilteringFilteredItemsList = False
        Options.FilteringMRUItemsList = False
        Options.FilteringPopup = False
        Options.FilteringPopupMultiSelect = False
        Options.ShowEditButtons = isebAlways
        Options.GroupFooters = False
        Options.Grouping = False
        Options.HorzSizing = False
        Options.Moving = False
        Options.Sorting = False
        Width = 50
      end
      object grdwDEST: TcxGridDBColumn
        DataBinding.FieldName = 'DEST'
        Width = 66
      end
      object grdwNAZIV_OBRAT: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_OBRAT'
        MinWidth = 30
        Options.Editing = False
        Width = 180
      end
      object grdwNATIV_TIP_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'NATIV_TIP_PROSTORA'
        Options.Editing = False
        Width = 84
      end
      object grdwSERVICE: TcxGridDBColumn
        Caption = 'Postre'#382'ba'
        DataBinding.FieldName = 'SERVICE'
        Options.Editing = False
        Width = 70
      end
      object grdwOpisStor: TcxGridDBColumn
        Caption = 'Opis S.'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'Opis Stor.'
            Default = True
            ImageIndex = 342
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwOpisStorPropertiesButtonClick
        HeaderHint = 'Opis storitve'
        Options.ShowEditButtons = isebAlways
        Width = 53
      end
      object grdwSTORITEV_ID: TcxGridDBColumn
        DataBinding.FieldName = 'STORITEV_ID'
        Options.Editing = False
      end
      object grdwNAZIV_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_STORITVE'
        Options.Editing = False
      end
      object grdwCENA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA'
        Options.Editing = False
      end
      object grdwCENA_IZ_CENIKA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA_IZ_CENIKA'
        Options.Editing = False
      end
      object grdwVrednost: TcxGridDBColumn
        DataBinding.FieldName = 'Vrednost'
        Options.Editing = False
      end
      object grdwCENIK_OPIS: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK_OPIS'
        Options.Editing = False
        Width = 173
      end
      object grdwpaket: TcxGridDBColumn
        Caption = 'Cenik info'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = 'Informacije o Ceniku'
            Default = True
            ImageIndex = 342
            Hint = 'Informacije o Ceniku'
            Kind = bkGlyph
          end>
        Properties.HideSelection = False
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdwpaketPropertiesButtonClick
        HeaderHint = 'Informacije o Ceniku'
        MinWidth = 50
        Options.ShowEditButtons = isebAlways
        Width = 67
      end
      object grdwVELJA_OD: TcxGridDBColumn
        DataBinding.FieldName = 'VELJA_OD'
        Options.Editing = False
      end
      object grdwVELJA_DO: TcxGridDBColumn
        DataBinding.FieldName = 'VELJA_DO'
        Options.Editing = False
      end
      object grdwPROSTIH: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTIH'
        Options.Editing = False
      end
      object grdwMIN_OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'MIN_OSEB'
        Visible = False
        Options.Editing = False
      end
      object grdwMAX_OSEB: TcxGridDBColumn
        DataBinding.FieldName = 'MAX_OSEB'
        Visible = False
        Options.Editing = False
      end
      object grdwOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwPOGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwPARTNER_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PARTNER_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwVRSTA_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_STORITVE'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwCENIK_AI: TcxGridDBColumn
        DataBinding.FieldName = 'CENIK_AI'
        Visible = False
        Options.Editing = False
      end
      object grdwCENA_NA_SOBO: TcxGridDBColumn
        Caption = 'Cena/sobo'
        DataBinding.FieldName = 'CENA_NA_SOBO'
        Visible = False
        Options.Editing = False
      end
      object grdwKATEGORIJA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'KATEGORIJA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwSKUPINA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'SKUPINA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwLEGA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'LEGA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwOBROKI: TcxGridDBColumn
        DataBinding.FieldName = 'OBROKI'
        Visible = False
        Options.Editing = False
      end
      object grdwHOTEL_ID: TcxGridDBColumn
        DataBinding.FieldName = 'HOTEL_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_GOST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_GOST_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PROGRAM_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROGRAM_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwTIP_PK_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PK_ID'
        Visible = False
        Options.Editing = False
      end
      object grdwKOL_PAKET: TcxGridDBColumn
        DataBinding.FieldName = 'KOL_PAKET'
        Visible = False
        Options.Editing = False
      end
    end
    object grdLevel1: TcxGridLevel
      GridView = grdw
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 54
    Width = 1399
    Height = 325
    Align = alTop
    TabOrder = 0
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 660
      Height = 289
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object pnlCenik: TRzPanel
        Left = 0
        Top = 261
        Width = 660
        Height = 28
        Align = alBottom
        BorderOuter = fsNone
        Color = 15987699
        TabOrder = 4
        Transparent = True
        object Label11: TLabel
          Left = 7
          Top = 4
          Width = 90
          Height = 16
          Caption = 'Individualni c. +'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object cbPog: TcxCheckBox
          Left = 110
          Top = 1
          Caption = 'Pogodbe'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 0
          Transparent = True
        end
        object cbSkup: TcxCheckBox
          Left = 227
          Top = 1
          Caption = 'Skupinski ceniki'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 1
          Transparent = True
        end
        object cbRazsiri: TcxCheckBox
          Left = 523
          Top = 1
          Caption = 'Raz'#353'irjena ponudba'
          ParentFont = False
          State = cbsChecked
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 3
          Transparent = True
        end
        object cbPonudbe: TcxCheckBox
          Left = 375
          Top = 1
          Caption = 'Ceniki v ponudbi'
          ParentFont = False
          State = cbsChecked
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -13
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.LookAndFeel.Kind = lfOffice11
          Style.LookAndFeel.SkinName = 'Office2010Blue'
          Style.IsFontAssigned = True
          StyleDisabled.LookAndFeel.Kind = lfOffice11
          StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
          StyleFocused.LookAndFeel.Kind = lfOffice11
          StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
          StyleHot.LookAndFeel.Kind = lfOffice11
          StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
          TabOrder = 2
          Transparent = True
        end
      end
      object RzGroupBox1: TRzGroupBox
        Left = 362
        Top = 0
        Width = 181
        Height = 261
        Align = alLeft
        Caption = 'Nastanitev '
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = []
        Color = 15987699
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        GroupStyle = gsBanner
        ParentFont = False
        TabOrder = 2
        Transparent = True
        DesignSize = (
          181
          261)
        object grdtipnast: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object grdtipnastW: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grdtipnastWCustomDrawCell
            DataController.DataSource = dsskupine
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
            OptionsView.ScrollBars = ssNone
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = frmStylesRcp.styleCxGridSelection
            object grdtipnastWSKUPINA_ID: TcxGridDBColumn
              DataBinding.FieldName = 'SKUPINA_ID'
              Visible = False
              Options.Filtering = False
            end
            object grdtipnastWSKUPINA_NAZIV: TcxGridDBColumn
              Caption = 'TIP NASTANITVE'
              DataBinding.FieldName = 'SKUPINA_NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grdtipnastWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taRightJustify
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object cxGridLevel2: TcxGridLevel
            GridView = grdtipnastW
          end
        end
        object cxButton3: TcxButton
          Left = 135
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 380
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = cxButton3Click
        end
        object cxButton4: TcxButton
          Left = 157
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 381
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = cxButton4Click
        end
      end
      object RzGroupBox2: TRzGroupBox
        Left = 181
        Top = 0
        Width = 181
        Height = 261
        Align = alLeft
        Caption = 'Hotel'
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = []
        Color = 15987699
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        GroupStyle = gsBanner
        ParentFont = False
        TabOrder = 1
        Transparent = True
        DesignSize = (
          181
          261)
        object grdnastanitev: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object grdnastanitevW: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grdnastanitevWCustomDrawCell
            DataController.DataSource = dshoteli
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
            OptionsView.ScrollBars = ssNone
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = frmStylesRcp.styleCxGridSelection
            object grdnastanitevWHOTEL_ID: TcxGridDBColumn
              DataBinding.FieldName = 'HOTEL_ID'
              Visible = False
              Options.Editing = False
            end
            object grdnastanitevWHOTEL_NAZIV: TcxGridDBColumn
              Caption = 'NASTANITEV'
              DataBinding.FieldName = 'HOTEL_NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grdnastanitevWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taRightJustify
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cxGridDBTableView1IPropertiesChange
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = grdnastanitevW
          end
        end
        object cxButton1: TcxButton
          Left = 135
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 380
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = cxButton1Click
        end
        object cxButton2: TcxButton
          Left = 157
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 381
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = cxButton2Click
        end
      end
      object RzGroupBox3: TRzGroupBox
        Left = 0
        Top = 0
        Width = 181
        Height = 261
        Align = alLeft
        Caption = 'Destinacija '
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = []
        Color = 15987699
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        GroupStyle = gsBanner
        ParentFont = False
        TabOrder = 0
        Transparent = True
        VisualStyle = vsClassic
        DesignSize = (
          181
          261)
        object grddestinac: TcxGrid
          Left = 2
          Top = 24
          Width = 175
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object grddestinacW: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grddestinacWCustomDrawCell
            DataController.DataSource = dsdest
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
            OptionsView.ScrollBars = ssNone
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = frmStylesRcp.styleCxGridSelection
            object grddestinacWDESTINACIJA_ID: TcxGridDBColumn
              DataBinding.FieldName = 'DESTINACIJA_ID'
              Visible = False
              Options.Editing = False
              Width = 102
            end
            object grddestinacWNAZIV: TcxGridDBColumn
              Caption = 'DESTINACIJA'
              DataBinding.FieldName = 'NAZIV'
              Options.Editing = False
              Width = 150
            end
            object grddestinacWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taRightJustify
              Properties.ImmediatePost = True
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Properties.OnChange = cxGrid2DBTableView1IPropertiesChange
              Width = 25
              IsCaptionAssigned = True
            end
          end
          object grddestinacLevel1: TcxGridLevel
            GridView = grddestinacW
          end
        end
        object SpeedButton3: TcxButton
          Left = 135
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 380
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = SpeedButton3Click
        end
        object SpeedButton4: TcxButton
          Left = 157
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 381
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          SpeedButtonOptions.Transparent = True
          TabOrder = 1
          TabStop = False
          OnClick = SpeedButton4Click
        end
      end
      object RzGroupBox4: TRzGroupBox
        Left = 543
        Top = 0
        Width = 116
        Height = 261
        Align = alLeft
        Caption = 'Postre'#382'ba'
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = []
        Color = 15987699
        GroupStyle = gsBanner
        TabOrder = 3
        Transparent = True
        DesignSize = (
          116
          261)
        object grdService: TcxGrid
          Left = 2
          Top = 24
          Width = 110
          Height = 236
          Align = alCustom
          BorderStyle = cxcbsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          object grdServiceW: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.CustomizeDialog = False
            FilterBox.Visible = fvNever
            ScrollbarAnnotations.CustomAnnotations = <>
            OnCustomDrawCell = grdServiceWCustomDrawCell
            DataController.DataSource = dsService
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            Filtering.MRUItemsList = False
            Filtering.ColumnMRUItemsList = False
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.Inactive = cxStyle3
            Styles.Selection = frmStylesRcp.styleCxGridSelection
            object grdServiceWSERVICE_ID: TcxGridDBColumn
              DataBinding.FieldName = 'SERVICE_ID'
              Visible = False
            end
            object grdServiceWSERVICE_NAZIV: TcxGridDBColumn
              DataBinding.FieldName = 'SERVICE_NAZIV'
              Options.Editing = False
              Width = 85
            end
            object grdServiceWI: TcxGridDBColumn
              DataBinding.FieldName = 'I'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taRightJustify
              Properties.ImmediatePost = True
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              Width = 25
            end
          end
          object cxGridLevel3: TcxGridLevel
            GridView = grdServiceW
          end
        end
        object cxButton5: TcxButton
          Left = 69
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi vse'
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 380
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          TabStop = False
          OnClick = cxButton5Click
        end
        object cxButton6: TcxButton
          Left = 91
          Top = 1
          Width = 22
          Height = 22
          Hint = 'Izberi ni'#269
          Anchors = [akTop, akRight]
          OptionsImage.ImageIndex = 381
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          TabStop = False
          OnClick = cxButton6Click
        end
      end
    end
    object Panel6: TPanel
      Left = 1
      Top = 290
      Width = 1397
      Height = 34
      Align = alBottom
      TabOrder = 2
      object btnPonudba: TcxButton
        Left = 519
        Top = 3
        Width = 141
        Height = 28
        Caption = 'Prika'#382'i ponudbe'
        Colors.Default = clMoneyGreen
        Colors.Pressed = clMoneyGreen
        LookAndFeel.Kind = lfOffice11
        OptionsImage.ImageIndex = 77
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnPonudbaClick
      end
      object RadioGroup1: TRzRadioGroup
        Left = 1027
        Top = 0
        Width = 370
        Height = 26
        Align = alCustom
        Caption = ''
        Color = 15987699
        Columns = 5
        ItemHeight = 10
        Items.Strings = (
          '-----------'
          'RULE'
          'CHOOSE'
          'ALL_ROWS'
          'FIRST_ROWS')
        StartYPos = -5
        TabOrder = 0
        Transparent = True
        VerticalSpacing = 1
        OnClick = RadioGroup1Click
      end
      object btnSeznamRez: TcxButton
        Left = 789
        Top = 3
        Width = 115
        Height = 28
        Hint = 'Seznam rezervacij'
        Caption = 'Seznam rezervacij'
        LookAndFeel.Kind = lfOffice11
        OptionsImage.ImageIndex = 305
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnClick = btnSeznamRezClick
      end
      object btnNovaRez: TcxButton
        Left = 668
        Top = 3
        Width = 115
        Height = 28
        Hint = 'Nova rezervacija'
        Caption = 'Nova rezervacija'
        LookAndFeel.Kind = lfOffice11
        OptionsImage.ImageIndex = 2
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = btnNovaRezClick
      end
      object cbCheckZased: TcxCheckBox
        Left = 7
        Top = 2
        Caption = 'Upo'#353'tevanje zasedenosti'
        ParentFont = False
        Properties.Alignment = taLeftJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.LookAndFeel.Kind = lfOffice11
        Style.LookAndFeel.SkinName = 'Office2010Blue'
        Style.IsFontAssigned = True
        StyleDisabled.LookAndFeel.Kind = lfOffice11
        StyleDisabled.LookAndFeel.SkinName = 'Office2010Blue'
        StyleFocused.LookAndFeel.Kind = lfOffice11
        StyleFocused.LookAndFeel.SkinName = 'Office2010Blue'
        StyleHot.LookAndFeel.Kind = lfOffice11
        StyleHot.LookAndFeel.SkinName = 'Office2010Blue'
        TabOrder = 1
        Transparent = True
      end
    end
    object Panel4: TRzPanel
      Left = 661
      Top = 1
      Width = 737
      Height = 289
      Align = alClient
      BorderOuter = fsFlat
      Color = 15987699
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Transparent = True
      object Label18: TLabel
        Left = 5
        Top = 4
        Width = 30
        Height = 16
        Caption = 'Gost:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Naslov: TLabel
        Left = 388
        Top = 109
        Width = 43
        Height = 16
        Caption = 'Naslov'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label8: TLabel
        Left = 386
        Top = 131
        Width = 35
        Height = 16
        Caption = 'Po'#353'ta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label24: TLabel
        Left = 386
        Top = 155
        Width = 43
        Height = 16
        Caption = 'Dr'#382'ava'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label16: TLabel
        Left = 386
        Top = 184
        Width = 28
        Height = 16
        Caption = 'Spol'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label9: TLabel
        Left = 386
        Top = 207
        Width = 46
        Height = 16
        Caption = 'Telefon'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label13: TLabel
        Left = 569
        Top = 207
        Width = 45
        Height = 16
        Caption = 'Telefax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object Label14: TLabel
        Left = 386
        Top = 227
        Width = 38
        Height = 16
        Caption = 'E-mail'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
        Visible = False
      end
      object edRojen: TcxTextEdit
        Left = 367
        Top = 52
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 6
        Width = 110
      end
      object edOpomba: TcxMemo
        Left = 483
        Top = 4
        TabStop = False
        Lines.Strings = (
          'edOpomba')
        ParentFont = False
        Properties.ReadOnly = True
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 2
        Height = 70
        Width = 262
      end
      object edStatus: TcxTextEdit
        Left = 41
        Top = 52
        TabStop = False
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 5
        Height = 22
        Width = 324
      end
      object edPodatkiG: TcxTextEdit
        Left = 41
        Top = 29
        TabStop = False
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 4
        Height = 22
        Width = 436
      end
      object Panel5: TRzPanel
        Left = 1
        Top = 258
        Width = 735
        Height = 30
        Align = alBottom
        BorderOuter = fsNone
        Color = 15987699
        TabOrder = 18
        Transparent = True
        object btnPodatGosta: TcxButton
          Left = 7
          Top = 2
          Width = 115
          Height = 25
          Caption = 'Podatki o gostu'
          LookAndFeel.Kind = lfOffice11
          OptionsImage.ImageIndex = 386
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          OnClick = btnPodatGostaClick
        end
        object btnVsebinaGosta: TcxButton
          Left = 128
          Top = 2
          Width = 115
          Height = 25
          Caption = 'Vsebina gosta'
          LookAndFeel.Kind = lfOffice11
          OptionsImage.ImageIndex = 385
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 1
          OnClick = btnVsebinaGostaClick
        end
        object btnPocisti: TcxButton
          Left = 249
          Top = 2
          Width = 115
          Height = 25
          Caption = 'Po'#269'isti gosta'
          LookAndFeel.Kind = lfOffice11
          OptionsImage.ImageIndex = 5
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 2
          OnClick = btnPocistiClick
        end
      end
      object Panel9: TRzPanel
        Left = 483
        Top = 5
        Width = 127
        Height = 92
        BorderOuter = fsButtonUp
        Color = 15987699
        TabOrder = 3
        Transparent = True
        Visible = False
        object lbl_R: TLabel
          Left = 4
          Top = 10
          Width = 20
          Height = 13
          Caption = 'PZ :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object lbl_R_vr: TLabel
          Left = 45
          Top = 10
          Width = 13
          Height = 13
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl_K: TLabel
          Left = 4
          Top = 36
          Width = 36
          Height = 13
          Caption = 'Stanje :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object lbl_K_vr: TLabel
          Left = 45
          Top = 36
          Width = 13
          Height = 13
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object SpeedButton5: TcxButton
          Left = 5
          Top = 55
          Width = 117
          Height = 26
          Caption = 'PZ - Opomba'
          LookAndFeel.Kind = lfOffice11
          LookAndFeel.NativeStyle = True
          OptionsImage.ImageIndex = 123
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButton5Click
        end
      end
      object edSpol: TRzRadioGroup
        Left = 448
        Top = 170
        Width = 290
        Height = 32
        Caption = ''
        Color = 15987699
        Columns = 2
        ItemFrameColor = 8409372
        ItemHotTrack = True
        ItemHighlightColor = 2203937
        ItemHeight = 15
        Items.Strings = (
          'Mo'#353'ki'
          #381'enski')
        StartYPos = 0
        TabOrder = 14
        Transparent = True
        Visible = False
      end
      object edNaslov: TcxTextEdit
        Left = 448
        Top = 103
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 9
        Visible = False
        Width = 290
      end
      object edPosta: TcxTextEdit
        Left = 508
        Top = 127
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 11
        Visible = False
        OnKeyDown = edPosta_idKeyDown
        Width = 230
      end
      object edDrz_id: TcxTextEdit
        Left = 448
        Top = 151
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 12
        Visible = False
        OnExit = edDrz_idExit
        OnKeyDown = edDrz_idKeyDown
        Width = 59
      end
      object edDrzava: TcxTextEdit
        Left = 508
        Top = 151
        TabStop = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 13
        Visible = False
        Width = 230
      end
      object edPosta_id: TcxTextEdit
        Left = 448
        Top = 127
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 10
        Visible = False
        OnExit = edPosta_idExit
        OnKeyDown = edPosta_idKeyDown
        Width = 59
      end
      object edTel: TcxTextEdit
        Left = 448
        Top = 203
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 15
        Visible = False
        Width = 120
      end
      object edMail: TcxTextEdit
        Left = 41
        Top = 75
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 7
        Width = 324
      end
      object edFax: TcxTextEdit
        Left = 614
        Top = 203
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 16
        Visible = False
        Width = 124
      end
      object edGost_id: TcxTextEdit
        Left = 367
        Top = 4
        TabStop = False
        ParentFont = False
        Properties.OnChange = edGost_idPropertiesChange
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 1
        Width = 110
      end
      object edGost: TcxTextEdit
        Left = 41
        Top = 4
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.OnChange = edGostChange
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 0
        TextHint = 'Vnesite priimek in ime gosta'
        OnEnter = edGostEnter
        OnExit = edGostExit
        OnKeyDown = edGostKeyDown
        Height = 24
        Width = 323
      end
      object grdPromGost: TcxGrid
        AlignWithMargins = True
        Left = 6
        Top = 103
        Width = 725
        Height = 152
        Margins.Left = 5
        Margins.Right = 5
        Align = alBottom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        Visible = False
        object grdPromGostDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdPromGostDBTableView1CustomDrawCell
          DataController.DataSource = dsPromGost
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grdPromGostDBTableView1OPERACIJA: TcxGridDBColumn
            DataBinding.FieldName = 'OPERACIJA'
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Buttons = <
              item
                ContentAlignment = taRightJustify
                Default = True
                ImageIndex = 342
                Kind = bkGlyph
              end>
            Properties.Images = frmStylesRcp.IkoneRcp
            Properties.OnButtonClick = grdPromGostDBTableView1OPERACIJAPropertiesButtonClick
            Options.ShowEditButtons = isebAlways
            Width = 40
          end
          object grdPromGostDBTableView1R_ID: TcxGridDBColumn
            DataBinding.FieldName = 'R_ID'
            FooterAlignmentHorz = taRightJustify
            Options.Editing = False
          end
          object grdPromGostDBTableView1D_ID: TcxGridDBColumn
            DataBinding.FieldName = 'D_ID'
            Visible = False
            Options.Editing = False
          end
          object grdPromGostDBTableView1P_ID: TcxGridDBColumn
            DataBinding.FieldName = 'P_ID'
            Visible = False
            Options.Editing = False
          end
          object grdPromGostDBTableView1HOTEL: TcxGridDBColumn
            DataBinding.FieldName = 'HOTEL'
            Options.Editing = False
            Width = 150
          end
          object grdPromGostDBTableView1PRIHOD: TcxGridDBColumn
            DataBinding.FieldName = 'PRIHOD'
            Options.Editing = False
            Width = 65
          end
          object grdPromGostDBTableView1ODHOD: TcxGridDBColumn
            DataBinding.FieldName = 'ODHOD'
            Options.Editing = False
            Width = 65
          end
          object grdPromGostDBTableView1DNI: TcxGridDBColumn
            DataBinding.FieldName = 'DNI'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1CENA: TcxGridDBColumn
            DataBinding.FieldName = 'CENA'
            Options.Editing = False
            Width = 45
          end
          object grdPromGostDBTableView1OPOMBA: TcxGridDBColumn
            DataBinding.FieldName = 'OPOMBA'
            Options.Editing = False
            Width = 300
          end
          object grdPromGostDBTableView1TIP_PROSTOR: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_PROSTOR'
            Options.Editing = False
            Width = 160
          end
          object grdPromGostDBTableView1SOBA: TcxGridDBColumn
            DataBinding.FieldName = 'SOBA'
          end
          object grdPromGostDBTableView1SOB: TcxGridDBColumn
            DataBinding.FieldName = 'SOB'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1OSEB: TcxGridDBColumn
            DataBinding.FieldName = 'OSEB'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1PRIJ: TcxGridDBColumn
            DataBinding.FieldName = 'PRIJ'
            Options.Editing = False
            Width = 30
          end
          object grdPromGostDBTableView1STORITEV: TcxGridDBColumn
            DataBinding.FieldName = 'STORITEV'
            Options.Editing = False
            Width = 160
          end
          object grdPromGostDBTableView1CENIK: TcxGridDBColumn
            DataBinding.FieldName = 'CENIK'
            Options.Editing = False
            Width = 150
          end
          object grdPromGostDBTableView1S_ID: TcxGridDBColumn
            DataBinding.FieldName = 'S_ID'
            Options.Editing = False
            Width = 60
          end
          object grdPromGostDBTableView1POG: TcxGridDBColumn
            DataBinding.FieldName = 'POG'
            Options.Editing = False
            Width = 60
          end
          object grdPromGostDBTableView1IME_GOSTA: TcxGridDBColumn
            DataBinding.FieldName = 'IME_GOSTA'
            Options.Editing = False
            Width = 200
          end
          object grdPromGostDBTableView1PARTNER: TcxGridDBColumn
            DataBinding.FieldName = 'PARTNER'
            Options.Editing = False
            Width = 200
          end
          object grdPromGostDBTableView1STATUS_R: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS_R'
            Options.Editing = False
          end
          object grdPromGostDBTableView1STATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Options.Editing = False
          end
        end
        object grdPromGostLevel1: TcxGridLevel
          GridView = grdPromGostDBTableView1
        end
      end
      object grdSubGost: TcxGrid
        Left = 298
        Top = 245
        Width = 750
        Height = 163
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 17
        OnExit = grdSubGostExit
        LookAndFeel.Kind = lfUltraFlat
        object grdSubGostDBTableView1: TcxGridDBTableView
          OnDblClick = grdSubGostDBTableView1DblClick
          OnKeyDown = grdSubGostDBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          FilterBox.CustomizeDialog = False
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = grdSubGostDBTableView1CustomDrawCell
          DataController.DataSource = dssubgost
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          Filtering.MRUItemsList = False
          Filtering.ColumnMRUItemsList = False
          OptionsBehavior.IncSearch = True
          OptionsSelection.CellSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          object grdSubGostDBTableView1NAZIV: TcxGridDBColumn
            Caption = 'Ime gosta'
            DataBinding.FieldName = 'NAZIV'
          end
          object grdSubGostDBTableView1NAS_ULICA: TcxGridDBColumn
            Caption = 'Naslov'
            DataBinding.FieldName = 'NAS_ULICA'
          end
          object grdSubGostDBTableView1NAS_KRAJ: TcxGridDBColumn
            Caption = 'Kraj'
            DataBinding.FieldName = 'NAS_KRAJ'
          end
          object grdSubGostDBTableView1OZNAKA: TcxGridDBColumn
            Caption = 'Dr'#382'.'
            DataBinding.FieldName = 'OZNAKA'
          end
          object grdSubGostDBTableView1DAT_ROJSTVA: TcxGridDBColumn
            Caption = 'Rojen'
            DataBinding.FieldName = 'DAT_ROJSTVA'
          end
          object grdSubGostDBTableView1CRM: TcxGridDBColumn
            DataBinding.FieldName = 'CRM'
          end
          object grdSubGostDBTableView1CrmId: TcxGridDBColumn
            DataBinding.FieldName = 'CrmId'
          end
          object grdSubGostDBTableView1STATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'STATUS'
            Width = 140
          end
          object grdSubGostDBTableView1EMAIL: TcxGridDBColumn
            Caption = 'Email'
            DataBinding.FieldName = 'EMAIL'
          end
          object grdSubGostDBTableView1TEL: TcxGridDBColumn
            Caption = 'Tel.'
            DataBinding.FieldName = 'TEL'
          end
          object grdSubGostDBTableView1TEL_GSM: TcxGridDBColumn
            DataBinding.FieldName = 'TEL_GSM'
            Visible = False
          end
          object grdSubGostDBTableView1OPOMBA: TcxGridDBColumn
            Caption = 'Opomba'
            DataBinding.FieldName = 'OPOMBA'
          end
          object grdSubGostDBTableView1SPOL: TcxGridDBColumn
            Caption = 'Spol'
            DataBinding.FieldName = 'SPOL'
            Visible = False
          end
          object grdSubGostDBTableView1GOST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'GOST_ID'
            Visible = False
          end
          object grdSubGostDBTableView1NAS_POSTA: TcxGridDBColumn
            DataBinding.FieldName = 'NAS_POSTA'
            Visible = False
          end
          object grdSubGostDBTableView1DRZAVA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DRZAVA_ID'
            Visible = False
          end
          object grdSubGostDBTableView1FAX: TcxGridDBColumn
            DataBinding.FieldName = 'FAX'
            Visible = False
          end
          object grdSubGostDBTableView1POPUST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'POPUST_ID'
            Visible = False
          end
          object grdSubGostDBTableView1ODSTOTEK: TcxGridDBColumn
            DataBinding.FieldName = 'ODSTOTEK'
            Visible = False
          end
          object grdSubGostDBTableView1SPOROCILA: TcxGridDBColumn
            DataBinding.FieldName = 'SPOROCILA'
            Visible = False
          end
          object grdSubGostDBTableView1SPOROCILA_PREK: TcxGridDBColumn
            DataBinding.FieldName = 'SPOROCILA_PREK'
            Visible = False
          end
          object grdSubGostDBTableView1POZOR: TcxGridDBColumn
            DataBinding.FieldName = 'POZOR'
            Visible = False
          end
          object grdSubGostDBTableView1ZZZS: TcxGridDBColumn
            DataBinding.FieldName = 'ZZZS'
            Visible = False
          end
        end
        object grdSubGostLevel1: TcxGridLevel
          GridView = grdSubGostDBTableView1
        end
      end
    end
  end
  object edTelGSM: TcxTextEdit
    Left = 1176
    Top = 264
    TabOrder = 1
    Visible = False
    Width = 121
  end
  object pnl_infopaket: TROS_L_okno
    Left = 444
    Top = 612
    Width = 697
    Height = 380
    OnShow = pnl_infopaketShow
    TabOrder = 5
    object WB: TWebBrowser
      Left = 1
      Top = 1
      Width = 691
      Height = 328
      Align = alClient
      TabOrder = 1
      ControlData = {
        4C0000006B470000E62100000000000000000000000000000000000000000000
        000000004C000000000000000000000001000000E0D057007335CF11AE690800
        2B2E126208000000000000004C0000000114020000000000C000000000000046
        8000000000000000000000000000000000000000000000000000000000000000
        00000000000000000100000000000000000000000000000000000000}
    end
    object memo_paketinfo: TMemo
      Left = 1
      Top = 1
      Width = 691
      Height = 328
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object Panel1: TPanel
      Left = 1
      Top = 329
      Width = 691
      Height = 30
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      DesignSize = (
        691
        30)
      object Label6: TLabel
        Left = 4
        Top = 6
        Width = 114
        Height = 16
        Caption = 'Jezikovna skupina:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object btn_zapripaketinfo: TcxButton
        Left = 613
        Top = 3
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Zapri'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        OptionsImage.Spacing = 6
        TabOrder = 0
        OnClick = btn_zapripaketinfoClick
      end
      object cxLookupComboBox1: TcxLookupComboBox
        Left = 124
        Top = 6
        Properties.KeyFieldNames = 'NAZIV'
        Properties.ListColumns = <
          item
            FieldName = 'NAZIV'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = dmGosti.ds_JS
        Properties.OnEditValueChanged = cxLookupComboBox1PropertiesEditValueChanged
        StyleFocused.Color = clWindow
        TabOrder = 1
        Width = 180
      end
    end
  end
  object pnlCall_C: TROS_L_okno
    Left = 115
    Top = 408
    Width = 660
    Height = 445
    Caption = 'CALL CENTER - LOG'
    TabOrder = 3
    object Panel7: TPanel
      Left = 1
      Top = 394
      Width = 654
      Height = 30
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      DesignSize = (
        654
        30)
      object cxButton7: TcxButton
        Left = 577
        Top = 3
        Width = 75
        Height = 25
        Anchors = [akRight, akBottom]
        Cancel = True
        Caption = 'Zapri'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        OptionsImage.Spacing = 6
        TabOrder = 0
        OnClick = cxButton7Click
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 654
      Height = 144
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Label2: TLabel
        Left = 30
        Top = 36
        Width = 62
        Height = 16
        Caption = 'Ime gosta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 44
        Top = 5
        Width = 48
        Height = 16
        Caption = 'Telefon:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 348
        Top = 5
        Width = 42
        Height = 16
        Caption = 'Datum:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label5: TLabel
        Left = 39
        Top = 63
        Width = 53
        Height = 16
        Caption = 'Opomba:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object edLogGost: TcxTextEdit
        Left = 98
        Top = 33
        AutoSize = False
        BeepOnEnter = False
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 2
        Height = 24
        Width = 292
      end
      object edLogGostId: TcxTextEdit
        Left = 396
        Top = 34
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 3
        Width = 110
      end
      object edLogOpomba: TcxMemo
        Left = 98
        Top = 63
        TabStop = False
        Lines.Strings = (
          '')
        ParentFont = False
        Properties.ReadOnly = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 4
        OnExit = edLogOpombaExit
        Height = 78
        Width = 553
      end
      object edLogTel: TcxTextEdit
        Left = 98
        Top = 3
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 0
        Width = 110
      end
      object edLogDat: TcxTextEdit
        Left = 396
        Top = 3
        TabStop = False
        ParentFont = False
        Properties.ReadOnly = True
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        StyleFocused.Color = clWindow
        TabOrder = 1
        Width = 110
      end
    end
    object grdCall_LOG: TcxGrid
      AlignWithMargins = True
      Left = 4
      Top = 148
      Width = 648
      Height = 243
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object grdCall_LOGDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsCall_LOG
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
        OptionsView.GroupByBox = False
        object grdCall_LOGDBTableView1DATUM: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM'
          Options.Editing = False
          Width = 105
        end
        object grdCall_LOGDBTableView1IME_GOSTA: TcxGridDBColumn
          DataBinding.FieldName = 'IME_GOSTA'
          Options.Editing = False
          Width = 160
        end
        object grdCall_LOGDBTableView1OPOMBA: TcxGridDBColumn
          Caption = 'Opomba'
          DataBinding.FieldName = 'OPOMBA'
          Options.Editing = False
          Width = 280
        end
        object grdCall_LOGDBTableView1NAZIV: TcxGridDBColumn
          DataBinding.FieldName = 'NAZIV'
          Options.Editing = False
          Width = 180
        end
      end
      object grdCall_LOGLevel1: TcxGridLevel
        GridView = grdCall_LOGDBTableView1
      end
    end
  end
  object pnl_zasedenost: TROS_L_okno
    Left = 274
    Top = 469
    Width = 1019
    Height = 540
    Caption = 'Zasedenost po tipih prostorov'
    TabOrder = 4
    object cxDBPivotGrid1: TcxDBPivotGrid
      Left = 1
      Top = 27
      Width = 1013
      Height = 492
      Align = alClient
      DataSource = dmZasedenost.dsZasedenost
      Groups = <
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 1'
          UniqueName = ''
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 2'
          UniqueName = ''
        end
        item
          IsCaptionAssigned = True
          Caption = 'FieldGroup 3'
          UniqueName = ''
        end>
      LookAndFeel.NativeStyle = False
      OptionsDataField.Width = 100
      OptionsPrefilter.Visible = pfvNever
      OptionsView.ColumnFields = False
      OptionsView.ColumnGrandTotals = False
      OptionsView.ColumnTotals = False
      OptionsView.DataFields = False
      OptionsView.RowGrandTotalWidth = 203
      TabOrder = 1
      OnCustomDrawColumnHeader = cxDBPivotGrid1CustomDrawColumnHeader
      OnCustomDrawCell = cxDBPivotGrid1CustomDrawCell
      object cxDBPivotGrid1NAZIV_HOT: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Obrat'
        DataBinding.FieldName = 'NAZIV_HOT'
        GroupIndex = 0
        GroupExpanded = False
        Visible = True
        Width = 135
        UniqueName = 'Obrat'
      end
      object cxDBPivotGrid1NAZIV_KAT: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 1
        IsCaptionAssigned = True
        Caption = 'Hotel'
        DataBinding.FieldName = 'NAZIV_KAT'
        GroupIndex = 1
        GroupExpanded = False
        Visible = True
        Width = 125
        UniqueName = 'Hotel'
      end
      object cxDBPivotGrid1NAZIV_TIP: TcxDBPivotGridField
        Area = faRow
        AreaIndex = 2
        IsCaptionAssigned = True
        Caption = 'Tip prostora'
        DataBinding.FieldName = 'NAZIV_TIP'
        GroupIndex = 2
        GroupExpanded = False
        Visible = True
        Width = 136
        UniqueName = 'Tip prostora'
      end
      object cxDBPivotGrid1DATUM: TcxDBPivotGridField
        Area = faColumn
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Datum'
        DataBinding.FieldName = 'DATUM'
        DisplayFormat = 'ddd dd.mm'
        Visible = True
        Width = 59
        UniqueName = 'Datum'
      end
      object cxDBPivotGrid1PROSTO: TcxDBPivotGridField
        Area = faData
        AreaIndex = 0
        IsCaptionAssigned = True
        Caption = 'Prosto'
        DataBinding.FieldName = 'PROSTO'
        DisplayFormat = '0.##'
        Visible = True
        UniqueName = 'Prosto'
      end
    end
    object Panel10: TPanel
      Left = 1
      Top = 1
      Width = 1013
      Height = 26
      Align = alTop
      TabOrder = 0
      object Label7: TLabel
        Left = 8
        Top = 7
        Width = 55
        Height = 13
        Caption = 'Od datuma:'
        Color = clBtnFace
        ParentColor = False
      end
      object Label10: TLabel
        Left = 202
        Top = 7
        Width = 55
        Height = 13
        Caption = 'Do datuma:'
      end
      object btnRefresh: TButton
        Left = 390
        Top = 1
        Width = 21
        Height = 22
        Hint = 'Osve'#382'i pregled zasedenosti po tipih prostorov'
        ImageIndex = 22
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnRefreshClick
      end
      object cxDateEdit1: TcxDateEdit
        Left = 69
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 2
        Width = 121
      end
      object cxDateEdit2: TcxDateEdit
        Left = 263
        Top = 2
        Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
        TabOrder = 3
        Width = 121
      end
      object cxButton8: TcxButton
        Left = 934
        Top = 1
        Width = 78
        Height = 24
        Align = alRight
        Cancel = True
        Caption = 'Zapri'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        OnClick = cxButton8Click
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 654
    Width = 1399
    Height = 35
    Align = alBottom
    TabOrder = 9
    DesignSize = (
      1399
      35)
    object btClose: TButton
      Left = 1317
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      ImageMargins.Left = 4
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btCloseClick
    end
  end
  object Query1: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID, '
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID, '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID, '
      '    TIP_PROSTOR.NAZIV NATIV_TIP_PROSTORA, '
      #9'MIN(CENIK.CENIK_AI) AS CENIK_AI, '
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA, --povpre'#269'na, ker je cenik lahko lomljen '
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ', '
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV, '
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   --Sobe'
      
        '        AND (TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace) OR ' +
        '-1 IN (:SKUPINA_ID_replace))'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P '
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      
        '        AND (HSK.HOTEL_ID IN (:HOTEL_ID_replace) OR -1 IN (:HOTE' +
        'L_ID_replace))'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      
        '        AND (H.DESTINACIJA_ID = :DESTINACIJA_ID OR -1 = :DESTINA' +
        'CIJA_ID)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0             '
      '  GROUP BY '
      '    CENIK.OBRAT_ID, '
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      
        '    COALESCE(POGODBA.POG_PARTNER_ID, 0),                        ' +
        '       '
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGODBA_ID),1,TO_CHAR(CEN' +
        'IK.POGODBA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    STORITEV.NAZIV, '
      '    CENIK_SEST.KOLICINA, '
      '    STORITEV.CENA_NA_SOBO, '
      '    STORITEV.ODBITEK_DAN, '
      '    TIP_PROSTOR.STORITEV_ID_DPL, '
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      #9'TIP_PROSTOR.NAZIV, '
      '    TIP_PROSTOR.KATEGORIJA_ID, '
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,     '
      '    S.SERVICE, S.OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev  --za vsaki dan mora najti ceno'
      '')
    Left = 1136
    Top = 378
    ParamData = <
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'WEB'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POGODBA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object sqlHoteli: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT'
      '  D.DESTINACIJA_ID, '
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV,'
      '  I.OBRAT_ID,'
      '  0.0 AS I'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Left = 232
    Top = 490
    ParamData = <
      item
        Name = 'DESTINACIJA_ID_replace'
        DataType = ftString
        Value = '0'
      end>
  end
  object sqlH_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '  DISTINCT'
      '  D.DESTINACIJA_ID,'
      '  H.HOTEL_ID,'
      '  H.NAZIV AS HOTEL_NAZIV,'
      '  I.OBRAT_ID,'
      '  0.0 AS I'
      'FROM'
      '  INVERTI I'
      '  JOIN TIP_PROSTOR T'
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID'
      '    AND T.VRSTA_PROSTORA = 0'
      '  JOIN SKUPINA_PROSTOR S'
      '    ON S.SKUPINA_ID = T.SKUPINA_ID'
      '  JOIN HOTEL_STRM_KAT HSK'
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID'
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID'
      '  JOIN HOTELI H'
      '    ON H.HOTEL_ID = HSK.HOTEL_ID'
      '  JOIN DESTINACIJE D '
      '    ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '    AND H.DESTINACIJA_ID in (:DESTINACIJA_ID_replace)'
      'WHERE I.DATUM >= SYSDATE - 1'
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  H.HOTEL_ID '
      '')
    Left = 300
    Top = 490
    ParamData = <
      item
        Name = 'HINT_replace'
      end
      item
        Name = 'DESTINACIJA_ID_replace'
      end>
  end
  object sqlSkupine: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT DISTINCT '
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV,'
      '  0.0 AS I'
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= TRUNC(SYSDATE) '
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Left = 228
    Top = 540
    ParamData = <
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        Value = '0'
      end>
  end
  object sqlS_osn: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '  DISTINCT'
      '  S.SKUPINA_ID, '
      '  S.NAZIV AS SKUPINA_NAZIV,'
      '  1.0 AS I'
      'FROM '
      '  INVERTI I '
      '  JOIN TIP_PROSTOR T '
      '    ON T.TIP_PROSTOR_ID = I.TIP_PROSTOR_ID '
      '    AND T.VRSTA_PROSTORA = 0 '
      '  JOIN SKUPINA_PROSTOR S '
      '    ON S.SKUPINA_ID = T.SKUPINA_ID '
      '  JOIN HOTEL_STRM_KAT HSK '
      '    ON HSK.STR_MESTO_ID = I.OBRAT_ID '
      '    AND HSK.KATEGORIJA_ID = T.KATEGORIJA_ID '
      '  JOIN HOTELI H '
      '    ON H.HOTEL_ID = HSK.HOTEL_ID '
      '    AND H.HOTEL_ID in (:HOTEL_ID_replace)'
      'WHERE I.DATUM >= SYSDATE - 1'
      '  AND I.PROSTOR_ID = 0 '
      'ORDER BY '
      '  S.SKUPINA_ID '
      '')
    Left = 300
    Top = 540
    ParamData = <
      item
        Name = 'HINT_replace'
      end
      item
        Name = 'HOTEL_ID_replace'
      end>
  end
  object sqlPonudbe: TFDQuery
    OnCalcFields = sqlPonudbeCalcFields
    ConnectionName = 'DB_ZAHTEVNI_SQL'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3) as DEST,'
      '    --STR_MESTO.NAZIV as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA,'
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB'
      '  FROM'
      '    ('
      '    SELECT'
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM'
      '    WHERE I < :StNocitev'
      '    ) DAN'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ','
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)'
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)'
      '                  AND CENIK.VRSTA_STORITVE = 3'
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ','
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '                FROM CENIK'
      '                WHERE (CENIK.WEB = :WEB OR -1 = :WEB)'
      '                  AND CENIK.VRSTA_STORITVE = 3'
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM'
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      '        AND VCE.REC_ZDR = 1'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (VCE.PONUDBA = :PONUDBA OR 0 = :PONUDBA)'
      '        AND ((VCE.VELJA_OD IS NULL)'
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))'
      '        AND ((VCE.PRIHODI_OB IS NULL)'
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)'
      '    INNER JOIN CENIK_VR'
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST'
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_SEST.VRSTA_STORITVE = 1'
      '    INNER JOIN STORITEV'
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID'
      '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL'
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM'
      '        ('
      '        SELECT'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI'
      '        ) O'
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID'
      
        '        AND (TIP_PROSTOR_STORITEV.TIP_PROSTOR_ID IN (:TIP_PROSTO' +
        'R_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      '      ('
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM'
      '        ('
      '        SELECT'
      '          TI1.OBRAT_ID,'
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END'
      '          AS PROSTIH'
      '        FROM'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            KAPACITETA'
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L))'
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L))'
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) )'
      '            AS PROSTO,'
      '            DATUM'
      '          FROM'
      '            INVERTI'
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo'
      '          ) TI1'
      '          INNER JOIN'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            COUNT(PROSTOR_ID) AS PROSTO'
      '          FROM'
      '            ('
      '            SELECT'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      '            FROM'
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID'
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '          LEFT OUTER JOIN'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID,'
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S'
      '          FROM'
      '            ('
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            INNER JOIN ZAKUP'
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1'
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo'
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID'
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN'
      '          ('
      '          SELECT'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID,'
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID,'
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S'
      '          FROM'
      '            REZERVACIJA'
      '            INNER JOIN REZERV_DOLOCILA'
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN'
      '            ('
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O)'
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39
      '          GROUP BY'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.OBRAT_ID,'
      '            REZERV_DOLOCILA.TIP_PROSTORA'
      '          ) R1'
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID'
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID,'
      '        TIP_PROSTOR_ID'
      '      ) P'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID'
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC'
      '  HAVING COUNT(1) = :StNocitev'
      '')
    Left = 830
    Top = 438
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        FDDataType = dtDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'WEB'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POGODBA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        FDDataType = dtDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        DataType = ftString
        ParamType = ptInput
      end>
    object sqlPonudbeDEST: TStringField
      DisplayLabel = 'Dest.'
      DisplayWidth = 30
      FieldName = 'DEST'
      Size = 30
    end
    object sqlPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 50
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object sqlPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object sqlPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 25
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 40
    end
    object sqlPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 40
    end
    object sqlPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object sqlPonudbeCENA: TFloatField
      DisplayLabel = 'Cena na dan'
      DisplayWidth = 12
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 12
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object sqlPonudbeVrednost: TFloatField
      DisplayWidth = 12
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object sqlPonudbeVELJA_OD: TDateTimeField
      DisplayLabel = 'Cenik od'
      DisplayWidth = 11
      FieldName = 'VELJA_OD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPonudbeVELJA_DO: TDateTimeField
      DisplayLabel = 'do'
      DisplayWidth = 11
      FieldName = 'VELJA_DO'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 8
      FieldName = 'PROSTIH'
    end
    object sqlPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 8
      FieldName = 'MIN_OSEB'
    end
    object sqlPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 8
      FieldName = 'MAX_OSEB'
    end
    object sqlPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 8
      FieldName = 'STORITEV_ID'
      Visible = False
    end
    object sqlPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object sqlPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object sqlPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object sqlPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object sqlPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object sqlPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object sqlPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object sqlPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object sqlPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object sqlPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object sqlPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object sqlPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object sqlPonudbeTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PROGRAM_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object sqlPonudbeTIP_PK_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object sqlPonudbeKOL_PAKET: TFloatField
      DisplayWidth = 10
      FieldName = 'KOL_PAKET'
      Visible = False
    end
    object sqlPonudbeODBITEK_DAN: TFloatField
      FieldName = 'ODBITEK_DAN'
    end
    object sqlPonudbeOBLIKA_PAKETA: TFloatField
      FieldName = 'OBLIKA_PAKETA'
    end
  end
  object dsPonudbe: TDataSource
    AutoEdit = False
    DataSet = tblPonudbe
    Left = 768
    Top = 440
  end
  object sqlSubGost: TFDQuery
    OnCalcFields = sqlSubGostCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      
        'select (trim(GOST.PRIIMEK)||'#39' '#39'||trim(GOST.IME)) AS NAZIV, GOST.' +
        'SPOL, GOST.DAT_ROJSTVA, GOST.DRZAVA_ID, DRZAVA.OZNAKA, LPAD('#39' '#39',' +
        '10) CRM,'
      
        '       SUBSTR(decode(GOST.STALNOST,1,null,decode(STATUS_GOSTA.NA' +
        'ZIV,'#39'Otrok'#39',null,STATUS_GOSTA.NAZIV)),1,20) as Status,'
      
        '       GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, GOST.TEL, ' +
        'GOST.TEL_GSM, GOST.FAX, GOST.EMAIL,'
      
        '       GOST.GOST_ID, GOST.POPUST_ID, GOST.ODSTOTEK, SUBSTR(GOST.' +
        'OPOMBA,1,100) as OPOMBA, GOST.SPOROCILA, GOST.SPOROCILA_PREK,'
      
        '       case when STATUS_GOSTA.STATUS='#39'2'#39' then STATUS_GOSTA.STATU' +
        'S else '#39#39' end POZOR,'
      '       case when coalesce(ZZZSSTEV,'#39' '#39')<>'#39' '#39' then '#39'DA'#39' end ZZZS'
      'from GOST, DRZAVA, STATUS_GOSTA'
      'where GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID'
      '  and GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID'
      '  and GOST.NAZIV like :Naz')
    Left = 1134
    Top = 300
    ParamData = <
      item
        Name = 'Naz'
        DataType = ftString
        ParamType = ptInput
        Value = #352'TANDEKER IGOR'
      end>
    object sqlSubGostNAZIV: TStringField
      DisplayWidth = 25
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlSubGostNAS_KRAJ: TStringField
      DisplayWidth = 16
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlSubGostNAS_ULICA: TStringField
      DisplayWidth = 20
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlSubGostOZNAKA: TStringField
      DisplayWidth = 5
      FieldName = 'OZNAKA'
      Size = 5
    end
    object sqlSubGostDAT_ROJSTVA: TDateTimeField
      DisplayWidth = 10
      FieldName = 'DAT_ROJSTVA'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlSubGostCRM: TStringField
      DisplayWidth = 10
      FieldName = 'CRM'
      Size = 10
    end
    object sqlSubGostCrmId: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'CrmId'
      Size = 10
      Calculated = True
    end
    object sqlSubGostSTATUS: TStringField
      DisplayWidth = 10
      FieldName = 'STATUS'
    end
    object sqlSubGostEMAIL: TStringField
      DisplayWidth = 25
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlSubGostTEL: TStringField
      DisplayWidth = 15
      FieldName = 'TEL'
      Size = 50
    end
    object sqlSubGostTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlSubGostOPOMBA: TStringField
      DisplayWidth = 100
      FieldName = 'OPOMBA'
      Size = 100
    end
    object sqlSubGostSPOL: TStringField
      DisplayWidth = 3
      FieldName = 'SPOL'
      Visible = False
      Size = 1
    end
    object sqlSubGostNAS_POSTA: TStringField
      DisplayWidth = 8
      FieldName = 'NAS_POSTA'
      Visible = False
      Size = 9
    end
    object sqlSubGostDRZAVA_ID: TFloatField
      DisplayWidth = 5
      FieldName = 'DRZAVA_ID'
      Visible = False
    end
    object sqlSubGostFAX: TStringField
      DisplayWidth = 50
      FieldName = 'FAX'
      Visible = False
      Size = 50
    end
    object sqlSubGostGOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'GOST_ID'
      Visible = False
    end
    object sqlSubGostPOPUST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POPUST_ID'
      Visible = False
    end
    object sqlSubGostODSTOTEK: TFloatField
      DisplayWidth = 10
      FieldName = 'ODSTOTEK'
      Visible = False
    end
    object sqlSubGostSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Visible = False
      Size = 1
    end
    object sqlSubGostSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Visible = False
      Size = 5
    end
    object sqlSubGostPOZOR: TStringField
      FieldName = 'POZOR'
      Size = 1
    end
    object sqlSubGostZZZS: TStringField
      FieldName = 'ZZZS'
      Origin = 'ZZZS'
      FixedChar = True
      Size = 2
    end
  end
  object sqlPon_all: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB'
      '  FROM'
      '    (/* DAN ****************************************/'
      '    SELECT'
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM'
      '    WHERE I < :StNocitev'
      '    ) DAN'
      '    /* end DAN ***************************************/'
      '    INNER JOIN CENIK ON CENIK.DAT_VELJ_OD <= DAN.DATUM'
      '                    AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '                    AND CENIK.VRSTA_STORITVE = 3'
      '                    AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (VCE.PONUDBA = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR'
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI'
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '                                       AND (STP.TIP_PROSTOR_ID I' +
        'N (:TIP_PROSTOR_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPIN' +
        'A_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      '    INNER JOIN'
      '      (/* P - proste kapacitete *******************************/'
      '      SELECT'
      '        OBRAT_ID,'
      '        TIP_PROSTOR_ID,'
      '        MIN(PROSTIH) AS PROSTIH'
      '      FROM ('
      '        SELECT'
      '          OBRAT_ID,'
      '          TIP_PROSTOR_ID,'
      '          sum(PROSTO) as PROSTO,'
      '          sum(KOLIKO_S_Z) as KOLIKO_S_Z,'
      '          sum(KOLIKO_S_Z) as KOLIKO_S_R,'
      '          sum(PROSTO)'
      
        '          - CASE WHEN sum(COALESCE(KOLIKO_S_R, 0)) > sum(COALESC' +
        'E(KOLIKO_S_Z, 0)) THEN 0'
      
        '                 ELSE sum(COALESCE(KOLIKO_S_Z, 0)) - sum(COALESC' +
        'E(KOLIKO_S_R, 0))'
      '            END'
      '          AS PROSTIH'
      '      from ('
      '        SELECT'
      '          TI1.OBRAT_ID,'
      '          DATUM,'
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO) as PROSTO,'
      '          0.0 KOLIKO_S_Z,'
      '          0.0 KOLIKO_S_R'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            KAPACITETA'
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L))'
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L))'
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) )'
      '            AS PROSTO,'
      '            DATUM'
      '          FROM'
      '            INVERTI'
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo'
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            COUNT(PROSTOR_ID) AS PROSTO'
      '          FROM'
      '            (/* SO1 *******************/'
      '            SELECT'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      '            FROM'
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID'
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '          union all'
      '          (/* Z1 **********************/'
      '          SELECT'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID,'
      '            0.0 as PROSTO,'
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S_Z,'
      '            0.0 KOLIKO_S_R'
      '          FROM'
      '            (/* DAN ******************/'
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/'
      '            INNER JOIN ZAKUP'
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1'
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo'
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID'
      '          )'
      '          union all'
      '          (/* R1 *****************************/'
      '          SELECT'
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID,'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID,'
      '            0.0 as PROSTO,'
      '            0.0 AS KOLIKO_S_Z,'
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S_R'
      '          FROM'
      '            REZERVACIJA'
      '            INNER JOIN REZERV_DOLOCILA'
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN'
      '            (/* DAN **************/'
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O)'
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39
      '          GROUP BY'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.OBRAT_ID,'
      '            REZERV_DOLOCILA.TIP_PROSTORA'
      '          )'
      '        )'
      '        group by OBRAT_ID,'
      '                 DATUM,'
      '                 TIP_PROSTOR_ID'
      '      )'
      '      group by OBRAT_ID,'
      '               TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID'
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 970
    Top = 444
    ParamData = <
      item
        Name = 'HINT_replace'
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'WEB'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object sqlPon_exact: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPIN' +
        'A_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '    SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID, '
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '           /*   LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )  */'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '           /*   AND BS.BLOKIRANA_AI IS NULL  */'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP '
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0 '
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      '      ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID'
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 898
    Top = 442
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object tblPonudbe: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <>
    Params = <>
    StoreDefs = True
    OnCalcFields = tblPonudbeCalcFields
    Left = 708
    Top = 442
    object tblPonudbeDEST: TStringField
      DisplayLabel = 'Dest.'
      DisplayWidth = 30
      FieldName = 'DEST'
      Size = 30
    end
    object tblPonudbeNAZIV_OBRAT: TStringField
      DisplayLabel = 'Hotel'
      DisplayWidth = 50
      FieldName = 'NAZIV_OBRAT'
      Size = 50
    end
    object tblPonudbeCENIK_OPIS: TStringField
      DisplayLabel = 'Cenik'
      DisplayWidth = 40
      FieldName = 'CENIK_OPIS'
      Size = 71
    end
    object tblPonudbeSTORITEV_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Storitev'
      DisplayWidth = 10
      FieldName = 'STORITEV_ID'
    end
    object tblPonudbeNAZIV_STORITVE: TStringField
      DisplayLabel = 'Naziv storitve'
      DisplayWidth = 30
      FieldName = 'NAZIV_STORITVE'
      Size = 40
    end
    object tblPonudbeSERVICE: TStringField
      DisplayLabel = 'Service'
      DisplayWidth = 2
      FieldName = 'SERVICE'
      Size = 2
    end
    object tblPonudbeCENA: TFloatField
      DisplayLabel = 'Cena/dan'
      DisplayWidth = 14
      FieldName = 'CENA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeCENA_IZ_CENIKA: TFloatField
      DisplayLabel = 'Cena paketa'
      DisplayWidth = 14
      FieldName = 'CENA_IZ_CENIKA'
      DisplayFormat = '##,###,##0.00'
    end
    object tblPonudbeVrednost: TFloatField
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'Vrednost'
      DisplayFormat = '##,###,##0.00'
      Calculated = True
    end
    object tblPonudbeNATIV_TIP_PROSTORA: TStringField
      DisplayLabel = 'Tip prostora'
      DisplayWidth = 20
      FieldName = 'NATIV_TIP_PROSTORA'
      Size = 40
    end
    object tblPonudbePROSTIH: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prosto'
      DisplayWidth = 10
      FieldName = 'PROSTIH'
    end
    object tblPonudbeMIN_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Min_oseb'
      DisplayWidth = 10
      FieldName = 'MIN_OSEB'
    end
    object tblPonudbeMAX_OSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Max_oseb'
      DisplayWidth = 10
      FieldName = 'MAX_OSEB'
    end
    object tblPonudbeOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
      Visible = False
    end
    object tblPonudbePOGODBA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'POGODBA_ID'
      Visible = False
    end
    object tblPonudbePARTNER_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'PARTNER_ID'
      Visible = False
    end
    object tblPonudbeVRSTA_STORITVE: TFloatField
      DisplayWidth = 10
      FieldName = 'VRSTA_STORITVE'
      Visible = False
    end
    object tblPonudbeTIP_PROSTOR_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROSTOR_ID'
      Visible = False
    end
    object tblPonudbeCENIK_AI: TFloatField
      DisplayWidth = 10
      FieldName = 'CENIK_AI'
      Visible = False
    end
    object tblPonudbeCENA_NA_SOBO: TFloatField
      DisplayWidth = 10
      FieldName = 'CENA_NA_SOBO'
      Visible = False
    end
    object tblPonudbeKATEGORIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'KATEGORIJA_ID'
      Visible = False
    end
    object tblPonudbeSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
      Visible = False
    end
    object tblPonudbeLEGA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'LEGA_ID'
      Visible = False
    end
    object tblPonudbeOBROKI: TStringField
      DisplayWidth = 120
      FieldName = 'OBROKI'
      Visible = False
      Size = 120
    end
    object tblPonudbeHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      Visible = False
    end
    object tblPonudbeTIP_GOST_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_GOST_ID'
      Visible = False
    end
    object tblPonudbeTIP_PROGRAM_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PROGRAM_ID'
      Visible = False
    end
    object tblPonudbeTIP_PK_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'TIP_PK_ID'
      Visible = False
    end
    object tblPonudbeKOL_PAKET: TFloatField
      DisplayWidth = 10
      FieldName = 'KOL_PAKET'
    end
    object tblPonudbeVELJA_DO: TDateTimeField
      DisplayLabel = 'Do'
      DisplayWidth = 11
      FieldName = 'VELJA_DO'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object tblPonudbeVELJA_OD: TDateTimeField
      DisplayLabel = 'Cenik od'
      DisplayWidth = 11
      FieldName = 'VELJA_OD'
      DisplayFormat = 'dd.mm.yyyy'
    end
  end
  object dssubgost: TDataSource
    DataSet = sqlSubGost
    Left = 1194
    Top = 302
  end
  object sqldestinacije: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select distinct D.DESTINACIJA_ID, D.NAZIV, 0.0 as I'
      ' from DESTINACIJE D, STR_MESTO SM'
      'where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO'
      '  and SM.TIP_STR_MESTO = 14'
      '  and coalesce(SM.V_UPORABI,0)<>2'
      'order by D.DESTINACIJA_ID')
    Left = 234
    Top = 436
    object sqldestinacijeDESTINACIJA_ID: TFloatField
      FieldName = 'DESTINACIJA_ID'
    end
    object sqldestinacijeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqldestinacijeI: TFloatField
      FieldName = 'I'
    end
  end
  object dsdest: TDataSource
    DataSet = tbldestinacije
    Left = 172
    Top = 436
  end
  object pdestinacije: TDataSetProvider
    DataSet = sqldestinacije
    Left = 114
    Top = 436
  end
  object photeli: TDataSetProvider
    DataSet = sqlHoteli
    Constraints = False
    Exported = False
    Left = 112
    Top = 494
  end
  object dshoteli: TDataSource
    DataSet = tblhoteli
    Left = 168
    Top = 490
  end
  object pskupine: TDataSetProvider
    DataSet = sqlSkupine
    Left = 108
    Top = 536
  end
  object dsskupine: TDataSource
    DataSet = tblskupine
    Left = 166
    Top = 540
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 582
    Top = 122
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor]
      Color = 14671839
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnHighlight
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
    end
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      False)
    ImageOptions.LargeImages = frmStylesRcp.IkoneLargeRcp
    PopupMenuLinks = <>
    Style = bmsStandard
    UseSystemFont = True
    Left = 1108
    Top = 8
    PixelsPerInch = 96
    DockControlHeights = (
      0
      0
      54
      0)
    object dxBarManager1Bar1: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      BorderStyle = bbsNone
      Caption = 'Zapri'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 1031
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 873
      FloatTop = 157
      FloatClientWidth = 51
      FloatClientHeight = 52
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxButtonDummy'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'btnzapri'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = False
      Visible = True
      WholeRow = False
    end
    object dxBarManager1Bar2: TdxBar
      AllowClose = False
      AllowCustomizing = False
      AllowQuickCustomizing = False
      BorderStyle = bbsNone
      Caption = 'OBDOBJE'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 0
      DockedTop = 0
      DockingStyle = dsTop
      FloatLeft = 418
      FloatTop = 172
      FloatClientWidth = 162
      FloatClientHeight = 40
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ItemLinks = <
        item
          Visible = True
          ItemName = 'edDatumOd'
        end
        item
          BeginGroup = True
          UserDefine = [udWidth]
          UserWidth = 40
          Visible = True
          ItemName = 'edDni'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'edDatumDo'
        end
        item
          BeginGroup = True
          UserDefine = [udWidth]
          UserWidth = 53
          Visible = True
          ItemName = 'edOseb'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxTEL'
        end
        item
          Visible = True
          ItemName = 'dxStTel'
        end
        item
          Visible = True
          ItemName = 'dxTel_LOG'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'dxBarLargeButton1'
        end
        item
          Visible = True
          ItemName = 'dxBarLargeButton2'
        end
        item
          Visible = True
          ItemName = 'dxInfoBON'
        end>
      OneOnRow = False
      Row = 0
      UseOwnFont = True
      Visible = True
      WholeRow = False
    end
    object edDatumOd: TcxBarEditItem
      Caption = 'Od datuma:'
      Category = 0
      Description = 'Od datuma'
      Hint = 'Od datuma:'
      Visible = ivAlways
      OnExit = edDatumOdExit
      ShowCaption = True
      PropertiesClassName = 'TcxDateEditProperties'
      Properties.AutoSelect = False
      Properties.DateButtons = [btnClear, btnNow, btnToday]
      Properties.InputKind = ikMask
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.WeekNumbers = True
    end
    object edDni: TcxBarEditItem
      Caption = #352't. dni:'
      Category = 0
      Hint = #352't. dni:'
      Visible = ivAlways
      OnCurChange = edDniCurChange
      OnExit = edDniExit
      ShowCaption = True
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.ImmediateDropDownWhenKeyPressed = False
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15'
        '16'
        '17'
        '18'
        '19'
        '20'
        '21')
      Properties.MaxLength = 2
      InternalEditValue = 1
    end
    object edDatumDo: TcxBarEditItem
      Caption = 'Do datuma:'
      Category = 0
      Description = 'Do datuma'
      Hint = 'Do datuma:'
      Visible = ivAlways
      OnExit = edDatumOdExit
      ShowCaption = True
      PropertiesClassName = 'TcxDateEditProperties'
      Properties.AutoSelect = False
      Properties.DateButtons = [btnClear, btnNow, btnToday]
      Properties.InputKind = ikMask
      Properties.SaveTime = False
      Properties.ShowTime = False
      Properties.WeekNumbers = True
    end
    object edOseb: TdxBarSpinEdit
      Caption = #352't. oseb:'
      Category = 0
      Hint = #352't. oseb:'
      Visible = ivAlways
      OnCurChange = edOsebChange
      OnExit = edOsebExit
      ShowCaption = True
      MaxLength = 2
      MaxValue = 10.000000000000000000
      MinValue = 1.000000000000000000
      PrefixPlace = ppStart
      Value = 1.000000000000000000
    end
    object dxTEL: TdxBarLargeButton
      Caption = 'Telefon'
      Category = 0
      Hint = 'Preberi telefonsko '#353'tevilko'
      Visible = ivAlways
      LargeGlyph.SourceDPI = 96
      LargeGlyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000001974455874536F6674776172650041646F626520496D616765526561
        647971C9653C000002244944415478DA9C524D68134114FE667F3ABB09A1E2D1
        438E1E6213BD1A89C60A2AAD8D3FE74AB078563C79AD0822D4AB08A5482017AF
        568414F1A2E2A5825BB311F4E0A14AC1BF53C59FCDEE8CEFCD6E92AA3DA8B3CC
        EEECCCFBBEF9BEF79E68B7DBD79324B9ACB58610028E635F999D3D3B8FBF1806
        D36AB574A37192C0BC012C2FDF4514451069C83630612EB22CEBE9B9B9B9030E
        B370F4BDFB2B989E3A8A24893179F8082CC4B4AD0D91C8A8782A2D102BE0F193
        4755A673F8A594422E972305CA44BD7EF512BD7C0DE1C617586274B7A2B3D2AE
        3C8E8FBF49E50E0818E479128CE71F29253EF61D8CEFC8FFA1E053E4E00759CC
        F02901DBF0A497DDA251DA338192FA4C36340602F41615CA2A22587BB1450114
        A42F530B34D6DF6D1888C8E083046B7A5492A0582C0E09530584F349B6A12790
        EFE7B0FA6C15BD5E0F954A05DD6E1713E532D68200CD66932B30CCCBD082240B
        2C3FB52371A856C364BD6E82EAB4E6FD83D52AA27E9F086CF33F22A0692C646E
        79BDF2E0A151B0B7522605A1511004CF71E9E205087B1B056C81BFECC2953EA6
        1AA770E2F41938E46F861A2DA6941E9B9E818ABEC1B1ED5FCB6851B1FD311F71
        3F3239905E0E3B177603EF5DDCDA7F156118E266E10EF056E1C38D2E5CD71D25
        91DBD2D4813AD06C90BC42DEC3D7F97593FDF33AADC2775CA386030A54053966
        0F13C9ADBCD9E9740ADC8D598FE3F6D2E2B0517EEF035E5969DCE6E07C1F4D1B
        FF3E12BA3C108372FCEFF829C000DF61EE337D8A3DD40000000049454E44AE42
        6082}
      OnClick = dxTELClick
      AutoGrayScale = False
    end
    object dxStTel: TdxBarEdit
      Category = 0
      Visible = ivAlways
      OnExit = dxStTelExit
      Width = 120
    end
    object dxTel_LOG: TdxBarLargeButton
      Caption = 'Log'
      Category = 0
      Hint = 'Log'
      Visible = ivAlways
      LargeGlyph.SourceDPI = 96
      LargeGlyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
        00097048597300000EC200000EC20115284A800000019B49444154384F63A014
        30426986969696FF502606F80F048C40F0EFDF3F93BABABAB35061540032001F
        00C9F7F6F6DE6D6A6A32866A010316280D07ADADAD50160254575783E9C2C242
        D9FEFEFE554043C2602EC13000A6181B686B6B6305524A4C4C4C678034DCFB60
        40C80BE800AA8D382FC040544A1EC3CC1DD719AE3D7ACFE0D3B4E3D07F06C642
        A2BCF0E3D75F86276FBF302CD97F9B4143468081839599E1ECDD37DA8C0CFFFB
        98A06A7082EF3FFF30DC79FE9161D3C9470C971EBC6578F0F233C3EF3FFF4001
        780A18087678BD505C5AC170F7C5278603979F03F133B0D8B9BB6F188001F01A
        C8BC08A4B9717AE1CFDF7F0C0F5E7D66D875FE295C3312B003E23FC030C8C1E9
        85C76FBE322C3F7897E1F88D17501114B00E687B0390BE8ED30B9F655CC101F6
        F7DF7FB0B36100A87136905A0A4C06D7B7D6B9FFC67001C80B200C8A2A508089
        F27330182A0B83347E03E22540254B814E3F07D4FC0DA41EC50090EDC88108B2
        F9D5C7EF0C5242DCEF80DC7D40032600359F066AFE0C51819E1C91806FD30EA0
        7A0800320E83020CC8043B1B220A020C0C00844FFD3305BBDF7E000000004945
        4E44AE426082}
      OnClick = dxTel_LOGClick
    end
    object dxBarLargeButton1: TdxBarLargeButton
      Caption = 'Gosti v hotelu'
      Category = 0
      Hint = 'Seznam gostov v hotelu'
      Visible = ivAlways
      LargeGlyph.SourceDPI = 96
      LargeGlyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
        00097048597300000EC300000EC301C76FA864000001E649444154384F8D523D
        4C5351143EE7BEBE96DA1A701063C2E862E3405CD0B88B411C4D1458181C1ADC
        599A90E82A23A189C681C4CA4F4C349A30BB087130514C09616062918192D6B6
        AFEFDD7B3CE7F6AAD55BA2DFF0DE777EDE77BFFBCE41E883E9A75FAF51A21611
        71546202DA0132F395E295F7B6A1079EC0EDA583D460D03A44C06197EA82E028
        6B6A23CFE6AE775CC6C213B857DEBB1C80A9BA1092B80DEDFA319824E688DAEC
        E63310CDBF5B98B06E943C7A814A5F7094FB089AB56FFCB11C4A921A60676308
        6AE3EEC27A5A12BE80865B8E82D189A8B8A80708E723C85F12EA0930DEF02746
        88312C701A94B24E3D814AB1B085041F84EBA86573FD6080C6E5DDCF01DF5697
        F8FE712A73A67BF3BF200E31A0D7C2FB0AC8BC91D4835498F9180461DDA57F41
        1CBE2D4D6C0BF704EE3FFF726EBABCBB98A5E3972F8A85319D4477C48D2BCB64
        62025372E1EF3D985AAA5E45858F59FE26A753DCB9A2503F915AABDE588E3BCD
        1B4C29CCE477D2D9B3B395B9C227A959013E7192EFF58A033BDB9F304643E7FB
        0964F24380D8354B64A0DDA8E9309B9B597B38BA6A05A6CAD57D5E103B57818E
        23881A35DE42990242C83F339D1BB435118CA326335E10C2CDAE83E56A838FC8
        099762F3E4C8DFF153E0F54D3EDAFCC3CDBFE04D814774D1D1FF00C00FF204C1
        5182E7A1000000000049454E44AE426082}
      OnClick = dxBarLargeButton1Click
    end
    object dxBarLargeButton2: TdxBarLargeButton
      Caption = 'Zasedenost'
      Category = 0
      Hint = 'Zasedenost'
      Visible = ivAlways
      LargeGlyph.SourceDPI = 96
      LargeGlyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
        00097048597300000EC300000EC301C76FA864000000C449444154384F63A019
        7877A4E83F32860A130FE86B40D9F2E9FF9131486C701AE0DBB4E33F32068981
        0150D3D3B265D3EA8B574ED7026190D89B43C55A408DF5EF0E173E256C005073
        F6DC056941ED9BA7FA366DBFE3D3B4E36A72D7BAA947B7B4A4810D216400C856
        90E680D6AD3B7C1AB7D9837044DBA61D2043A02EC16F0008806C05698472199A
        672C8C0F6AD97A878E06346EDF0C34645574DFEA7892BDE0DBB4330D24003284
        E440846906D1600128203A1AB16906019026640C12C33480810100775373BFEC
        C3A1340000000049454E44AE426082}
      OnClick = dxBarLargeButton2Click
      AutoGrayScale = False
    end
    object dxInfoBON: TdxBarLargeButton
      Caption = 'Info BON'
      Category = 0
      Hint = 'Info BON'
      Visible = ivAlways
      LargeGlyph.SourceDPI = 96
      LargeGlyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        61000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
        00097048597300000EC300000EC301C76FA864000000A849444154384FAD90C1
        0DC2400C04DD17355C31E1C19BF0A322E01DDA811602BBF24A3EE31308586994
        B3ECB1ACD8376987F3DAE6CBC64BB3FB75BBBE65998E986DF369C70571492938
        1CF074B2C346250A8A4922CF6594914A14E8E3D4A18C54A2F091EE0AD4FA274C
        250AF425E912BCD563B214F1919774BD2C7D8AEB7F5850A512323E6A765BA67D
        6EC47A0465252E411D0747508CD112BCF37005A51C2CC1B71232147E8BD9030C
        F8EF62D6D6C9940000000049454E44AE426082}
      OnClick = dxInfoBonClick
      AutoGrayScale = False
    end
    object dxButtonDummy: TdxBarLargeButton
      Category = 0
      Enabled = False
      Visible = ivAlways
    end
    object btnzapri: TdxBarLargeButton
      Align = iaRight
      Caption = 'Zapri'
      Category = 0
      Hint = 'Zapri'
      Visible = ivNever
      OnClick = btnzapriClick
      LargeImageIndex = 0
    end
    object dxBarButton1: TdxBarButton
      Caption = 'LOG'
      Category = 0
      Hint = 'LOG'
      Visible = ivAlways
      Glyph.SourceDPI = 96
      Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        0000000000030C0C0C30414141DF606060F4686868F7686868F92020205E1717
        1743666666F2686868F7606060F4414141DF0C0C0C3000000000734A34D79F72
        55FF956D52FF5B544FFF8E8B8AFFA9A6A4FFAEAEAEFF979797FF717171FF7878
        78FF979797FFAEAEAEFFA7A4A3FF878686F8414141D700000000B4885FFFCFAE
        8FFF8C7B68FF6D6B69FFD3D3CEFF736A61FF444342FF464646FF515151FF5151
        51FF464646FF434342FF6D635BFFC4C4C4FF616161EF00000000BA8E67FFD5B7
        98FF776350FF848381FFD3D3CEFFBC8F67FF454341FFBDBDBDFFCECECEFFC2C2
        C2FFADADADFF444240FFB39074FFC4C4C4FF7E7E7EF700000000BF936BFFD7BA
        9DFF9D7F64FF797775FFD3D3CEFF766B60FF4C4C4BFF656565FF929292FF7979
        79FF656565FF4C4C4BFF73685FFFC4C4C4FF6C6C6CF000000000BF9872FDE7CE
        B6FFE2BE9CFF998D81FF919191FFE8E8E8FFDDDDDDFFC1C1C1FF919191FF9793
        8FFFD8D7D6FFDDDDDDFFC4C4C4FF919191FF2929298A010000017F593BCAD6BE
        A5FFEBD1B8FFEDD4BDFFBAB7B4FF8D8D8DFF9E9E9EFF8B8B8BFFDFDFDFFFDFCB
        BBFF847F79FF9E9E9EFF888684FF503F3EB80303030B00000000150F0A1EB998
        79F7E7D0B8FFF3DAC3FFFDF0E4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEC3
        ACFFC79E78FFD6B99CFF9F7757EE00000000000000000000000000000000755C
        45A6D4BBA1FFF3DDC9FFFDE9D8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD1B3
        98FFDABDA0FFC3A98BFF6A523EB400000000000000003C2B1A5C947E65E4A08D
        78E7CCB399FEEFD7C1FFC6AC93FFB39479FFB09073FFAD8C6FFFAB896CFFAB86
        67FFE1C7ACFFC6AA8BFD7D6856D06B5441CE1B100D5CC6A380FFBD9F82FFBC9D
        84FFBF9F85FFE6D1BEFFECCBADFFEAC9AAFFE9C7A7FFE9C5A5FFE7C2A1FFE5C0
        9DFFDBC4ABFFA68168FF937561FF8E6F5DFF805448FFCCAE8CFFE0CEBCFFD9C0
        A9FFD3B192FFB68963FFE2BD9BFFB2855EFFB0835EFFAE805BFFB07F59FFDCB3
        8EFFAC7851FFAE8362FFBF9F81FFC5AE94FF8A6253FFCCAD8BFFE1CFBEFFD8BD
        A4FFD5BAA0FFB58D6DFFDDC0A5FFB78F70FFD5BBA0FFD3B69CFFB38A6BFFD3B3
        94FFA67758FFBC9775FFBA9472FFC7B098FF896152FFAC8964E3DEC5A9FFF0DC
        CAFFF0DCCAFFEFDBC8FFEFDBC8FFEED9C5FFEDD7C3FFECD6C0FFEAD3BDFFE9D1
        BAFFE6CEB7FFE5CCB4FFE2C9AFFFB8997DFF694439EE0B0805109D7D59D1B897
        72EDB99672EDB79572EDB69470EDB28F6DEDAD8966EDA88462EDA27D5CED9B76
        56ED956E52ED8C664FED855E49ED684234D30804031700000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000}
    end
    object dxBarButton2: TdxBarButton
      Caption = 'LOG'
      Category = 0
      Description = 'LOG'
      Hint = 'LOG'
      Visible = ivAlways
      Glyph.SourceDPI = 96
      Glyph.Data = {
        424D360400000000000036000000280000001000000010000000010020000000
        000000000000C40E0000C40E0000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000041204230D3E0F7D17691BDB196E1DF3196B1DF317611BDB0D37
        0F7D040F04230000000000000000000000000000000000000000000000000000
        0000092D0B5318761CE642A052FF87CA9AFF9BD3ABFF9BD2ABFF83C796FF3D97
        4CFF17631BE609240A530000000000000000000000000000000000000000092F
        0E531A841FF46DBE83FFA8DBB5FF87CC98FF66BC7DFF64BA7CFF86CB98FFA5D9
        B4FF66B77DFF19671CF409250A53000000000000000000000000041507221987
        2AE572C287FFA8DBB2FF60BC77FF5CBA73FF59B870FF59B56FFF58B56FFF5BB7
        74FFA5D9B3FF69B87FFF17651BE5040F042200000000000000000F511E7E4CB0
        64FFAADDB4FF64C179FF5FBE71FF75C585FFD4ECD9FF8ACD99FF56B66CFF58B5
        6EFF5CB774FFA6DAB4FF419B4EFF0D3B0F7E00000000000000001B9139DB91D2
        9FFF8DD49AFF64C374FF79C987FFF2FAF4FFFFFFFFFFFDFEFDFF86CB96FF57B7
        6DFF5BB972FF85CC97FF87C79AFF17671BDB00000000000000001EA740F6A6DC
        AFFF70CA7FFF73CA80FFF0F9F1FFFFFFFFFFEBF7EDFFFFFFFFFFFBFDFCFF88CD
        96FF5BB971FF67BE7DFFA0D7AFFF1A761DF6000000000000000025AE48F6A7DD
        B1FF72CC80FF66C773FFB0E1B7FFD2EED6FF63C170FFB8E3BFFFFFFFFFFFFBFD
        FCFF8CD099FF69C17EFFA1D7AEFF1A7B1DF6000000000000000027A148DB95D7
        A1FF91D79BFF69C976FF64C66FFF61C46EFF61C36FFF61C26FFFB9E4C0FFFFFF
        FFFFE3F4E6FF8BD199FF8BCE9DFF18751BDB00000000000000001A5E2C7E57BF
        70FFAFE1B7FF6DCC7AFF68C872FF65C770FF63C56EFF62C46EFF63C471FFB6E3
        BEFF6FC77EFFACDFB5FF48A95EFF0E47137E0000000000000000081A0C222FAB
        4CE57FCE90FFAEE1B5FF6DCC7AFF6ACA76FF68C872FF68C874FF68C875FF6BC9
        79FFACDFB4FF76C489FF198728E5041406220000000000000000000000001340
        1F5332B851F47FCE90FFAFE1B7FF92D89DFF77CE83FF77CE83FF92D89DFFAEE1
        B5FF78C88BFF1C9630F409331253000000000000000000000000000000000000
        000014411F5331AF50E659C274FF96D7A3FFA5DCAEFFA5DCAEFF95D6A1FF50B9
        6AFF1C9A3CE60A37155300000000000000000000000000000000000000000000
        000000000000091C0D231D612E7D31A74EDB2FB450F32BB24EF3259F46DB155A
        287D05190B230000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000000000000000000000000000}
    end
  end
  object wr: TcxGridViewRepository
    Left = 54
    Top = 140
    object lgostov: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = lgostovCustomDrawCell
      DataController.DataSource = dssubgost
      DataController.KeyFieldNames = 'GOST_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.ApplyChanges = fracDelayed
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      object lgostovNAZIV: TcxGridDBColumn
        Caption = 'Ime gosta'
        DataBinding.FieldName = 'NAZIV'
      end
      object lgostovNAS_ULICA: TcxGridDBColumn
        Caption = 'Naslov'
        DataBinding.FieldName = 'NAS_ULICA'
      end
      object lgostovNAS_KRAJ: TcxGridDBColumn
        Caption = 'Kraj'
        DataBinding.FieldName = 'NAS_KRAJ'
      end
      object lgostovDAT_ROJSTVA: TcxGridDBColumn
        Caption = 'Rojen'
        DataBinding.FieldName = 'DAT_ROJSTVA'
      end
      object lgostovCRM: TcxGridDBColumn
        DataBinding.FieldName = 'CRM'
      end
      object lgostovSTATUS: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'STATUS'
      end
      object lgostovOPOMBA: TcxGridDBColumn
        Caption = 'Opomba'
        DataBinding.FieldName = 'OPOMBA'
      end
      object lgostovOZNAKA: TcxGridDBColumn
        Caption = 'Dr'#382'ava'
        DataBinding.FieldName = 'OZNAKA'
      end
      object lgostovTEL: TcxGridDBColumn
        Caption = 'Telefon'
        DataBinding.FieldName = 'TEL'
      end
      object lgostovEMAIL: TcxGridDBColumn
        Caption = 'Email'
        DataBinding.FieldName = 'EMAIL'
      end
      object lgostovSPOL: TcxGridDBColumn
        Caption = 'Spol'
        DataBinding.FieldName = 'SPOL'
        Visible = False
      end
      object lgostovNAS_POSTA: TcxGridDBColumn
        DataBinding.FieldName = 'NAS_POSTA'
        Visible = False
      end
      object lgostovDRZAVA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'DRZAVA_ID'
        Visible = False
      end
      object lgostovFAX: TcxGridDBColumn
        DataBinding.FieldName = 'FAX'
        Visible = False
      end
      object lgostovGOST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'GOST_ID'
        Visible = False
      end
      object lgostovPOPUST_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POPUST_ID'
        Visible = False
      end
      object lgostovODSTOTEK: TcxGridDBColumn
        DataBinding.FieldName = 'ODSTOTEK'
        Visible = False
      end
    end
  end
  object sqlPon_exact_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT'
      '    CENIK.OBRAT_ID,'
      '    SUBSTRING(STR_MESTO.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    CASE WHEN SIGN(999000 - CENIK.POGODBA_ID) = 1'
      
        '         THEN CAST(CENIK.POGODBA_ID AS VARCHAR)+'#39'-'#39'+CAST(POGODBA' +
        '.KON_OSEBA AS VARCHAR)'
      '         ELSE VCE.NAZIV'
      '    END'#9'as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      
        '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORITV' +
        'E,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      
        '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV) AS NATIV_TIP_PR' +
        'OSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    ROUND(AVG(CENIK_VR.CENA) / COALESCE(CENIK_SEST.KOLICINA, 1),' +
        '4) AS CENA,'
      '    ROUND(AVG(CENIK_VR.CENA),4) CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '         ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB'
      '  FROM'
      '    ('
      '    SELECT'
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM'
      '    WHERE I < :StNocitev'
      '    ) DAN'
      '    INNER JOIN (('
      
        '                SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.D' +
        'AT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV' +
        ','
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '           FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(COALESCE(DRUGA.DAT_VELJ_OD-1, :Datum' +
        'Od + :StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      
        #9#9#9#9#9'(SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS DAT_VELJ_OD' +
        ' FROM CENIK'
      #9#9#9#9#9'WHERE DAT_VELJ_OD <= :DatumOd'
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9'GROUP BY POGODBA_ID,OBRAT_ID'
      #9#9#9#9#9'UNION'
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9') PRVA LEFT OUTER JOIN'
      #9#9#9#9#9'('
      #9#9#9#9#9'SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD FROM CENIK'
      
        #9#9#9#9#9'WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :DatumOd + :StNo' +
        'citev - 1'
      #9#9#9#9#9#9'AND VRSTA_STORITVE = 3'
      #9#9#9#9#9#9'AND POGODBA_ID IN (999999,999998)'
      #9#9#9#9#9#9'AND POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9#9') DRUGA'
      #9#9#9#9#9'ON DRUGA.DAT_VELJ_OD > PRVA.DAT_VELJ_OD'
      #9#9#9#9#9#9'AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID'
      #9#9#9#9#9#9'AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID'
      #9#9#9#9#9'GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DAT_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      '                  AND CENIK.VRSTA_STORITVE = 3'
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.POGODBA_ID, CENIK.OBRAT_ID, CENIK.DAT_VELJ_OD, ' +
        'CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS'
      '                FROM CENIK'
      
        #9#9#9#9'WHERE         (COALESCE(CENIK.PONUDBA,1) = :PONUDBA OR 0 = :' +
        'PONUDBA)'
      '                  AND CENIK.VRSTA_STORITVE = 3'
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM'
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = CASE WHEN SIGN(:MAX_POG_CENIK - CENIK.PO' +
        'GODBA_ID) = 1 THEN :MAX_POG_CENIK ELSE CENIK.POGODBA_ID'#9'END'
      '        AND VCE.REC_ZDR = 1'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      '        AND ((VCE.VELJA_OD IS NULL)'
      
        #9#9#9'OR (CONVERT (DATE, GETDATE()) BETWEEN VCE.VELJA_OD AND VCE.VE' +
        'LJA_DO))'
      '        AND ((VCE.PRIHODI_OB IS NULL)'
      #9#9#9'OR (1=1))'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)'
      '    INNER JOIN CENIK_VR'
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST'
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_SEST.VRSTA_STORITVE = 1'
      '    INNER JOIN STORITEV'
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID'
      '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL'
      '        END AS SERVICE,'
      
        #9#9'CAST(O.ZAJTRK AS VARCHAR) + CAST(O.KOSILO AS VARCHAR) + CAST(O' +
        '.VECERJA AS VARCHAR) AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM'
      '        ('
      '        SELECT'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI'
      '        ) O'
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID'
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      '    INNER JOIN'
      '      ('
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM'
      '        ('
      '        SELECT'
      '          TI1.OBRAT_ID,'
      '          TI1.TIP_PROSTOR_ID,'
      
        '          CASE WHEN TI1.PROSTO > SO.PROSTO THEN SO.PROSTO ELSE T' +
        'I1.PROSTO END'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END'
      '          AS PROSTIH'
      '        FROM'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            KAPACITETA'
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L))'
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L))'
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) )'
      '            AS PROSTO,'
      '            DATUM'
      '          FROM'
      '            INVERTI'
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo'
      '          ) TI1'
      '          INNER JOIN'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID,'
      '            COUNT(PROSTOR_ID) AS PROSTO'
      '          FROM'
      '            ('
      '            SELECT'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      '            FROM'
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS'
      '                ON BS.OBRAT_ID = I.OBRAT_ID'
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID'
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0'
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= CONVERT' +
        ' (DATE, GETDATE())) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY'
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID,'
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            ) SO1'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID'
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '          LEFT OUTER JOIN'
      '          ('
      '          SELECT'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID,'
      
        '  '#9#9#9'SUM( CASE WHEN SIGN(CAST(DAN.DATUM AS FLOAT) - ROUND(CAST(G' +
        'ETDATE() AS FLOAT),0,1) - OPCIJA + 1) = 1 THEN STEVILO ELSE 0 EN' +
        'D) AS KOLIKO_S'
      '          FROM'
      '            ('
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            INNER JOIN ZAKUP'
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1'
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo'
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0'
      '          GROUP BY'
      '            OBRAT_ID,'
      '            DATUM,'
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID'
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN'
      '          ('
      '          SELECT'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID,'
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID,'
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S'
      '          FROM'
      '            REZERVACIJA'
      '            INNER JOIN REZERV_DOLOCILA'
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN'
      '            ('
      '            SELECT'
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM'
      '            WHERE I < :StNocitev'
      '            ) DAN'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O)'
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39
      '          GROUP BY'
      '            DAN.DATUM,'
      '            REZERV_DOLOCILA.OBRAT_ID,'
      '            REZERV_DOLOCILA.TIP_PROSTORA'
      '          ) R1'
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID'
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID'
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID,'
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID'
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      
        '    AND :StNocitev BETWEEN 1 AND CASE WHEN COALESCE(CENIK_SEST.M' +
        'AX_KOLICINA, 0) = 0 THEN 255 ELSE CENIK_SEST.MAX_KOLICINA END'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTRING(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      '    CASE WHEN SIGN(999000 - CENIK.POGODBA_ID) = 1'
      
        #9#9' THEN CAST(CENIK.POGODBA_ID AS VARCHAR)+'#39'-'#39'+CAST(POGODBA.KON_O' +
        'SEBA AS VARCHAR)'
      #9#9' ELSE VCE.NAZIV'
      #9'END,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    COALESCE(NAZIVI_TP.NAZIV, TIP_PROSTOR.NAZIV),'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 1050
    Top = 446
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object sqlService: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 1 as SERVICE_ID,'
      '       '#39'BB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'union'
      'select 2 as SERVICE_ID,'
      '       '#39'HB'#39' as SERVICE_NAZIV,'
      '       1.0 as I'
      'from dual'
      'union'
      'select 3 as SERVICE_ID,'
      '       '#39'FB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'union'
      'select 4 as SERVICE_ID,'
      '       '#39'Najem'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'from dual'
      'order by SERVICE_ID')
    Left = 230
    Top = 598
  end
  object sqlService_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select 1.0 as SERVICE_ID,'
      '       '#39'BB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'union'
      'select 2.0 as SERVICE_ID,'
      '       '#39'HB'#39' as SERVICE_NAZIV,'
      '       1.0 as I'
      'union'
      'select 3.0 as SERVICE_ID,'
      '       '#39'FB'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'union'
      'select 4.0 as SERVICE_ID,'
      '       '#39'Najem'#39' as SERVICE_NAZIV,'
      '       0.0 as I'
      'order by SERVICE_ID')
    Left = 302
    Top = 600
  end
  object dsService: TDataSource
    DataSet = tblService
    Left = 164
    Top = 596
  end
  object psService: TDataSetProvider
    DataSet = sqlService
    Left = 106
    Top = 596
  end
  object sqlPromGost: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select  /*+ cursor_sharing_exact */'
      '       '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      
        '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod, RD.DATUM_KON - R' +
        'D.DATUM_ZAC Dni,'
      '       TP.NAZIV Tip_prostor,'
      '       REZERV_SOBA.PROSTOR_ID Soba,'
      
        '       RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB Oseb, RD.KORISTI_OSEB P' +
        'rij,'
      
        '       SubStr(LTrim(coalesce(R.OPOMBA,'#39#39') || '#39' '#39' || coalesce(RD.' +
        'OPOMBA,'#39#39')),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '                        left outer join (select REZERVACIJA_ID, ' +
        'DOLOCILO_ID,'
      
        '                                                MIN (PROSTOR_ID)' +
        ' PROSTOR_ID'
      '                                         from REZERV_PROSTORI'
      
        '                                         group by REZERVACIJA_ID' +
        ', DOLOCILO_ID) REZERV_SOBA on RD.REZERVACIJA_ID = REZERV_SOBA.RE' +
        'ZERVACIJA_ID'
      
        '                                                                ' +
        '                          and RD.DOLOCILO_ID = REZERV_SOBA.DOLOC' +
        'ILO_ID'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and nvl(RD.VRSTA_PROSTORA,0) = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       Trunc(PR.DAT_PRI) Prihod, PR.DAT_ODH Odhod, PR.DAT_ODH - ' +
        'Trunc(PR.DAT_PRI) Dni,'
      '       TP.NAZIV Tip_prostor,'
      '       PM.PROSTOR_ID Soba,'
      '       1.0 Sob, 1.0 Oseb, 1.0 Prij,'
      '       SubStr(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 1164
    Top = 184
    ParamData = <
      item
        Name = 'G_id'
        DataType = ftFloat
        ParamType = ptInput
        Value = '308980'
      end>
    object sqlPromGostOPERACIJA: TStringField
      DisplayLabel = 'Op.'
      FieldName = 'OPERACIJA'
      Size = 1
    end
    object sqlPromGostR_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'R_ID'
    end
    object sqlPromGostD_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'D_ID'
      Visible = False
    end
    object sqlPromGostP_ID: TFloatField
      FieldName = 'P_ID'
      Visible = False
    end
    object sqlPromGostHOTEL: TStringField
      DisplayLabel = 'Hotel'
      FieldName = 'HOTEL'
      Size = 30
    end
    object sqlPromGostIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlPromGostPRIHOD: TDateTimeField
      DisplayLabel = 'Prihod'
      DisplayWidth = 10
      FieldName = 'PRIHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostODHOD: TDateTimeField
      DisplayLabel = 'Odhod'
      DisplayWidth = 10
      FieldName = 'ODHOD'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object sqlPromGostDNI: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Dni'
      FieldName = 'DNI'
    end
    object sqlPromGostTIP_PROSTOR: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'TIP_PROSTOR'
      Size = 30
    end
    object sqlPromGostSOBA: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'SOBA'
      Origin = 'SOBA'
    end
    object sqlPromGostSOB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Sob'
      FieldName = 'SOB'
    end
    object sqlPromGostOSEB: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Oseb'
      FieldName = 'OSEB'
    end
    object sqlPromGostPRIJ: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Prij'
      FieldName = 'PRIJ'
    end
    object sqlPromGostOPOMBA: TStringField
      DisplayLabel = 'Opomba'
      DisplayWidth = 200
      FieldName = 'OPOMBA'
      Size = 200
    end
    object sqlPromGostCENIK: TStringField
      DisplayLabel = 'Cenik'
      FieldName = 'CENIK'
      Size = 30
    end
    object sqlPromGostS_ID: TFloatField
      Alignment = taLeftJustify
      FieldName = 'S_ID'
    end
    object sqlPromGostSTORITEV: TStringField
      DisplayLabel = 'Storitev'
      FieldName = 'STORITEV'
      Size = 30
    end
    object sqlPromGostCENA: TFloatField
      DisplayLabel = 'Cena'
      FieldName = 'CENA'
    end
    object sqlPromGostPOG: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Pog.'
      FieldName = 'POG'
    end
    object sqlPromGostPARTNER: TStringField
      DisplayLabel = 'Partner'
      FieldName = 'PARTNER'
      Size = 80
    end
    object sqlPromGostSTATUS_R: TStringField
      DisplayLabel = 'Stat R.'
      FieldName = 'STATUS_R'
      Size = 1
    end
    object sqlPromGostSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPromGostOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Visible = False
    end
  end
  object dsPromGost: TDataSource
    DataSet = sqlPromGost
    Left = 1230
    Top = 188
  end
  object sqlPromGost_ms: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select '#39'R'#39' Operacija,'
      '       RD.REZERVACIJA_ID R_ID, RD.DOLOCILO_ID D_ID, 0.0 P_ID,'
      '       SM.NAZIV Hotel, RD.NAZIV_OSEBA Ime_gosta,'
      '       RD.DATUM_ZAC Prihod, RD.DATUM_KON Odhod,'
      
        '       CAST(RD.DATUM_KON as FLOAT) -  CAST(RD.DATUM_ZAC AS FLOAT' +
        ') Dni,'
      '       TP.NAZIV Tip_prostor,'
      '       REZERV_SOBA.PROSTOR_ID Soba,'
      
        '       RD.KOLIKO_SOB Sob, RD.KOLIKO_OSEB Oseb, RD.KORISTI_OSEB P' +
        'rij,'
      
        '       SUBSTRING(LTrim(coalesce(R.OPOMBA,'#39#39') + '#39' '#39' + coalesce(RD' +
        '.OPOMBA,'#39#39')),1,200) Opomba,'
      
        '       case when RS.POGODBA_ID is not null then coalesce(VC.NAZI' +
        'V,'#39'Pogodbeni'#39') end Cenik,'
      '       RS.STORITEV_ID S_ID, S.NAZIV Storitev, RS.CENA Cena,'
      '       R.POGODBA_ID Pog, P.NAZIV Partner, RD.OBRAT_ID,'
      '       R.STATUS Status_R, RD.STATUS Status'
      
        'from REZERV_DOLOCILA RD left outer join REZERV_STORITVE RS on RD' +
        '.REZERVACIJA_ID = RS.REZERVACIJA_ID and'
      
        '                                                              RD' +
        '.DOLOCILO_ID = RS.DOLOCILO_ID and'
      
        '                                                              RS' +
        '.VRSTA_STORITVE = 3'
      
        '                        left outer join STORITEV S on RS.VRSTA_S' +
        'TORITVE = S.VRSTA_STORITVE and'
      
        '                                                      RS.STORITE' +
        'V_ID = S.STORITEV_ID'
      
        '                        left outer join VRSTA_CENIKA VC on RS.PO' +
        'GODBA_ID = VC.CENIK_ID and'
      
        '                                                           VC.RE' +
        'C_ZDR = 1'
      
        '                        left outer join (select REZERVACIJA_ID, ' +
        'DOLOCILO_ID,'
      
        '                                                MIN (PROSTOR_ID)' +
        ' PROSTOR_ID'
      '                                         from REZERV_PROSTORI'
      
        '                                         group by REZERVACIJA_ID' +
        ', DOLOCILO_ID) REZERV_SOBA on RD.REZERVACIJA_ID = REZERV_SOBA.RE' +
        'ZERVACIJA_ID'
      
        '                                                                ' +
        '                          and RD.DOLOCILO_ID = REZERV_SOBA.DOLOC' +
        'ILO_ID'
      
        '     ,REZERVACIJA R left outer join PARTNER P on R.PARTNER_ID = ' +
        'P.PARTNER_ID'
      '     ,STR_MESTO SM, TIP_PROSTOR TP'
      
        '     ,(select REZERVACIJA_ID,DOLOCILO_ID from REZERV_DOLOCILA wh' +
        'ere GOST_ID = :G_id'
      '       union'
      
        '       select REZERVACIJA_ID,POSTAVKA_ID as DOLOCILO_ID from PRI' +
        'JAVA where GOST_ID = :G_id) RG'
      'where RD.REZERVACIJA_ID = R.REZERVACIJA_ID'
      '  and RD.OBRAT_ID = SM.STR_MESTO_ID'
      '  and RD.TIP_PROSTORA = TP.TIP_PROSTOR_ID'
      '  and IsNull(RD.VRSTA_PROSTORA,0) = TP.VRSTA_PROSTORA'
      '  and RD.REZERVACIJA_ID = RG.REZERVACIJA_ID'
      '  and RD.DOLOCILO_ID = RG.DOLOCILO_ID'
      'union'
      'select '#39'P'#39' Operacija,'
      
        '       PR.REZERVACIJA_ID R_ID, PR.POSTAVKA_ID D_ID, PR.PRIJAVA_I' +
        'D P_ID,'
      '       SM.NAZIV Hotel, G.NAZIV Ime_gosta,'
      
        '       CAST(ROUND(CAST(PR.DAT_PRI AS FLOAT),0,1) AS DATETIME) Pr' +
        'ihod, PR.DAT_ODH Odhod,'
      
        '       CAST(PR.DAT_ODH as FLOAT) -  ROUND(CAST(PR.DAT_PRI AS FLO' +
        'AT),0,1)  Dni,'
      '       TP.NAZIV Tip_prostor,'
      '       PM.PROSTOR_ID Soba,'
      '       1.0 Sob, 1.0 Oseb, 1.0 Prij,'
      '       SUBSTRING(coalesce(PR.OPOMBA,'#39#39'),1,200) Opomba,'
      
        '       coalesce(VC.NAZIV,'#39'Pogodbeni'#39') Cenik, PM.STORITEV_ID S_ID' +
        ', S.NAZIV Storitev, PM.CENA_SIT Cena,'
      '       PM.POGODBA_ID Pog, P.NAZIV Partner, PR.OBRAT_ID,'
      '       PR.PRIJAVLJEN Status_R, PM.PRIJAVLJEN Status'
      
        'from PRIJAVA PR left outer join PARTNER P on PR.SKUPINA_ID = P.P' +
        'ARTNER_ID'
      
        '     ,PREMESTITEV PM left outer join VRSTA_CENIKA VC on PM.POGOD' +
        'BA_ID = VC.CENIK_ID and VC.REC_ZDR = 1'
      '     ,GOST G, STR_MESTO SM, TIP_PROSTOR TP, STORITEV S'
      'where PR.OBRAT_ID = SM.STR_MESTO_ID'
      '  and PR.GOST_ID = G.GOST_ID'
      '  and PM.VRSTA_STORITVE = S.VRSTA_STORITVE'
      '  and PM.STORITEV_ID = S.STORITEV_ID'
      '  and PM.TIP_PROSTOR_ID = TP.TIP_PROSTOR_ID'
      '  and PM.VRSTA_PROSTORA = TP.VRSTA_PROSTORA'
      '  and PM.VRSTA_STORITVE = 3'
      '  and PM.STATUS = '#39'A'#39
      '  and PR.PRIJAVA_ID = PM.PRIJAVA_ID'
      '  and PR.GOST_ID = :G_id'
      'order by Prihod desc, Operacija')
    Left = 1314
    Top = 184
    ParamData = <
      item
        Name = 'G_id'
        DataType = ftFloat
        ParamType = ptInput
        Value = '308980'
      end>
  end
  object sqlCall_LOG: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select L.TEL, L.DATUM, L.IME_GOSTA, L.GOST_ID, L.OPOMBA,'
      '       O.NAZIV'
      
        'from CALL_C_LOG L left outer join OSEBJE O on L.OSEBA_ID = O.OSE' +
        'BA_ID'
      'where L.TEL = :Tel'
      'order by L.TEL, L.DATUM desc'
      '')
    Left = 1220
    Top = 448
    ParamData = <
      item
        Name = 'Tel'
        DataType = ftString
        ParamType = ptInput
      end>
    object sqlCall_LOGTEL: TStringField
      DisplayLabel = 'Telefon'
      DisplayWidth = 20
      FieldName = 'TEL'
      Size = 50
    end
    object sqlCall_LOGDATUM: TDateTimeField
      DisplayLabel = 'Datum'
      FieldName = 'DATUM'
      DisplayFormat = 'dd.mm.yyyy hh:nn'
    end
    object sqlCall_LOGIME_GOSTA: TStringField
      DisplayLabel = 'Ime gosta'
      DisplayWidth = 30
      FieldName = 'IME_GOSTA'
      Size = 50
    end
    object sqlCall_LOGGOST_ID: TFloatField
      DisplayLabel = 'Gost id'
      FieldName = 'GOST_ID'
    end
    object sqlCall_LOGNAZIV: TStringField
      DisplayLabel = 'Oseba'
      DisplayWidth = 30
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlCall_LOGOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 500
    end
  end
  object dsCall_LOG: TDataSource
    DataSet = sqlCall_LOG
    Left = 1300
    Top = 448
  end
  object cxPropertiesStore1: TcxPropertiesStore
    Components = <>
    StorageName = 'cxPropertiesStore1'
    Left = 552
    Top = 46
  end
  object sqlPon_brez_invr: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      
        '--    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORI' +
        'TVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      
        '--    TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    ('
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               '
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               '
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               '
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        ('
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O               '
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPIN' +
        'A_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '    INNER JOIN INVERTI ON INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.T' +
        'IP_PROSTOR_ID'
      '                      AND INVERTI.OBRAT_ID = CENIK.OBRAT_ID'
      '                      AND INVERTI.PROSTOR_ID = 0'
      '                      AND INVERTI.DATUM = :DatumOd'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    --COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      
        '    --TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 908
    Top = 494
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object tbldestinacije: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pdestinacije'
    Left = 48
    Top = 432
    object tbldestinacijeDESTINACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DESTINACIJA_ID'
    end
    object tbldestinacijeNAZIV: TStringField
      DisplayWidth = 50
      FieldName = 'NAZIV'
      Size = 50
    end
    object tbldestinacijeI: TFloatField
      DisplayWidth = 10
      FieldName = 'I'
    end
  end
  object tblhoteli: TClientDataSet
    Aggregates = <>
    FetchOnDemand = False
    Params = <>
    ProviderName = 'photeli'
    OnFilterRecord = tblhoteliFilterRecord
    Left = 46
    Top = 488
    object tblhoteliHOTEL_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'HOTEL_ID'
      ProviderFlags = []
    end
    object tblhoteliHOTEL_NAZIV: TStringField
      DisplayLabel = 'HOTEL'
      DisplayWidth = 50
      FieldName = 'HOTEL_NAZIV'
      ProviderFlags = []
      Size = 50
    end
    object tblhoteliI: TFloatField
      DefaultExpression = '0'
      DisplayWidth = 10
      FieldName = 'I'
      ProviderFlags = []
    end
    object tblhoteliDESTINACIJA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'DESTINACIJA_ID'
      ProviderFlags = []
      Visible = False
    end
    object tblhoteliOBRAT_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'OBRAT_ID'
    end
  end
  object tblskupine: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'pskupine'
    Left = 44
    Top = 538
    object tblskupineSKUPINA_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SKUPINA_ID'
    end
    object tblskupineSKUPINA_NAZIV: TStringField
      DisplayWidth = 30
      FieldName = 'SKUPINA_NAZIV'
      Size = 30
    end
    object tblskupineI: TFloatField
      DisplayWidth = 10
      FieldName = 'I'
    end
  end
  object tblService: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'psService'
    Left = 65470
    Top = 894
    object tblServiceSERVICE_ID: TFloatField
      DisplayWidth = 10
      FieldName = 'SERVICE_ID'
    end
    object tblServiceSERVICE_NAZIV: TStringField
      DisplayWidth = 5
      FieldName = 'SERVICE_NAZIV'
      Size = 5
    end
    object tblServiceI: TFloatField
      DisplayWidth = 10
      FieldName = 'I'
    end
  end
  object sqlPon_brez_invrTPS: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      
        '--    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORI' +
        'TVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      
        '--    TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    ('
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               '
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               '
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               '
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        ('
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O               '
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN (SELECT DISTINCT STORITEV_ID, TIP_PROSTOR_ID FROM' +
        ' TIP_PROSTOR_STORITEV) TIP_PROSTOR_STORITEV'
      '      ON TIP_PROSTOR_STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      '    INNER JOIN TIP_PROSTOR'
      
        '      ON TIP_PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR_STORITEV.TIP_P' +
        'ROSTOR_ID'
      
        '        AND TIP_PROSTOR.VRSTA_PROSTORA = 0                      ' +
        '                   '
      '        AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPINA_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '    INNER JOIN INVERTI ON INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.T' +
        'IP_PROSTOR_ID'
      '                      AND INVERTI.OBRAT_ID = CENIK.OBRAT_ID'
      '                      AND INVERTI.PROSTOR_ID = 0'
      '                      AND INVERTI.DATUM = :DatumOd'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      
        '  WHERE :StNocitev BETWEEN CENIK_SEST.KOLICINA AND CASE WHEN CEN' +
        'IK_SEST.KOLICINA = 1 THEN 255 ELSE CENIK_SEST.KOLICINA END'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    --COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      
        '    --TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 988
    Top = 526
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object sqlPon_brez_invr_all: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'SELECT '
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      
        '--    COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV) AS NAZIV_STORI' +
        'TVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      
        '--    TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    0.0 as PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    ('
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      '                UNION'
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        '                WHERE CENIK.VRSTA_STORITVE = 3                  ' +
        '                          '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               '
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (COALESCE(VCE.PONUDBA,1) = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        '    '
      '    INNER JOIN CENIK_VR '
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               '
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               '
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      '      ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      '       AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        '       AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MES' +
        'TO.FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      ('
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        ('
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        GROUP BY C.CENIK_AI '
      '        ) O               '
      '      ) S'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPIN' +
        'A_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      
        '    INNER JOIN INVERTI ON INVERTI.TIP_PROSTOR_ID = TIP_PROSTOR.T' +
        'IP_PROSTOR_ID'
      '                      AND INVERTI.OBRAT_ID = CENIK.OBRAT_ID'
      '                      AND INVERTI.PROSTOR_ID = 0'
      '                      AND INVERTI.DATUM = :DatumOd'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      '      ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      '       AND NAZIVI_TP.VRSTA_STORITVE = 95'
      '       AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        '       AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.F' +
        'IRMA)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '    INNER JOIN DESTINACIJE D'
      '      ON D.DESTINACIJA_ID = H.DESTINACIJA_ID'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(D.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    --COALESCE(NAZIVI_STOR.NAZIV, STORITEV.NAZIV),'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      
        '    --TIP_PROSTOR.NAZIV||case when NAZIVI_TP.NAZIV is not null t' +
        'hen '#39' - '#39'||NAZIVI_TP.NAZIV end,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 1004
    Top = 494
    ParamData = <
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
  object sqlPon_all_old: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT :HINT_replace'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3) as DEST,'
      '    H.NAZIV AS NAZIV_OBRAT,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0) AS PARTNER_ID,'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV) as CENIK_OPIS,'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV AS NAZIV_STORITVE,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV AS NATIV_TIP_PROSTORA,'
      '    MIN(CENIK.CENIK_AI) AS CENIK_AI,'
      
        '    MIN(CENIK.DAT_VELJ_OD) VELJA_OD, MAX(CENIK.DAT_VELJ_DO) VELJ' +
        'A_DO,'
      '    COALESCE(CENIK_SEST.KOLICINA, 1) AS KOL_PAKET,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end / coalesce(CENIK_SES' +
        'T.KOLICINA,1)'
      
        '                                 else CENIK_VR.CENA / coalesce(C' +
        'ENIK_SEST.KOLICINA,1)'
      '                                 end)) as CENA,'
      
        '    AVG(coalesce(CD.CENA_IZHODNA,case when (mod(to_char(DAN.DATU' +
        'M, '#39'J'#39'), 7) + 1 in (5,6)) OR (PRAZ.DATUM is not null)'
      
        '                                 then case when CENIK_VR.CENA2=0' +
        ' then CENIK_VR.CENA else CENIK_VR.CENA2 end'
      '                                 else CENIK_VR.CENA'
      '                                 end)) as CENA_IZ_CENIKA,'
      '    COALESCE(STORITEV.CENA_NA_SOBO, 0) AS CENA_NA_SOBO,'
      '    COALESCE(STORITEV.ODBITEK_DAN, 0) AS ODBITEK_DAN,'
      '    COALESCE(STORITEV.OBLIKA_PAKETA, 0) AS OBLIKA_PAKETA,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    COALESCE(TIP_PROSTOR.SKUPINA_ID, 0) AS SKUPINA_ID,'
      '    COALESCE(TIP_PROSTOR.LEGA_ID, 0) AS LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39') AS SERVICE,'
      '    COALESCE(S.OBROKI,'#39'000'#39') AS OBROKI,'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    COALESCE(STORITEV.CENA_SU, 1) AS MIN_OSEB,'
      '    CASE'
      '      WHEN COALESCE(STORITEV.CENA_SU, 1) = 1 THEN 1'
      '      ELSE TIP_PROSTOR.ST_LEZISC + TIP_PROSTOR.ST_POM_LEZISC'
      '    END AS MAX_OSEB '
      '  FROM '
      '    (/* DAN ****************************************/'
      '    SELECT '
      '      :DatumOd + I AS DATUM'
      '    FROM ENUM '
      '    WHERE I < :StNocitev'
      '    ) DAN '
      '    /* end DAN ***************************************/'
      '    INNER JOIN (('
      
        '                SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.O' +
        'BRAT_ID, CENIK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV' +
        '_ID, CENIK.NAZIV,'
      
        '                       CTERM.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK,'
      '                (SELECT  PRVA.POGODBA_ID, PRVA.OBRAT_ID,'
      '                        PRVA.DAT_VELJ_OD AS DAT_VELJ_OD,'
      
        '                        MIN(NVL(DRUGA.DAT_VELJ_OD-1,:DatumOd + :' +
        'StNocitev - 1)) as DAT_VELJ_DO'
      '                FROM'
      '                ('
      
        '                SELECT POGODBA_ID,OBRAT_ID,MAX(DAT_VELJ_OD) AS D' +
        'AT_VELJ_OD FROM CENIK'
      '                WHERE DAT_VELJ_OD <= :DatumOd'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                GROUP BY POGODBA_ID,OBRAT_ID'
      '                UNION'
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK'
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1'
      '                  AND (WEB = :WEB OR -1 = :WEB)'
      '                  AND VRSTA_STORITVE = 3'
      '                  AND POGODBA_ID IN (999999,999998)'
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) PRVA,'
      '                ('
      
        '                SELECT DISTINCT POGODBA_ID,OBRAT_ID,DAT_VELJ_OD ' +
        'FROM CENIK '
      
        '                WHERE DAT_VELJ_OD BETWEEN :DatumOd + 1 AND :Datu' +
        'mOd + :StNocitev - 1 '
      '                  AND (WEB = :WEB OR -1 = :WEB) '
      '                  AND VRSTA_STORITVE = 3 '
      '                  AND POGODBA_ID IN (999999,999998) '
      
        '                  AND (POGODBA_ID IN (:POGODBA_ID_replace) OR -1' +
        ' IN (:POGODBA_ID_replace))'
      '                  AND POGODBA_ID > :MEJNI_CENIK_ID'
      '                ) DRUGA'
      '                WHERE DRUGA.DAT_VELJ_OD(+) > PRVA.DAT_VELJ_OD'
      '                  AND PRVA.POGODBA_ID = DRUGA.POGODBA_ID(+)  '
      '                  AND PRVA.OBRAT_ID = DRUGA.OBRAT_ID(+)'
      
        '                GROUP BY PRVA.POGODBA_ID, PRVA.OBRAT_ID, PRVA.DA' +
        'T_VELJ_OD'
      '                ) CTERM'
      '                WHERE CENIK.POGODBA_ID = CTERM.POGODBA_ID'
      '                  AND CENIK.OBRAT_ID = CTERM.OBRAT_ID'
      '                  AND CENIK.DAT_VELJ_OD = CTERM.DAT_VELJ_OD'
      
        '                  AND (CENIK.WEB = :WEB OR -1 = :WEB)           ' +
        '                         --Marker, da se cenik uporablja za WebR' +
        'ezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      '                )'
      #9#9#9#9'UNION'
      
        #9#9#9#9'SELECT CENIK.CENIK_ID, CENIK.POGODBA_ID, CENIK.OBRAT_ID, CEN' +
        'IK.DAT_VELJ_OD, CENIK.VRSTA_STORITVE, CENIK.STORITEV_ID, CENIK.N' +
        'AZIV,'
      
        '                       CENIK.DAT_VELJ_DO, CENIK.CENIK_AI, CENIK.' +
        'TT_VKLJUCENA, CENIK.WEB, CENIK.M_ACCESS '
      '                FROM CENIK'
      
        #9#9#9#9'WHERE (CENIK.WEB = :WEB OR -1 = :WEB)                       ' +
        '             --Marker, da se cenik uporablja za WebRezervacije '
      
        '                  AND CENIK.VRSTA_STORITVE = 3                  ' +
        '                         --Bivanja '
      '                  AND CENIK.POGODBA_ID NOT IN (999999,999998)'
      
        '                  AND (CENIK.POGODBA_ID IN (:POGODBA_ID_replace)' +
        ' OR -1 IN (:POGODBA_ID_replace))'
      '                  AND CENIK.POGODBA_ID > :MEJNI_CENIK_ID'
      #9#9#9#9') CENIK'
      '           ON CENIK.DAT_VELJ_OD <= DAN.DATUM '
      '          AND CENIK.DAT_VELJ_DO >= DAN.DATUM'
      '    INNER JOIN VRSTA_CENIKA VCE'
      
        '      ON VCE.CENIK_ID = DECODE(SIGN(:MAX_POG_CENIK - CENIK.POGOD' +
        'BA_ID),1,:MAX_POG_CENIK,CENIK.POGODBA_ID)'
      
        '        AND VCE.REC_ZDR = 1                                     ' +
        '               --Cenik za recepcijo'
      '        AND VCE.VRSTA in (:VRSTA_CENIKA_replace)'
      '        AND (VCE.PONUDBA = :PONUDBA OR 0 = :PONUDBA)'
      
        '        AND ((VCE.VELJA_OD IS NULL)                             ' +
        '               --'#268'e ni omejitve prodaje '
      
        '          OR (TRUNC(SYSDATE) BETWEEN VCE.VELJA_OD AND VCE.VELJA_' +
        'DO))           --ali samo '#269'e je trenutno v prodaji.'
      
        '        AND ((VCE.PRIHODI_OB IS NULL)                           ' +
        '               --Prihod ni omejen na posamezne dni.  '
      
        '          OR (VCE.PRIHODI_OB LIKE '#39'%'#39'||DECODE(TO_CHAR(TO_DATE('#39'2' +
        '9.06.2005'#39','#39'DD.MM.YYYY'#39'),'#39'D'#39'),'#39'3'#39',TO_CHAR(:DatumOd,'#39'D'#39'),DECODE(T' +
        'O_CHAR(TO_NUMBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1),'#39'0'#39','#39'7'#39',TO_CHAR(TO_NU' +
        'MBER(TO_CHAR(:DatumOd,'#39'D'#39'))-1)))||'#39'%'#39'))--29.6.05 je sreda'
      
        '        AND (:DatumDo - :DatumOd + 1) BETWEEN COALESCE(VCE.NOCIT' +
        'EV_MIN, 1) AND COALESCE(VCE.NOCITEV_MAX, 60)                    ' +
        ' '
      '    INNER JOIN CENIK_VR'
      '      ON CENIK_VR.SES_CENIK_AI = CENIK.CENIK_AI'
      '        AND CENIK_VR.VALUTA_ID = 978'
      '    INNER JOIN CENIK_SEST '
      '      ON CENIK_SEST.CENIK_AI = CENIK.CENIK_AI'
      
        '        AND CENIK_SEST.VRSTA_STORITVE = 1                       ' +
        '               --1=Prostor (Samo dele'#382' na noeitev)'
      '    INNER JOIN STORITEV '
      '      ON STORITEV.STORITEV_ID = CENIK.STORITEV_ID '
      
        '        AND STORITEV.VRSTA_STORITVE = CENIK.VRSTA_STORITVE      ' +
        '               --3=Bivanje'
      '    LEFT OUTER JOIN STR_MESTO'
      '      ON STR_MESTO.STR_MESTO_ID = CENIK.OBRAT_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_STOR'
      #9'  ON NAZIVI_STOR.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_STOR.VRSTA_STORITVE = CENIK.VRSTA_STORITVE'
      #9'   AND NAZIVI_STOR.STORITEV_ID = CENIK.STORITEV_ID'
      
        #9'   AND (NAZIVI_STOR.FIRMA = 0 OR NAZIVI_STOR.FIRMA = STR_MESTO.' +
        'FIRMA)'
      '    LEFT OUTER JOIN POGODBA'
      '      ON POGODBA.POGODBA_ID = CENIK.POGODBA_ID'
      '    LEFT OUTER JOIN'
      '      (/* S - storitev ****************************************/'
      '      SELECT'
      '        CASE O.ZAJTRK + O.KOSILO + O.VECERJA'
      '          WHEN 3 THEN '#39'FB'#39
      '          WHEN 2 THEN '#39'HB'#39
      '          WHEN 1 THEN '#39'BB'#39
      '          WHEN 0 THEN '#39'RE'#39
      '          ELSE NULL '
      '        END AS SERVICE,'
      '        O.ZAJTRK || O.KOSILO || O.VECERJA AS OBROKI,'
      '        O.CENIK_AI'
      '      FROM '
      '        (/* O - obroki ****************************************/'
      '        SELECT '
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'Z'#39' THEN 1 ELSE 0 END' +
        ') AS ZAJTRK,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'K'#39' THEN 1 ELSE 0 END' +
        ') AS KOSILO,'
      
        '          SUM(CASE STORITEV.TIP_OBROK WHEN '#39'V'#39' THEN 1 ELSE 0 END' +
        ') AS VECERJA,'
      '          C.CENIK_AI'
      '        FROM'
      '          CENIK C'
      '          INNER JOIN CENIK_SEST CS'
      '            ON CS.CENIK_AI = C.CENIK_AI'
      '              AND CS.VRSTA_STORITVE = 2'
      '          INNER JOIN STORITEV'
      '            ON STORITEV.STORITEV_ID = CS.STORITEV_ID'
      '              AND STORITEV.VRSTA_STORITVE = CS.VRSTA_STORITVE'
      '        WHERE (C.WEB = :WEB OR -1 = :WEB)'
      '        GROUP BY C.CENIK_AI'
      '        ) O'
      
        '        /* end O - obroki **************************************' +
        '**/                 '
      '      ) S'
      
        '      /* end S - storitev **************************************' +
        '**/'
      '      ON S.CENIK_AI = CENIK.CENIK_AI'
      
        '    INNER JOIN STORITEV_TIP_PROSTOR STP ON STP.OBRAT_ID = CENIK.' +
        'OBRAT_ID'
      
        '                                       and STP.VRSTA_STORITVE = ' +
        'CENIK.VRSTA_STORITVE'
      
        '                                       and STP.STORITEV_ID = CEN' +
        'IK.STORITEV_ID'
      
        '                                       AND (STP.TIP_PROSTOR_ID I' +
        'N (:TIP_PROSTOR_ID_replace) OR -1 IN (:TIP_PROSTOR_ID_replace))'
      
        '    INNER JOIN TIP_PROSTOR ON TIP_PROSTOR.TIP_PROSTOR_ID = STP.T' +
        'IP_PROSTOR_ID'
      '                          AND TIP_PROSTOR.VRSTA_PROSTORA = 0'
      
        '                          AND TIP_PROSTOR.SKUPINA_ID IN (:SKUPIN' +
        'A_ID_replace)'
      
        '     left outer join CENIK_DNEVNI CD on CD.CENIK_ID = CENIK.CENI' +
        'K_ID'
      
        '                                    and CD.VRSTA_STORITVE = CENI' +
        'K.VRSTA_STORITVE'
      
        '                                    and CD.STORITEV_ID = CENIK.S' +
        'TORITEV_ID'
      
        '                                    and CD.VALUTA_ID = CENIK_VR.' +
        'VALUTA_ID'
      '                                    and CD.DATUM = DAN.DATUM'
      
        '                                    and (CD.TIP_PROSTOR_ID=TIP_P' +
        'ROSTOR.TIP_PROSTOR_ID or CD.TIP_PROSTOR_ID=0)'
      '     left outer join PRAZNIKI PRAZ on PRAZ.DATUM = DAN.DATUM'
      
        '                                  and coalesce(PRAZ.OBRACUN_ODBI' +
        'TKA,0) = 1'
      
        '                                  and (PRAZ.OBRAT_ID = CENIK.OBR' +
        'AT_ID OR PRAZ.OBRAT_ID is null)'
      '    INNER JOIN'
      
        '      (/* P - proste kapacitete *******************************/' +
        ' '
      '      SELECT'
      '        P1.OBRAT_ID,'
      '        P1.TIP_PROSTOR_ID,'
      '        MIN(P1.PROSTIH) AS PROSTIH'
      '      FROM        '
      '        ( /* P1 **********************/'
      '        SELECT '
      '          TI1.OBRAT_ID, '
      '          TI1.TIP_PROSTOR_ID,'
      '          LEAST(TI1.PROSTO, SO.PROSTO)'
      
        '          - CASE WHEN COALESCE(R1.KOLIKO_S, 0) > COALESCE(Z1.KOL' +
        'IKO_S, 0) THEN 0'
      
        '                 ELSE COALESCE(Z1.KOLIKO_S, 0) - COALESCE(R1.KOL' +
        'IKO_S, 0)'
      '            END '
      '          AS PROSTIH'
      '        FROM'
      
        '          (/* TI1 Proste kapacitete po tipih prostorov  ********' +
        '******/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            KAPACITETA '
      
        '            - ( (ZASEDENO + ((ZASEDENO_M + ZASEDENO_Z) / KAPACIT' +
        'ETA_L)) '
      
        '            + (REZERVIRANO + ((REZERVIRANO_M + REZERVIRANO_Z) / ' +
        'KAPACITETA_L)) '
      
        '            + (POTRJENO + ((POTRJENO_M + POTRJENO_Z) / KAPACITET' +
        'A_L)) ) '
      '            AS PROSTO,'
      '            DATUM'
      '          FROM '
      '            INVERTI '
      '          WHERE PROSTOR_ID = 0'
      '            AND DATUM >= :DatumOd'
      '            AND DATUM <= :DatumDo '
      '          ) TI1'
      '          /* end TI1 **************/'
      '          INNER JOIN'
      
        '          (/* SO - proste kapacitete po sobah ******************' +
        '******************/'
      '          SELECT '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID, '
      '            COUNT(PROSTOR_ID) AS PROSTO '
      '          FROM '
      '            (/* SO1 *******************/'
      '            SELECT '
      '              I.OBRAT_ID, '
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      '            FROM '
      '              INVERTI I'
      '              LEFT OUTER JOIN BLOKIRANE_SOBE BS '
      '                ON BS.OBRAT_ID = I.OBRAT_ID '
      '                  AND BS.TIP_PROSTOR_ID =  I.TIP_PROSTOR_ID '
      '                  AND BS.PROSTOR_ID = I.PROSTOR_ID'
      '                  AND BS.VRSTA_PROSTORA = 0 '
      
        '                  AND I.DATUM BETWEEN BS.DATUM_ZAC AND BS.DATUM_' +
        'KON'
      
        '                  AND ( (BS.OBLIKA=0 AND BS.DATUM_ZAC >= TRUNC(S' +
        'YSDATE)) OR (BS.OBLIKA=1) )'
      '            WHERE I.DATUM BETWEEN :DatumOd AND :DatumDo'
      '              AND I.PROSTOR_ID > 0'
      '              AND BS.BLOKIRANA_AI IS NULL'
      '            GROUP BY '
      '              I.OBRAT_ID,'
      '              I.TIP_PROSTOR_ID, '
      '              I.PROSTOR_ID'
      
        '            HAVING MAX(I.ZASEDENO) + MAX(I.REZERVIRANO) + MAX(I.' +
        'POTRJENO) = 0'
      '            )'
      '            /* end SO1 *******************/'
      '          GROUP BY '
      '            OBRAT_ID,'
      '            TIP_PROSTOR_ID'
      '          ) SO'
      
        '          /* end SO - proste kapacitete po sobah ***************' +
        '*********************/'
      '            ON SO.OBRAT_ID = TI1.OBRAT_ID '
      '              AND SO.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '          LEFT OUTER JOIN'
      '          (/* Z1 **********************/  '
      '          SELECT '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID, '
      
        '            SUM(DECODE(SIGN(DAN.DATUM - TRUNC(SYSDATE) - OPCIJA ' +
        '+ 1), 1, STEVILO, 0)) AS KOLIKO_S '
      '          FROM '
      '            (/* DAN ******************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN'
      '            /* end DAN ******************/            '
      '            INNER JOIN ZAKUP'
      
        '              ON DAN.DATUM BETWEEN ZAKUP.DATUM_OD AND ZAKUP.DATU' +
        'M_DO - 1 '
      '          WHERE DATUM_DO >= :DatumOd'
      '            AND DATUM_OD <= :DatumDo '
      '            AND COALESCE(ZAKUP.PROSTOR_ID, 0) = 0'
      '          GROUP BY '
      '            OBRAT_ID, '
      '            DATUM, '
      '            TIP_PROSTOR_ID'
      '          ) Z1'
      '          /* end Z1 **********************/'
      '            ON Z1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND Z1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND Z1.DATUM = TI1.DATUM'
      '          LEFT OUTER JOIN                '
      '          (/* R1 *****************************/   '
      '          SELECT '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID AS OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA AS TIP_PROSTOR_ID, '
      '            SUM(REZERV_DOLOCILA.KOLIKO_SOB) AS KOLIKO_S '
      '          FROM '
      '            REZERVACIJA '
      '            INNER JOIN REZERV_DOLOCILA '
      
        '              ON REZERV_DOLOCILA.REZERVACIJA_ID = REZERVACIJA.RE' +
        'ZERVACIJA_ID'
      '            INNER JOIN '
      '            (/* DAN **************/'
      '            SELECT '
      '              :DatumOd + I AS DATUM'
      '            FROM ENUM '
      '            WHERE I < :StNocitev'
      '            ) DAN            '
      '            /* end DAN **************/'
      
        '              ON DAN.DATUM BETWEEN REZERV_DOLOCILA.DATUM_ZAC AND' +
        ' REZERV_DOLOCILA.DATUM_KON - 1'
      
        '          WHERE REZERVACIJA.POGODBA_ID = (SELECT DISTINCT ZAKUP.' +
        'POGODBA_ID FROM ZAKUP WHERE ZAKUP.POGODBA_ID = REZERVACIJA.POGOD' +
        'BA_ID AND REZERV_DOLOCILA.DATUM_ZAC BETWEEN DATUM_OD AND DATUM_D' +
        'O) '
      '            AND REZERV_DOLOCILA.DATUM_KON >= :DatumOd'
      '            AND REZERV_DOLOCILA.DATUM_ZAC <= :DatumDo'
      '            AND COALESCE(REZERV_DOLOCILA.STATUS, '#39' '#39') <> '#39'S'#39' '
      '          GROUP BY '
      '            DAN.DATUM, '
      '            REZERV_DOLOCILA.OBRAT_ID, '
      '            REZERV_DOLOCILA.TIP_PROSTORA '
      '          ) R1'
      '          /* end R1 *****************************/ '
      '            ON R1.OBRAT_ID = TI1.OBRAT_ID '
      '              AND R1.TIP_PROSTOR_ID = TI1.TIP_PROSTOR_ID '
      '              AND R1.DATUM = TI1.DATUM'
      '        ) P1'
      '        /* end P1 **********************/'
      '      WHERE PROSTIH > 0'
      '      GROUP BY'
      '        OBRAT_ID, '
      '        TIP_PROSTOR_ID'
      #9'  ) P'
      
        '      /* end P - proste kapacitete *****************************' +
        '**/'
      '      ON P.OBRAT_ID = CENIK.OBRAT_ID '
      '        AND P.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '    LEFT OUTER JOIN STORITEV_NAZIVI NAZIVI_TP'
      #9'  ON NAZIVI_TP.JEZIKOVNA_SKUPINA = 2'
      #9'   AND NAZIVI_TP.VRSTA_STORITVE = 95'
      #9'   AND NAZIVI_TP.STORITEV_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      
        #9'   AND (NAZIVI_TP.FIRMA = 0 OR NAZIVI_TP.FIRMA = STR_MESTO.FIRM' +
        'A)'
      '    INNER JOIN HOTEL_STRM_KAT HSK'
      '      ON HSK.KATEGORIJA_ID = TIP_PROSTOR.KATEGORIJA_ID'
      '        AND HSK.STR_MESTO_ID = CENIK.OBRAT_ID'
      '        AND HSK.HOTEL_ID IN (:HOTEL_ID_replace)'
      '    INNER JOIN HOTELI H'
      '      ON H.HOTEL_ID = HSK.HOTEL_ID'
      '        AND H.DESTINACIJA_ID IN (:DESTINACIJA_ID_replace)'
      '  WHERE CENIK_SEST.KOLICINA BETWEEN 1 AND :StNocitev'
      '    AND P.PROSTIH > 0'
      
        '    AND (COALESCE(S.SERVICE,'#39'--'#39') IN (:POSTREZBA_replace) OR '#39'-1' +
        #39' IN (:POSTREZBA_replace))'
      '  GROUP BY'
      '    CENIK.OBRAT_ID,'
      '    SUBSTR(STR_MESTO.NAZIV,1,3),'
      '    STR_MESTO.FIRMA,'
      '    H.NAZIV,'
      '    CENIK.POGODBA_ID,'
      '    COALESCE(POGODBA.POG_PARTNER_ID, 0),'
      '    STORITEV.VRSTA_STORITVE,'
      '    STORITEV.STORITEV_ID,'
      
        '    DECODE(SIGN(999000 - CENIK.POGODBA_ID),1,TO_CHAR(CENIK.POGOD' +
        'BA_ID)||'#39'-'#39'||POGODBA.KON_OSEBA,VCE.NAZIV),'
      '    VCE.TIP_GOST_ID, VCE.TIP_PROGRAM_ID, VCE.TIP_PK_ID,'
      '    STORITEV.NAZIV,'
      '    CENIK_SEST.KOLICINA,'
      '    STORITEV.CENA_NA_SOBO,'
      '    STORITEV.ODBITEK_DAN,'
      '    STORITEV.OBLIKA_PAKETA,'
      '    TIP_PROSTOR.STORITEV_ID_DPL,'
      '    TIP_PROSTOR.TIP_PROSTOR_ID,'
      '    TIP_PROSTOR.NAZIV,'
      '    TIP_PROSTOR.KATEGORIJA_ID,'
      '    TIP_PROSTOR.SKUPINA_ID,'
      '    TIP_PROSTOR.LEGA_ID,'
      '    COALESCE(S.SERVICE,'#39'--'#39'),'
      '    COALESCE(S.OBROKI,'#39'000'#39'),'
      '    HSK.HOTEL_ID,'
      '    P.PROSTIH,'
      '    STORITEV.CENA_SU,'
      '    TIP_PROSTOR.ST_LEZISC,'
      '    TIP_PROSTOR.ST_POM_LEZISC')
    Left = 962
    Top = 612
    ParamData = <
      item
        Name = 'HINT_replace'
        ParamType = ptInput
      end
      item
        Name = 'DatumOd'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'StNocitev'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'WEB'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POGODBA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'MEJNI_CENIK_ID'
        ParamType = ptInput
      end
      item
        Name = 'MAX_POG_CENIK'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VRSTA_CENIKA_replace'
        ParamType = ptInput
      end
      item
        Name = 'PONUDBA'
        ParamType = ptInput
      end
      item
        Name = 'DatumDo'
        DataType = ftDateTime
        ParamType = ptInput
      end
      item
        Name = 'TIP_PROSTOR_ID_REPLACE'
        ParamType = ptInput
      end
      item
        Name = 'SKUPINA_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'HOTEL_ID_replace'
        DataType = ftString
        ParamType = ptInput
      end
      item
        Name = 'DESTINACIJA_ID_replace'
        ParamType = ptInput
      end
      item
        Name = 'POSTREZBA_replace'
        ParamType = ptInput
      end>
  end
end
