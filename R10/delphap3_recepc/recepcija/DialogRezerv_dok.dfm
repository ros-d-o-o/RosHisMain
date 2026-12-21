object dlgRezerv_dok: TdlgRezerv_dok
  Left = 0
  Top = 0
  Caption = 'Po'#353'iljanje dokumentacije'
  ClientHeight = 755
  ClientWidth = 1152
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlInfo: TPanel
    Left = 0
    Top = 33
    Width = 1152
    Height = 166
    Align = alTop
    AutoSize = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object pnlInfoPodatki: TPanel
      Left = 1
      Top = 1
      Width = 606
      Height = 164
      Align = alClient
      AutoSize = True
      BevelOuter = bvNone
      TabOrder = 0
      object pnlInfoPodatkiVzorec: TPanel
        Left = 0
        Top = 0
        Width = 606
        Height = 29
        Align = alTop
        TabOrder = 0
        DesignSize = (
          606
          29)
        object Label3: TLabel
          Left = 4
          Top = 5
          Width = 102
          Height = 16
          Caption = 'Predloga E-po'#353'te:'
        end
        object cbVzorecSporocila: TcxExtLookupComboBox
          Left = 112
          Top = 2
          Anchors = [akLeft, akRight]
          Properties.AutoSelect = False
          Properties.ClearKey = 46
          Properties.DropDownAutoSize = True
          Properties.DropDownRows = 20
          Properties.View = TvVzorci
          Properties.KeyFieldNames = 'REZERV_DOK_PREDLOGA_AI'
          Properties.ListFieldItem = TvVzorciNAZIV
          Properties.OnChange = cbVzorecSporocilaPropertiesChange
          StyleFocused.Color = clWhite
          TabOrder = 0
          Width = 488
        end
      end
      object pnlInfoPodatkiOstalo: TPanel
        Left = 0
        Top = 29
        Width = 606
        Height = 135
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        DesignSize = (
          606
          135)
        object Label1: TLabel
          Left = 8
          Top = 84
          Width = 98
          Height = 16
          Caption = 'ReplayTo naslov:'
        end
        object Label2: TLabel
          Left = 60
          Top = 110
          Width = 46
          Height = 16
          Caption = 'Zadeva:'
        end
        object Label5: TLabel
          Left = 44
          Top = 32
          Width = 62
          Height = 16
          Caption = 'Prejemnik:'
        end
        object Pošiljatelj: TLabel
          Left = 46
          Top = 5
          Width = 60
          Height = 16
          Caption = 'Po'#353'iljatelj:'
        end
        object Label8: TLabel
          Left = 80
          Top = 57
          Width = 26
          Height = 16
          Caption = 'Skp:'
        end
        object edPrejmnik: TEdit
          Left = 112
          Top = 28
          Width = 488
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 3
        end
        object edReplayTo: TEdit
          Left = 112
          Top = 80
          Width = 488
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 5
        end
        object edZadeva: TEdit
          Left = 112
          Top = 106
          Width = 488
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 6
        end
        object cbPosiljatelj: TcxComboBox
          Left = 112
          Top = 2
          StyleFocused.Color = clWhite
          TabOrder = 0
          Text = 'cbPosiljatelj'
          Visible = False
          Width = 516
        end
        object edPosiljatelj: TEdit
          Left = 112
          Top = 2
          Width = 294
          Height = 24
          TabOrder = 1
        end
        object edPosiljateljNaziv: TEdit
          Left = 408
          Top = 2
          Width = 192
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 2
        end
        object edSkp: TEdit
          Left = 112
          Top = 54
          Width = 488
          Height = 24
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 4
        end
      end
    end
    object pnlInfoPriloge: TPanel
      Left = 891
      Top = 1
      Width = 260
      Height = 164
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 2
      object grdExtDok: TcxGrid
        AlignWithMargins = True
        Left = 0
        Top = 5
        Width = 255
        Height = 154
        Margins.Left = 0
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdExtDok_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmRezervDokumenti.dsRezDokPriloga
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvColumnHeader]
          OptionsView.NoDataToDisplayInfoText = '<Nobena priloga ne obstaja>'
          OptionsView.GroupByBox = False
          Styles.Inactive = frmStylesRcp.styleCxGridSelection
          object grdExtDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn
            DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
            Visible = False
          end
          object grdExtDok_tvNAZIV: TcxGridDBColumn
            Caption = 'Izberite prilogo'
            DataBinding.FieldName = 'NAZIV'
            Width = 191
          end
          object grdExtDok_tvPOT_DOKUMENT: TcxGridDBColumn
            Caption = 'Pot do datoteke'
            DataBinding.FieldName = 'POT_DOKUMENT'
          end
        end
        object grdExtDok_lv: TcxGridLevel
          GridView = grdExtDok_tv
        end
      end
    end
    object pnlInfoDokumenti: TPanel
      Left = 607
      Top = 1
      Width = 284
      Height = 164
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 1
      object grdDokumenti: TcxGrid
        AlignWithMargins = True
        Left = 5
        Top = 26
        Width = 274
        Height = 133
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdDokumenti_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dmRezervDokumenti.dsRezDok
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.MultiSelect = True
          OptionsSelection.CheckBoxVisibility = [cbvDataRow]
          OptionsView.NoDataToDisplayInfoText = '<Nobena predloga ne obstaja>'
          OptionsView.GroupByBox = False
          Styles.Inactive = frmStylesRcp.styleCxGridSelection
          object grdDokumenti_tvDOKUMENT_AI: TcxGridDBColumn
            DataBinding.FieldName = 'DOKUMENT_AI'
            Visible = False
          end
          object grdDokumenti_tvPOT_DOKUMENT: TcxGridDBColumn
            Caption = 'Izberite dokumente'
            DataBinding.FieldName = 'POT_DOKUMENT'
            Width = 176
          end
          object grdDokumenti_tvTIP_DOKUMENT: TcxGridDBColumn
            Caption = 'Tip'
            DataBinding.FieldName = 'TIP_DOKUMENT'
            Visible = False
            Width = 54
          end
          object grdDokumenti_tvTIP_DOKUMENT_NAZIV: TcxGridDBColumn
            Caption = 'Tip'
            DataBinding.FieldName = 'TIP_DOKUMENT_NAZIV'
          end
        end
        object cxGridDBTableView2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
        end
        object grdDokumenti_lv: TcxGridLevel
          GridView = grdDokumenti_tv
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 284
        Height = 21
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object cbDokAktualni: TcxCheckBox
          Left = 5
          Top = 2
          Caption = 'Prika'#382'i samo aktualne dokumente'
          Properties.OnChange = cbDokAktualniPropertiesChange
          TabOrder = 0
        end
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 720
    Width = 1152
    Height = 35
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      1152
      35)
    object btOK: TButton
      Left = 916
      Top = 6
      Width = 145
      Height = 25
      Anchors = [akRight]
      Caption = 'Po'#353'lji'
      ImageIndex = 222
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btOKClick
    end
    object btCancel: TButton
      Left = 1067
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight]
      Cancel = True
      Caption = 'Prekli'#269'i'
      ImageIndex = 4
      ImageMargins.Left = 5
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      TabOrder = 1
      OnClick = btCancelClick
    end
    object Button1: TButton
      Left = 96
      Top = 2
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 2
      Visible = False
      OnClick = Button1Click
    end
  end
  object pnlPriloge: TPanel
    Left = 0
    Top = 602
    Width = 1152
    Height = 118
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object grdPriloge: TcxGrid
      AlignWithMargins = True
      Left = 4
      Top = 22
      Width = 1144
      Height = 92
      Margins.Top = 0
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object grdPriloge_tv: TcxGridDBTableView
        OnDblClick = grdPriloge_tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCustomDrawCell = grdPriloge_tvCustomDrawCell
        DataController.DataSource = dmRezervDokumenti.dsRezPoslanoDok
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.NoDataToDisplayInfoText = '<Nobena priloga ni izbrana>'
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        object grdPriloge_tvICON: TcxGridDBColumn
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageProperties'
          Options.Editing = False
          Options.Moving = False
          Options.Sorting = False
          Width = 20
        end
        object grdPriloge_tvREZERV_POSILJ_DOK_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REZERV_POSILJ_DOK_AI'
          Visible = False
        end
        object grdPriloge_tvDOKUMENT_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DOKUMENT_ID'
          Visible = False
        end
        object grdPriloge_tvVRSTA_DOKUMENTA_NAZIV: TcxGridDBColumn
          Caption = 'Vrsta dokumenta'
          DataBinding.FieldName = 'VRSTA_DOKUMENTA_NAZIV'
          Width = 119
        end
        object grdPriloge_tvPOT_DOKUMENT: TcxGridDBColumn
          Caption = 'Dokument'
          DataBinding.FieldName = 'POT_DOKUMENT'
          Width = 1020
        end
      end
      object grdPriloge_lv: TcxGridLevel
        GridView = grdPriloge_tv
      end
    end
    object pnlPrilogeNaslov: TPanel
      AlignWithMargins = True
      Left = 4
      Top = 1
      Width = 1144
      Height = 21
      Margins.Top = 0
      Margins.Bottom = 0
      Align = alTop
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = 'Priloge'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object pnlJezik: TPanel
    Left = 0
    Top = 0
    Width = 1152
    Height = 33
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label6: TLabel
      Left = 22
      Top = 7
      Width = 32
      Height = 16
      Caption = 'Jezik:'
    end
    object cbJezikovnaSkupina: TcxLookupComboBox
      Left = 60
      Top = 4
      Properties.DropDownAutoSize = True
      Properties.DropDownRows = 20
      Properties.KeyFieldNames = 'JEZIKOVNA_SKUPINA'
      Properties.ListColumns = <
        item
          Caption = 'Naziv'
          Width = 180
          FieldName = 'NAZIV'
        end
        item
          Caption = 'ISO oznaka'
          Width = 100
          FieldName = 'ISO_OZNAKA'
        end>
      Properties.ListOptions.SyncMode = True
      Properties.ListSource = dmRezervDokumenti.dsJS
      Properties.OnChange = cbJezikovnaSkupinaPropertiesChange
      Style.LookAndFeel.NativeStyle = True
      Style.LookAndFeel.ScrollbarMode = sbmClassic
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
      StyleFocused.Color = clWindow
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
      StyleHot.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
      StyleReadOnly.LookAndFeel.NativeStyle = True
      StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
      TabOrder = 0
      Width = 319
    end
  end
  object pnlMiddle: TPanel
    Left = 0
    Top = 199
    Width = 1152
    Height = 403
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object pnlInfoPredloge: TPanel
      Left = 1
      Top = 1
      Width = 384
      Height = 401
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object grdVzorci: TcxGrid
        AlignWithMargins = True
        Left = 5
        Top = 98
        Width = 374
        Height = 298
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        TabOrder = 3
        LookAndFeel.ScrollbarMode = sbmClassic
        object grdVzorciDok_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnFocusedRecordChanged = grdVzorciDok_tvFocusedRecordChanged
          DataController.DataSource = dmRezervDokumenti.dsRezDokPredloga
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsSelection.CheckBoxVisibility = [cbvDataRow]
          OptionsView.NoDataToDisplayInfoText = '<Nobena predloga ne obstaja>'
          OptionsView.GroupByBox = False
          Styles.Inactive = frmStylesRcp.styleCxGridSelection
          object grdVzorciDok_tvREZERV_DOK_PREDLOGA_AI: TcxGridDBColumn
            DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
            Visible = False
          end
          object grdVzorciDok_tvNAZIV: TcxGridDBColumn
            Caption = 'Izberite predlogo dokumenta'
            DataBinding.FieldName = 'NAZIV'
            Width = 262
          end
          object grdVzorciDok_tvPOT_DOKUMENT: TcxGridDBColumn
            Caption = 'Pot predloge'
            DataBinding.FieldName = 'POT_DOKUMENT'
            Visible = False
          end
          object grdVzorciDok_tvISO_OZNAKA: TcxGridDBColumn
            DataBinding.FieldName = 'ISO_OZNAKA'
            Visible = False
          end
        end
        object grdVzorciSpo_tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
        end
        object grdVzorciDok_lv: TcxGridLevel
          GridView = grdVzorciDok_tv
        end
      end
      object pnlVerzija: TPanel
        Left = 0
        Top = 0
        Width = 384
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Label4: TLabel
          Left = 5
          Top = 7
          Width = 179
          Height = 16
          Caption = 'Verzija dokumenta rezervacije:'
        end
        object cbVerzija: TcxComboBox
          Left = 190
          Top = 4
          Properties.CharCase = ecUpperCase
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            '*'
            'A'
            'B'
            'C'
            'D'
            'E')
          Properties.MaxLength = 1
          Properties.OnChange = cbVerzijaPropertiesChange
          StyleFocused.Color = clWhite
          TabOrder = 0
          Text = '*'
          Width = 127
        end
      end
      object pnlKongres: TPanel
        Left = 0
        Top = 28
        Width = 384
        Height = 37
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object Label9: TLabel
          Left = 4
          Top = 9
          Width = 54
          Height = 16
          Caption = 'Dogodek:'
        end
        object cbKongres: TComboBox
          Left = 62
          Top = 6
          Width = 316
          Height = 24
          AutoDropDownWidth = True
          DropDownWidth = 600
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Text = 'cbKongres'
          OnChange = cbKongresChange
        end
      end
      object pnlPlacnik: TPanel
        AlignWithMargins = True
        Left = 0
        Top = 68
        Width = 384
        Height = 25
        Margins.Left = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 2
        object pnlPlacnikMovable: TPanel
          Left = 0
          Top = 0
          Width = 384
          Height = 25
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Label10: TLabel
            Left = 15
            Top = 3
            Width = 44
            Height = 16
            Caption = 'Pla'#269'nik:'
          end
          object cbPlacnik: TcxLookupComboBox
            Left = 62
            Top = 0
            Properties.DropDownAutoSize = True
            Properties.DropDownRows = 20
            Properties.KeyFieldNames = 'PLACNIK_ID'
            Properties.ListColumns = <
              item
                FieldName = 'PLACNIK_NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListOptions.SyncMode = True
            Properties.ListSource = dmRezervDokumenti.dsMicePlacniki
            Properties.OnChange = cbPlanikPropertiesChange
            Style.LookAndFeel.NativeStyle = True
            Style.LookAndFeel.ScrollbarMode = sbmClassic
            StyleDisabled.LookAndFeel.NativeStyle = True
            StyleDisabled.LookAndFeel.ScrollbarMode = sbmClassic
            StyleFocused.Color = clWindow
            StyleFocused.LookAndFeel.NativeStyle = True
            StyleFocused.LookAndFeel.ScrollbarMode = sbmClassic
            StyleHot.LookAndFeel.NativeStyle = True
            StyleHot.LookAndFeel.ScrollbarMode = sbmClassic
            StyleReadOnly.LookAndFeel.NativeStyle = True
            StyleReadOnly.LookAndFeel.ScrollbarMode = sbmClassic
            TabOrder = 0
            Width = 316
          end
        end
      end
    end
    object pnlBody: TPanel
      Left = 385
      Top = 1
      Width = 766
      Height = 401
      Align = alClient
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object pnlVerzijaEmail: TPanel
        Left = 519
        Top = -1
        Width = 261
        Height = 24
        Align = alCustom
        Anchors = [akTop, akRight]
        BevelOuter = bvNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        DesignSize = (
          261
          24)
        object Label7: TLabel
          Left = 0
          Top = 6
          Width = 195
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'Prika'#382'i vsebino maila za verzijo ponudbe:'
        end
        object cbVerzijaEmail: TcxComboBox
          Left = 186
          Top = 2
          Anchors = [akTop, akRight]
          Properties.CharCase = ecUpperCase
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            '*'
            'A'
            'B'
            'C'
            'D'
            'E')
          Properties.MaxLength = 1
          Properties.OnChange = cbVerzijaEmailPropertiesChange
          TabOrder = 0
          Text = '*'
          Width = 55
        end
      end
    end
  end
  object ViewRepos: TcxGridViewRepository
    Left = 867
    Top = 388
    object TvVzorci: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dmRezervDokumenti.dsRezDokPredloga
      DataController.KeyFieldNames = 'REZERV_DOK_PREDLOGA_AI'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.NoDataToDisplayInfoText = '<Noben vzorec ni na voljo>'
      OptionsView.ColumnAutoWidth = True
      OptionsView.GroupByBox = False
      OptionsView.Header = False
      object TvVzorciREZERV_DOK_VZOREC_AI: TcxGridDBColumn
        DataBinding.FieldName = 'REZERV_DOK_PREDLOGA_AI'
        Visible = False
      end
      object TvVzorciNAZIV: TcxGridDBColumn
        Caption = 'Vzorec sporo'#269'ila'
        DataBinding.FieldName = 'NAZIV'
      end
    end
  end
  object sqlWork: TFDQuery
    ConnectionName = 'dBRECEPC'
    SQL.Strings = (
      'UPDATE CENIK SET PONUDBA=:ponudba'
      'WHERE'
      'POGODBA_ID = :pogodba_id'
      'AND OBRAT_ID = :obrat_id'
      'AND DAT_VELJ_OD = :dat_zac'
      'AND DAT_VELJ_DO = :dat_kon')
    Left = 1029
    Top = 514
    ParamData = <
      item
        Name = 'ponudba'
      end
      item
        Name = 'pogodba_id'
      end
      item
        Name = 'obrat_id'
      end
      item
        Name = 'dat_zac'
      end
      item
        Name = 'dat_kon'
      end>
  end
end
