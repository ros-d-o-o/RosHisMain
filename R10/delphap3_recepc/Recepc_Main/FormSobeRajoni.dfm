object frmSobeRajoni: TfrmSobeRajoni
  Left = 0
  Top = 0
  ActiveControl = pnl_KK
  Caption = 'Pregled sob'
  ClientHeight = 789
  ClientWidth = 1205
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
  object pnlGlava: TPanel
    Left = 0
    Top = 0
    Width = 1205
    Height = 129
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1201
    object pnlIzbira: TPanel
      Left = 1
      Top = 1
      Width = 224
      Height = 127
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object pnlIzbiraHead: TPanel
        Left = 0
        Top = 0
        Width = 224
        Height = 24
        Align = alTop
        BevelOuter = bvNone
        Color = 12477460
        ParentBackground = False
        TabOrder = 0
        object Label2: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 218
          Height = 18
          Align = alClient
          Alignment = taCenter
          Caption = 'IZBIRA PROSTOROV'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          ExplicitWidth = 123
          ExplicitHeight = 13
        end
      end
      object btIzberiVse: TcxButton
        Left = 9
        Top = 27
        Width = 100
        Height = 25
        Caption = 'Izberi vse'
        OptionsImage.ImageIndex = 380
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btIzberiVseClick
      end
      object btPocistiVse: TcxButton
        Left = 115
        Top = 27
        Width = 100
        Height = 25
        Caption = 'Po'#269'isti izbiro'
        OptionsImage.ImageIndex = 381
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btPocistiVseClick
      end
      object btRazsiri: TcxButton
        Left = 9
        Top = 93
        Width = 32
        Height = 25
        Hint = 'Raz'#353'iri vse'
        OptionsImage.ImageIndex = 429
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btRazsiriClick
      end
      object btSkrci: TcxButton
        Left = 47
        Top = 93
        Width = 32
        Height = 25
        Hint = 'Skr'#269'i vse'
        OptionsImage.ImageIndex = 430
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btSkrciClick
      end
      object btRefresh: TcxButton
        Left = 85
        Top = 93
        Width = 32
        Height = 25
        Hint = 'Osve'#382'i'
        OptionsImage.ImageIndex = 322
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        OnClick = btRefreshClick
      end
    end
    object PageControl1: TPageControl
      Left = 225
      Top = 1
      Width = 979
      Height = 127
      ActivePage = tsNastRajonov
      Align = alClient
      TabOrder = 1
      ExplicitWidth = 975
      object tsNastRajonov: TTabSheet
        Caption = 'Nastavitev rajonov'
        object pnlRajon: TPanel
          Left = 0
          Top = 0
          Width = 971
          Height = 96
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          ExplicitWidth = 967
          object Label1: TLabel
            Left = 10
            Top = 10
            Width = 80
            Height = 16
            Caption = 'Nastavi rajon:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object btRajonSave: TcxButton
            Left = 171
            Top = 7
            Width = 75
            Height = 25
            Caption = 'Shrani'
            OptionsImage.ImageIndex = 3
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            TabOrder = 0
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            OnClick = btRajonSaveClick
          end
          object edRajon: TcxTextEdit
            Left = 98
            Top = 7
            TabStop = False
            ParentFont = False
            Properties.MaxLength = 5
            Properties.ReadOnly = False
            Style.BorderStyle = ebsOffice11
            Style.Font.Charset = EASTEUROPE_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'Arial'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Width = 67
          end
          object btRajonClear: TcxButton
            Left = 252
            Top = 7
            Width = 75
            Height = 25
            Caption = 'Po'#269'isti'
            OptionsImage.ImageIndex = 5
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            TabOrder = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            OnClick = btRajonClearClick
          end
        end
      end
      object tsNastStanja: TTabSheet
        Caption = 'Nastavitev stanja prostorov'
        ImageIndex = 1
        object pnlStanSet: TPanel
          Left = 0
          Top = 0
          Width = 971
          Height = 96
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Label7: TLabel
            Left = 10
            Top = 9
            Width = 94
            Height = 16
            Alignment = taRightJustify
            Caption = 'Stanje prostora:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 36
            Top = 70
            Width = 68
            Height = 16
            Alignment = taRightJustify
            Caption = 'Od datuma:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 238
            Top = 70
            Width = 14
            Height = 16
            Caption = 'do'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 61
            Top = 40
            Width = 43
            Height = 16
            Alignment = taRightJustify
            Caption = 'Razlog:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lblInfo: TLabel
            Left = 299
            Top = 9
            Width = 40
            Height = 16
            Caption = 'lblInfo'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblOblika: TLabel
            Left = 391
            Top = 39
            Width = 40
            Height = 16
            Alignment = taRightJustify
            Caption = 'Oblika:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object cbStanje: TcxLookupComboBox
            Left = 110
            Top = 6
            Properties.KeyFieldNames = 'STANJE_ID'
            Properties.ListColumns = <
              item
                FieldName = 'STANJE_NAZIV'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsStanje
            Properties.OnChange = cbStanjePropertiesChange
            TabOrder = 0
            Width = 183
          end
          object dtStanAddOd: TcxDateEdit
            Left = 110
            Top = 66
            Properties.InputKind = ikMask
            TabOrder = 1
            OnExit = dtStanAddOdExit
            Width = 121
          end
          object dtStanAddDo: TcxDateEdit
            Left = 261
            Top = 66
            Properties.InputKind = ikMask
            TabOrder = 2
            Width = 121
          end
          object btStanAdd: TcxButton
            Left = 388
            Top = 66
            Width = 81
            Height = 25
            Caption = 'Dodaj'
            OptionsImage.ImageIndex = 0
            OptionsImage.Images = frmStylesRcp.IkoneRcp
            TabOrder = 3
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            OnClick = btStanAddClick
          end
          object edStanRazlog: TEdit
            Left = 110
            Top = 36
            Width = 272
            Height = 24
            TabOrder = 4
          end
          object cbOblika: TcxComboBox
            Left = 437
            Top = 36
            Hint = 
              'Aktivna do datuma pri'#269'etka - blokado bo program deaktiviral po p' +
              'reteku za'#269'etnega datuma;   Aktiva za celotno obdobje - blokada b' +
              'o aktivna za celotno podano obdobje'
            Properties.Items.Strings = (
              'Aktivna do datuma pri'#269'etka'
              'Aktiva za celotno obdobje')
            TabOrder = 5
            Width = 204
          end
        end
      end
      object tsBrisanjeStanja: TTabSheet
        Caption = 'Brisanje stanja prostorov'
        ImageIndex = 2
        object Label10: TLabel
          Left = 3
          Top = 38
          Width = 124
          Height = 16
          Alignment = taRightJustify
          Caption = 'z za'#269'etnim datumom:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 276
          Top = 38
          Width = 66
          Height = 16
          Caption = 'in kon'#269'nim:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label12: TLabel
          Left = 2
          Top = 9
          Width = 278
          Height = 16
          Caption = 'V vseh izbranih prostorih pobri'#353'i vneseno stanje '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = -247
          Top = 42
          Width = 14
          Height = 16
          Caption = 'do'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object cbBrisiStanje: TcxLookupComboBox
          Left = 286
          Top = 6
          Properties.KeyFieldNames = 'STANJE_ID'
          Properties.ListColumns = <
            item
              FieldName = 'STANJE_NAZIV'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsStanje
          Properties.OnChange = cbStanjePropertiesChange
          TabOrder = 0
          Width = 183
        end
        object dtBrisiDatumOd: TcxDateEdit
          Left = 133
          Top = 35
          Properties.InputKind = ikMask
          TabOrder = 1
          OnExit = dtBrisiDatumOdExit
          Width = 121
        end
        object dtBrisiDatumDo: TcxDateEdit
          Left = 348
          Top = 36
          Properties.InputKind = ikMask
          TabOrder = 2
          Width = 121
        end
        object btDelete: TcxButton
          Left = 475
          Top = 36
          Width = 81
          Height = 25
          Caption = 'Bri'#353'i'
          OptionsImage.ImageIndex = 10
          OptionsImage.Images = frmStylesRcp.IkoneRcp
          TabOrder = 3
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = btDeleteClick
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 770
    Width = 1205
    Height = 19
    Panels = <>
    ExplicitTop = 769
    ExplicitWidth = 1201
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 732
    Width = 1205
    Height = 38
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 731
    ExplicitWidth = 1201
    DesignSize = (
      1205
      38)
    object btn_zapripaketinfo: TcxButton
      Left = 1105
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Zapri'
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ExplicitLeft = 1101
    end
    object BitBtn1: TBitBtn
      Left = 4
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = BitBtn1Click
    end
  end
  object grdProstori: TcxGrid
    Left = 0
    Top = 129
    Width = 1205
    Height = 603
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    ExplicitWidth = 1201
    ExplicitHeight = 602
    object grdProstori_tv: TcxGridDBTableView
      OnKeyDown = grdProstori_tvKeyDown
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvNever
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = grdProstori_tvCustomDrawCell
      OnSelectionChanged = grdProstori_tvSelectionChanged
      DataController.DataSource = dsProstori
      DataController.DetailKeyFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
      DataController.KeyFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov za prikaz>'
      OptionsView.CellAutoHeight = True
      OptionsView.ExpandButtonsForEmptyDetails = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.OnGetContentStyle = grdProstori_tvStylesGetContentStyle
      Styles.Inactive = frmStylesRcp.styleCxGridSelection
      object grdProstori_tvPROSTOR_ID: TcxGridDBColumn
        Caption = #352't. prostora'
        DataBinding.FieldName = 'PROSTOR_ID'
      end
      object grdProstori_tvNAZIV: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV'
      end
      object grdProstori_tvNADSTROPJE: TcxGridDBColumn
        DataBinding.FieldName = 'NADSTROPJE'
      end
      object grdProstori_tvRAJON: TcxGridDBColumn
        DataBinding.FieldName = 'RAJON'
      end
      object grdProstori_tvStatus: TcxGridDBColumn
        DataBinding.FieldName = 'Status'
      end
      object grdProstori_tvNeuporabna: TcxGridDBColumn
        DataBinding.FieldName = 'Neuporabna'
      end
      object grdProstori_tvOPIS_LEGE: TcxGridDBColumn
        DataBinding.FieldName = 'OPIS_LEGE'
      end
      object grdProstori_tvOPREMA: TcxGridDBColumn
        DataBinding.FieldName = 'OPREMA'
      end
      object grdProstori_tvSTATUS_PROSTOR: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_PROSTOR'
        Visible = False
      end
      object grdProstori_tvSTATUS_Z: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_Z'
        Visible = False
      end
      object grdProstori_tvSTATUS_N: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_N'
        Visible = False
      end
      object grdProstori_tvDAT_NEUPORAB_OD: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_NEUPORAB_OD'
        Visible = False
      end
      object grdProstori_tvDAT_NEUPORAB_DO: TcxGridDBColumn
        DataBinding.FieldName = 'DAT_NEUPORAB_DO'
        Visible = False
      end
      object grdProstori_tvVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        Visible = False
      end
      object grdProstori_tvTIP_PROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'TIP_PROSTOR_ID'
        Visible = False
      end
    end
    object grdProstori_tv_stanje: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsProstorStanje
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      object grdProstori_tv_stanjePROSTOR_STANJE_AI: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_STANJE_AI'
      end
      object grdProstori_tv_stanjeOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
      end
      object grdProstori_tv_stanjeVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
      end
      object grdProstori_tv_stanjePROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
      end
      object grdProstori_tv_stanjeSTATUS: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS'
      end
      object grdProstori_tv_stanjeDATUM_OD: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_OD'
      end
      object grdProstori_tv_stanjeDATUM_DO: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_DO'
      end
      object grdProstori_tv_stanjeRAZLOG: TcxGridDBColumn
        DataBinding.FieldName = 'RAZLOG'
      end
      object grdProstori_tv_stanjeOSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
      end
    end
    object grdProstoriStanje_tv: TcxGridDBTableView
      OnMouseUp = grdProstoriStanje_tvMouseUp
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = grdProstoriStanje_tvCustomDrawCell
      DataController.DataSource = dsProstorStanje
      DataController.DetailKeyFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
      DataController.KeyFieldNames = 'AI'
      DataController.MasterKeyFieldNames = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      Styles.Inactive = frmStylesRcp.styleCxGridSelection
      object grdProstoriStanje_tvAI: TcxGridDBColumn
        DataBinding.FieldName = 'AI'
        Visible = False
      end
      object grdProstoriStanje_tvOBRAT_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OBRAT_ID'
        Visible = False
      end
      object grdProstoriStanje_tvVRSTA_PROSTORA: TcxGridDBColumn
        DataBinding.FieldName = 'VRSTA_PROSTORA'
        Visible = False
      end
      object grdProstoriStanje_tvPROSTOR_ID: TcxGridDBColumn
        DataBinding.FieldName = 'PROSTOR_ID'
        Visible = False
      end
      object grdProstoriStanje_tvSTATUS: TcxGridDBColumn
        Caption = 'Satus prostora'
        DataBinding.FieldName = 'STATUS'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'STANJE_ID'
        Properties.ListColumns = <
          item
            FieldName = 'STANJE_NAZIV'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsStanje
        Options.Editing = False
        Width = 120
      end
      object grdProstoriStanje_tvDATUM_OD: TcxGridDBColumn
        Caption = 'Od datuma'
        DataBinding.FieldName = 'DATUM_OD'
        Width = 80
      end
      object grdProstoriStanje_tvDATUM_DO: TcxGridDBColumn
        Caption = 'Do datuma'
        DataBinding.FieldName = 'DATUM_DO'
        Width = 80
      end
      object grdProstoriStanje_tvRAZLOG: TcxGridDBColumn
        Caption = 'Razlog'
        DataBinding.FieldName = 'RAZLOG'
        Width = 400
      end
      object grdProstoriStanje_tvOSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
        Visible = False
        Options.Editing = False
      end
      object grdProstoriStanje_tvOSEBA_NAZIV: TcxGridDBColumn
        Caption = 'Vnesel/spremenil'
        DataBinding.FieldName = 'OSEBA_NAZIV'
        Options.Editing = False
        Width = 200
      end
      object grdProstoriStanje_tvOBLIKA: TcxGridDBColumn
        Caption = 'Oblika '
        DataBinding.FieldName = 'OBLIKA'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Items.Strings = (
          'Aktivna do datuma pri'#269'etka'
          'Aktiva za celotno obdobje')
        Visible = False
        Width = 200
      end
      object grdProstoriStanje_tvBT_DELETE: TcxGridDBColumn
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Caption = ' Bri'#353'i'
            Default = True
            ImageIndex = 4
            Kind = bkGlyph
          end>
        Properties.Images = frmStylesRcp.IkoneRcp
        Properties.ViewStyle = vsButtonsOnly
        Properties.OnButtonClick = grdProstoriStanje_tvBT_DELETEPropertiesButtonClick
        Options.ShowEditButtons = isebAlways
        Width = 40
      end
    end
    object grdProstori_lv: TcxGridLevel
      GridView = grdProstori_tv
      object grdProstorStanje_lv: TcxGridLevel
        GridView = grdProstoriStanje_tv
      end
    end
  end
  object pnl_KK: TROS_L_okno
    Left = 948
    Top = 175
    Width = 257
    Height = 108
    OnShow = pnl_KKShow
    TabOrder = 4
    object Panel1: TPanel
      Left = 1
      Top = 57
      Width = 251
      Height = 30
      Align = alBottom
      TabOrder = 0
      DesignSize = (
        251
        30)
      object cxButton1: TcxButton
        Left = 168
        Top = 2
        Width = 80
        Height = 25
        Anchors = []
        Caption = 'Prekli'#269'i'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        OnClick = cxButton1Click
      end
      object cxButton3: TcxButton
        Left = 82
        Top = 2
        Width = 80
        Height = 25
        Anchors = []
        Caption = 'Potrdi'
        OptionsImage.ImageIndex = 3
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        OnClick = cxButton3Click
      end
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 251
      Height = 56
      Align = alClient
      TabOrder = 1
      object Label4: TLabel
        Left = 38
        Top = 15
        Width = 39
        Height = 16
        Caption = 'Rajon:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object edSt: TcxTextEdit
        Left = 83
        Top = 12
        TabStop = False
        ParentFont = False
        Properties.MaxLength = 5
        Properties.ReadOnly = False
        Style.BorderStyle = ebsOffice11
        Style.Font.Charset = EASTEUROPE_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Arial'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Width = 67
      end
    end
  end
  object sqlProstori: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    SQL.Strings = (
      
        'select PROSTOR.OBRAT_ID, PROSTOR.PROSTOR_ID, TIP_PROSTOR.TIP_PRO' +
        'STOR_ID, TIP_PROSTOR.NAZIV, PROSTOR.NADSTROPJE, PROSTOR.RAJON, '
      
        '       PROSTOR.STATUS_PROSTOR, PROSTOR.STATUS_Z, PROSTOR.STATUS_' +
        'N, '
      
        '       case when PROSTOR.STATUS_N=3 then PROSTOR.DAT_NEUPORAB_OD' +
        ' end DAT_NEUPORAB_OD, '
      
        '       case when PROSTOR.STATUS_N=3 then PROSTOR.DAT_NEUPORAB_DO' +
        ' end DAT_NEUPORAB_DO,'
      
        '       case when PROSTOR.STATUS_N=3 then PROSTOR.OPOMBA end OPOM' +
        'BA,'
      '       PROSTOR.OPIS_LEGE, PROSTOR.OPREMA, PROSTOR.VRSTA_PROSTORA'
      'from PROSTOR, TIP_PROSTOR'
      'where PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA'
      '  and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID'
      '  and PROSTOR.VRSTA_PROSTORA = 0'
      '  and PROSTOR.OBRAT_ID = :Obrat'
      'order by PROSTOR.PROSTOR_ID,PROSTOR.NADSTROPJE,'
      '       PROSTOR.RAJON')
    Left = 602
    Top = 172
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1102011
      end>
    object sqlProstoriPROSTOR_ID: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Soba'
      FieldName = 'PROSTOR_ID'
    end
    object sqlProstoriNAZIV: TStringField
      DisplayLabel = 'Tip prostora'
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlProstoriNADSTROPJE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Nadstropje'
      DisplayWidth = 14
      FieldName = 'NADSTROPJE'
    end
    object sqlProstoriRAJON: TStringField
      DisplayLabel = 'Rajon'
      DisplayWidth = 8
      FieldName = 'RAJON'
      Size = 5
    end
    object sqlProstoriStatus: TStringField
      FieldKind = fkCalculated
      FieldName = 'Status'
      Calculated = True
    end
    object sqlProstoriNeuporabna: TStringField
      DisplayWidth = 20
      FieldKind = fkCalculated
      FieldName = 'Neuporabna'
      Size = 40
      Calculated = True
    end
    object sqlProstoriOPIS_LEGE: TStringField
      DisplayLabel = 'Opis lege'
      FieldName = 'OPIS_LEGE'
      Size = 30
    end
    object sqlProstoriOPREMA: TStringField
      DisplayLabel = 'Oprema'
      FieldName = 'OPREMA'
      Size = 30
    end
    object sqlProstoriSTATUS_PROSTOR: TFloatField
      FieldName = 'STATUS_PROSTOR'
      Visible = False
    end
    object sqlProstoriSTATUS_Z: TFloatField
      FieldName = 'STATUS_Z'
      Visible = False
    end
    object sqlProstoriSTATUS_N: TFloatField
      FieldName = 'STATUS_N'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_OD: TDateTimeField
      FieldName = 'DAT_NEUPORAB_OD'
      Visible = False
    end
    object sqlProstoriDAT_NEUPORAB_DO: TDateTimeField
      FieldName = 'DAT_NEUPORAB_DO'
      Visible = False
    end
    object sqlProstoriVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Visible = False
    end
    object sqlProstoriOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Origin = 'OPOMBA'
      Size = 100
    end
    object sqlProstoriOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqlProstoriTIP_PROSTOR_ID: TFloatField
      FieldName = 'TIP_PROSTOR_ID'
      Origin = 'TIP_PROSTOR_ID'
      Required = True
    end
  end
  object dsProstori: TDataSource
    DataSet = sqlProstori
    Left = 682
    Top = 168
  end
  object sqlProstoriStanje: TFDQuery
    BeforePost = sqlProstoriStanjeBeforePost
    CachedUpdates = True
    MasterSource = dsProstori
    MasterFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    Connection = dmBazeRos.dbRecepcija
    UpdateOptions.KeyFields = 'OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID'
    SQL.Strings = (
      'SELECT A.*, OS.NAZIV AS OSEBA_NAZIV  FROM ( '
      
        'SELECT BS.BLOKIRANA_AI AS AI, BS.OBRAT_ID, BS.VRSTA_PROSTORA, BS' +
        '.PROSTOR_ID, 4 AS STATUS, BS.DATUM_ZAC AS DATUM_OD, BS.DATUM_KON' +
        ' AS DATUM_DO, BS.OPOMBA AS RAZLOG, BS.OBLIKA, BS.OSEBA_ID'
      'FROM BLOKIRANE_SOBE BS'
      
        'WHERE BS.OBRAT_ID = :OBRAT_ID AND BS.DATUM_KON >= :PRIKAZ_OD_DAT' +
        'UMA'
      'UNION '
      
        'SELECT PS.PROSTOR_STANJE_AI AS AI, PS.OBRAT_ID, PS.VRSTA_PROSTOR' +
        'A, PS.PROSTOR_ID, PS.STATUS, PS.DATUM_OD, PS.DATUM_DO, PS.RAZLOG' +
        ', '#39' '#39' AS OBLIKA, PS.OSEBA_ID'
      'FROM PROSTOR_STANJE PS'
      
        'WHERE PS.OBRAT_ID = :OBRAT_ID AND PS.DATUM_DO >= :PRIKAZ_OD_DATU' +
        'MA  '
      ') A'
      'LEFT JOIN OSEBJE OS ON OS.OSEBA_ID = A.OSEBA_ID'
      'ORDER BY OBRAT_ID, VRSTA_PROSTORA, PROSTOR_ID, DATUM_OD')
    Left = 606
    Top = 252
    ParamData = <
      item
        Name = 'OBRAT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRIKAZ_OD_DATUMA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object sqlProstoriStanjeAI: TFloatField
      FieldName = 'AI'
      Origin = 'AI'
    end
    object sqlProstoriStanjeOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      ProviderFlags = []
    end
    object sqlProstoriStanjeVRSTA_PROSTORA: TFloatField
      FieldName = 'VRSTA_PROSTORA'
      Origin = 'VRSTA_PROSTORA'
      ProviderFlags = []
    end
    object sqlProstoriStanjePROSTOR_ID: TFloatField
      FieldName = 'PROSTOR_ID'
      Origin = 'PROSTOR_ID'
      ProviderFlags = []
    end
    object sqlProstoriStanjeSTATUS: TFloatField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
    end
    object sqlProstoriStanjeDATUM_OD: TDateTimeField
      FieldName = 'DATUM_OD'
      Origin = 'DATUM_OD'
      ProviderFlags = []
    end
    object sqlProstoriStanjeDATUM_DO: TDateTimeField
      FieldName = 'DATUM_DO'
      Origin = 'DATUM_DO'
      ProviderFlags = []
    end
    object sqlProstoriStanjeRAZLOG: TStringField
      FieldName = 'RAZLOG'
      Origin = 'RAZLOG'
      ProviderFlags = []
      Size = 250
    end
    object sqlProstoriStanjeOBLIKA: TStringField
      FieldName = 'OBLIKA'
      Origin = 'OBLIKA'
      ProviderFlags = []
      Size = 1
    end
    object sqlProstoriStanjeOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
      Origin = 'OSEBA_ID'
      ProviderFlags = []
    end
    object sqlProstoriStanjeOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Origin = 'OSEBA_NAZIV'
      ProviderFlags = []
      Size = 50
    end
  end
  object dsProstorStanje: TDataSource
    DataSet = sqlProstoriStanje
    Left = 710
    Top = 256
  end
  object sqlStanje: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT 4.0 AS STANJE_ID, '#39'BLOKIRANA'#39' AS STANJE_NAZIV FROM DUAL '
      'UNION ALL'
      'SELECT 3.0 AS STANJE_ID, '#39'NEUPORABNA'#39' AS STANJE_NAZIV FROM DUAL'
      '')
    Left = 606
    Top = 320
    object sqlStanjeSTANJE_ID: TFloatField
      FieldName = 'STANJE_ID'
      Origin = 'STANJE_ID'
    end
    object sqlStanjeSTANJE_NAZIV: TStringField
      FieldName = 'STANJE_NAZIV'
      Origin = 'STANJE_NAZIV'
      Size = 10
    end
  end
  object dsStanje: TDataSource
    DataSet = sqlStanje
    Left = 710
    Top = 320
  end
  object sqlProstoriStanjeNextAi: TFDQuery
    OnCalcFields = sqlProstoriCalcFields
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'SELECT PROSTOR_STANJE_AI_SEQ.NEXTVAL FROM DUAL')
    Left = 838
    Top = 256
  end
end
