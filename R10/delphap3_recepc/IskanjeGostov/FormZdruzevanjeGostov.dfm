object frmZdruzevanjeGostov: TfrmZdruzevanjeGostov
  Left = 0
  Top = 0
  Caption = 'Zdru'#382'evanje gostov'
  ClientHeight = 588
  ClientWidth = 1272
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlGosti: TPanel
    Left = 0
    Top = 153
    Width = 1272
    Height = 400
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 1268
    ExplicitHeight = 396
    object sbContent: TScrollBox
      Left = 0
      Top = 0
      Width = 1272
      Height = 241
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      TabOrder = 0
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 1266
      ExplicitHeight = 235
      object grdIzbor: TcxGrid
        AlignWithMargins = True
        Left = 5
        Top = 3
        Width = 1258
        Height = 231
        Margins.Left = 5
        Margins.Right = 5
        Align = alClient
        BevelInner = bvNone
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 1262
        object grdwIzbor: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          FilterBox.Visible = fvNever
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCellDblClick = grdwIzborCellDblClick
          OnCustomDrawCell = grdwIzborCustomDrawCell
          DataController.DataSource = dsGosti
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
          OptionsView.GroupByBox = False
          Styles.OnGetContentStyle = grdwIzborStylesGetContentStyle
          object grdwIzborOZNACENO: TcxGridDBColumn
            Caption = 'Master'
            DataBinding.FieldName = 'OZNACENO'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taRightJustify
            Properties.DisplayChecked = '1'
            Properties.DisplayUnchecked = '0'
            Properties.DisplayGrayed = '0'
            Properties.NullStyle = nssUnchecked
            Properties.ValueChecked = 1
            Properties.ValueUnchecked = 0
            Properties.OnEditValueChanged = grdwIzborOZNACENOPropertiesEditValueChanged
            Options.Editing = False
            Width = 76
          end
          object grdwIzborNAZIV: TcxGridDBColumn
            Caption = 'Naziv'
            DataBinding.FieldName = 'NAZIV'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            Width = 186
          end
          object grdwIzborIME: TcxGridDBColumn
            Caption = 'Ime'
            DataBinding.FieldName = 'IME'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 124
          end
          object grdwIzborPRIIMEK: TcxGridDBColumn
            Caption = 'Priimek'
            DataBinding.FieldName = 'PRIIMEK'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 125
          end
          object grdwIzborSPOL: TcxGridDBColumn
            Caption = 'Spol'
            DataBinding.FieldName = 'SPOL'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            Width = 36
          end
          object grdwIzborDAT_ROJSTVA: TcxGridDBColumn
            Caption = 'Dat. Rojstva'
            DataBinding.FieldName = 'DAT_ROJSTVA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborKRAJ_ROJSTVA: TcxGridDBColumn
            Caption = 'Kraj Rojstva'
            DataBinding.FieldName = 'KRAJ_ROJSTVA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            Width = 121
          end
          object grdwIzborDRZAVA_NAZIV: TcxGridDBColumn
            Caption = 'Dr'#382'ava'
            DataBinding.FieldName = 'NAZIV_DRZAVA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborNAS_POSTA: TcxGridDBColumn
            Caption = 'Nas. Po'#353'ta'
            DataBinding.FieldName = 'NAS_POSTA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborNAS_KRAJ: TcxGridDBColumn
            Caption = 'Nas. Kraj'
            DataBinding.FieldName = 'NAS_KRAJ'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            Width = 107
          end
          object grdwIzborNAS_ULICA: TcxGridDBColumn
            Caption = 'Nas. Ulica'
            DataBinding.FieldName = 'NAS_ULICA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 107
          end
          object grdwIzborEMAIL: TcxGridDBColumn
            Caption = 'E-Mail'
            DataBinding.FieldName = 'EMAIL'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 130
          end
          object grdwIzborTEL: TcxGridDBColumn
            Caption = 'Tel. '#352't.'
            DataBinding.FieldName = 'TEL'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 130
          end
          object grdwIzborTEL_GSM: TcxGridDBColumn
            Caption = 'Tel. '#352't. GSM'
            DataBinding.FieldName = 'TEL_GSM'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 130
          end
          object grdwIzborEMSO: TcxGridDBColumn
            Caption = 'EM'#352'O'
            DataBinding.FieldName = 'EMSO'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 121
          end
          object grdwIzborPZ: TcxGridDBColumn
            DataBinding.FieldName = 'PZ'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborSTATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'STATUS'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborOPOMBA: TcxGridDBColumn
            Caption = 'Opomba'
            DataBinding.FieldName = 'OPOMBA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            Width = 250
          end
          object grdwIzborPRIPADNOST: TcxGridDBColumn
            Caption = 'Pripadnost'
            DataBinding.FieldName = 'PRIPADNOST'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborFAX: TcxGridDBColumn
            Caption = 'Fax'
            DataBinding.FieldName = 'FAX'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
            Width = 130
          end
          object grdwIzborTITULA: TcxGridDBColumn
            Caption = 'Titula'
            DataBinding.FieldName = 'TITULA'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborGOST_ID: TcxGridDBColumn
            Caption = 'Gost ID'
            DataBinding.FieldName = 'GOST_ID'
            Options.Editing = False
            Options.ShowEditButtons = isebNever
          end
          object grdwIzborTIP_GOST: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_GOST'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTALNOST: TcxGridDBColumn
            DataBinding.FieldName = 'STALNOST'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborOBCINA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'OBCINA_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborPODJETJE: TcxGridDBColumn
            DataBinding.FieldName = 'PODJETJE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborPOKLIC_ID: TcxGridDBColumn
            DataBinding.FieldName = 'POKLIC_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDEJAVNOST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DEJAVNOST_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTOPNJA_IZOB: TcxGridDBColumn
            DataBinding.FieldName = 'STOPNJA_IZOB'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTAN: TcxGridDBColumn
            DataBinding.FieldName = 'STAN'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborTIP_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_OS_DOK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborID_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'ID_OS_DOK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborIZD_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'IZD_OS_DOK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDAT_IZD_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'DAT_IZD_OS_DOK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDAT_VELJ_OS_DOK: TcxGridDBColumn
            DataBinding.FieldName = 'DAT_VELJ_OS_DOK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSPOROCILA: TcxGridDBColumn
            DataBinding.FieldName = 'SPOROCILA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborINTERES: TcxGridDBColumn
            DataBinding.FieldName = 'INTERES'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTEVILO_BIVANJ: TcxGridDBColumn
            DataBinding.FieldName = 'STEVILO_BIVANJ'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborZZZSSTEV: TcxGridDBColumn
            DataBinding.FieldName = 'ZZZSSTEV'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborKREDIT_KARD: TcxGridDBColumn
            DataBinding.FieldName = 'KREDIT_KARD'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborPOPUST_ID: TcxGridDBColumn
            DataBinding.FieldName = 'POPUST_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborODSTOTEK: TcxGridDBColumn
            DataBinding.FieldName = 'ODSTOTEK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborBONUS: TcxGridDBColumn
            DataBinding.FieldName = 'BONUS'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDRZAVLJAN_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DRZAVLJAN_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborNASLOV_PODJETJE: TcxGridDBColumn
            DataBinding.FieldName = 'NASLOV_PODJETJE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborKRAJ_PODJETJE: TcxGridDBColumn
            DataBinding.FieldName = 'KRAJ_PODJETJE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDAVCNAST_PODJETJE: TcxGridDBColumn
            DataBinding.FieldName = 'DAVCNAST_PODJETJE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM_ID: TcxGridDBColumn
            DataBinding.FieldName = 'CRM_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborOPOMBA2: TcxGridDBColumn
            DataBinding.FieldName = 'OPOMBA2'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborOSEBA_ID_STAT: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID_STAT'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM_RAZRED_ID: TcxGridDBColumn
            DataBinding.FieldName = 'CRM_RAZRED_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDATUM_SPREMEMBE: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_SPREMEMBE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSPREJET_OBRAZEC: TcxGridDBColumn
            DataBinding.FieldName = 'SPREJET_OBRAZEC'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDATUM_OBRAZEC: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_OBRAZEC'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborJEZIK_SK: TcxGridDBColumn
            DataBinding.FieldName = 'JEZIK_SK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM: TcxGridDBColumn
            DataBinding.FieldName = 'CRM'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborPZ_KARTICA: TcxGridDBColumn
            DataBinding.FieldName = 'PZ_KARTICA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborVIR_PRIDOBITVE: TcxGridDBColumn
            DataBinding.FieldName = 'VIR_PRIDOBITVE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTRM_PRISTOPA: TcxGridDBColumn
            DataBinding.FieldName = 'STRM_PRISTOPA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborOPERATER_PRISTOPA: TcxGridDBColumn
            DataBinding.FieldName = 'OPERATER_PRISTOPA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDATUM_PRISTOPA: TcxGridDBColumn
            DataBinding.FieldName = 'DATUM_PRISTOPA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSKUPAJ_TOCKE: TcxGridDBColumn
            DataBinding.FieldName = 'SKUPAJ_TOCKE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborKORISCENE_TOCKE: TcxGridDBColumn
            DataBinding.FieldName = 'KORISCENE_TOCKE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSTANJE: TcxGridDBColumn
            DataBinding.FieldName = 'STANJE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborNIVO_CLANSTVA: TcxGridDBColumn
            DataBinding.FieldName = 'NIVO_CLANSTVA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborPARTNER_ID: TcxGridDBColumn
            DataBinding.FieldName = 'PARTNER_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM_OBRAZEC_PODPISAN: TcxGridDBColumn
            DataBinding.FieldName = 'CRM_OBRAZEC_PODPISAN'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM_DATUM_PODPISA: TcxGridDBColumn
            DataBinding.FieldName = 'CRM_DATUM_PODPISA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborCRM_STATUS_CLANSTVA: TcxGridDBColumn
            DataBinding.FieldName = 'CRM_STATUS_CLANSTVA'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborKREDIT_KARD_2: TcxGridDBColumn
            DataBinding.FieldName = 'KREDIT_KARD_2'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborOSEBA_ID_SPREMEMBE: TcxGridDBColumn
            DataBinding.FieldName = 'OSEBA_ID_SPREMEMBE'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborSPOROCILA_PREK: TcxGridDBColumn
            DataBinding.FieldName = 'SPOROCILA_PREK'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborTIP_OBRAZEC: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_OBRAZEC'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborWRM: TcxGridDBColumn
            DataBinding.FieldName = 'WRM'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborTIP_STALNOSTI_ID: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_STALNOSTI_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborTIP_SPECIFIK_ID: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_SPECIFIK_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborTIP_SLH_ID: TcxGridDBColumn
            DataBinding.FieldName = 'TIP_SLH_ID'
            Visible = False
            Options.Editing = False
            Options.ShowEditButtons = isebNever
            VisibleForCustomization = False
          end
          object grdwIzborDRZAVA_ID: TcxGridDBColumn
            DataBinding.FieldName = 'DRZAVA_ID'
            Visible = False
          end
          object grdwIzborINDEKS: TcxGridDBColumn
            DataBinding.FieldName = 'INDEKS'
            Visible = False
            VisibleForCustomization = False
          end
        end
        object grdIzborLvl: TcxGridLevel
          GridView = grdwIzbor
        end
      end
    end
    object pnlRezultat: TPanel
      Left = 0
      Top = 263
      Width = 1272
      Height = 137
      Align = alBottom
      TabOrder = 1
      ExplicitLeft = 1
      ExplicitTop = 258
      ExplicitWidth = 1266
      object Label1: TLabel
        Left = 16
        Top = -16
        Width = 31
        Height = 13
        Caption = 'Label1'
      end
      object grdRezultat: TcxGrid
        AlignWithMargins = True
        Left = 7
        Top = 4
        Width = 1258
        Height = 129
        Margins.Left = 6
        Margins.Right = 6
        Align = alClient
        BevelInner = bvNone
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitLeft = 1
        ExplicitTop = 1
        ExplicitWidth = 1264
        ExplicitHeight = 135
        object grdwRezultat: TcxGridDBTableView
          OnKeyDown = grdwRezultatKeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditKeyDown = grdwRezultatEditKeyDown
          DataController.DataSource = dsRezultat
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.GroupByBox = False
          object grdwRezultatIME: TcxGridDBColumn
            Caption = 'Ime'
            DataBinding.FieldName = 'IME'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnEditValueChanged = grdwRezultatIMEPropertiesEditValueChanged
            Width = 124
          end
          object grdwRezultatPRIIMEK: TcxGridDBColumn
            Caption = 'Priimek'
            DataBinding.FieldName = 'PRIIMEK'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnEditValueChanged = grdwRezultatPRIIMEKPropertiesEditValueChanged
            Width = 125
          end
          object grdwRezultatPZ: TcxGridDBColumn
            DataBinding.FieldName = 'PZ'
            Visible = False
            Options.Editing = False
            Width = 64
          end
          object grdwRezultatSTATUS: TcxGridDBColumn
            Caption = 'Status'
            DataBinding.FieldName = 'STATUS'
            Visible = False
            Options.Editing = False
            Width = 52
          end
          object grdwRezultatSPOL: TcxGridDBColumn
            Caption = 'Spol'
            DataBinding.FieldName = 'SPOL'
            PropertiesClassName = 'TcxMaskEditProperties'
            Properties.MaskKind = emkRegExpr
            Properties.EditMask = '[MZ]'
            Properties.OnEditValueChanged = grdwRezultatSPOLPropertiesEditValueChanged
            Width = 40
          end
          object grdwRezultatDAT_ROJSTVA: TcxGridDBColumn
            Caption = 'Dat. Rojstva'
            DataBinding.FieldName = 'DAT_ROJSTVA'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.MaxDate = 54789.000000000000000000
            Properties.MinDate = -18260.000000000000000000
            Properties.SaveTime = False
            Properties.ShowTime = False
            Properties.OnCloseUp = grdwRezultatDAT_ROJSTVAPropertiesCloseUp
          end
          object grdwRezultatKRAJ_ROJSTVA: TcxGridDBColumn
            Caption = 'Kraj Rojstva'
            DataBinding.FieldName = 'KRAJ_ROJSTVA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatKRAJ_ROJSTVAPropertiesEditValueChanged
            Width = 121
          end
          object grdwRezultatDRZAVA_ID: TcxGridDBColumn
            Caption = 'Dr'#382'ava ID'
            DataBinding.FieldName = 'DRZAVA_ID'
            PropertiesClassName = 'TcxMaskEditProperties'
            Properties.MaskKind = emkRegExpr
            Properties.EditMask = '\d+'
            Properties.OnChange = grdwRezultatDRZAVA_IDPropertiesChange
            Properties.OnEditValueChanged = grdwRezultatDRZAVA_IDPropertiesCloseUp
            VisibleForCustomization = False
            Width = 91
          end
          object grdwRezultatNAZIV_DRZAVA: TcxGridDBColumn
            Caption = 'Dr'#382'ava'
            DataBinding.FieldName = 'NAZIV_DRZAVA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnChange = grdwRezultatNAZIV_DRZAVAPropertiesChange
            Properties.OnEditValueChanged = grdwRezultatNAZIV_DRZAVAPropertiesCloseUp
            VisibleForCustomization = False
            Width = 111
          end
          object grdwRezultatNAS_POSTA: TcxGridDBColumn
            Caption = 'Nas. Po'#353'ta'
            DataBinding.FieldName = 'NAS_POSTA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnChange = grdwRezultatNAS_POSTAPropertiesChange
            Properties.OnEditValueChanged = grdwRezultatNAS_POSTAPropertiesEditValueChanged
            Width = 58
          end
          object grdwRezultatNAS_KRAJ: TcxGridDBColumn
            Caption = 'Nas. Kraj'
            DataBinding.FieldName = 'NAS_KRAJ'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnChange = grdwRezultatNAS_KRAJPropertiesChange
            Properties.OnEditValueChanged = grdwRezultatNAS_KRAJPropertiesEditValueChanged
            Width = 107
          end
          object grdwRezultatNAS_ULICA: TcxGridDBColumn
            Caption = 'Nas. Ulica'
            DataBinding.FieldName = 'NAS_ULICA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.CharCase = ecUpperCase
            Properties.OnEditValueChanged = grdwRezultatNAS_ULICAPropertiesEditValueChanged
            Width = 107
          end
          object grdwRezultatEMAIL: TcxGridDBColumn
            Caption = 'E-Mail'
            DataBinding.FieldName = 'EMAIL'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatEMAILPropertiesEditValueChanged
            Width = 130
          end
          object grdwRezultatTEL: TcxGridDBColumn
            Caption = 'Tel. '#352't.'
            DataBinding.FieldName = 'TEL'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatTELPropertiesEditValueChanged
            Width = 130
          end
          object grdwRezultatTEL_GSM: TcxGridDBColumn
            Caption = 'Tel. '#352't. GSM'
            DataBinding.FieldName = 'TEL_GSM'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatTEL_GSMPropertiesEditValueChanged
            Width = 130
          end
          object grdwRezultatEMSO: TcxGridDBColumn
            Caption = 'EM'#352'O'
            DataBinding.FieldName = 'EMSO'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.MaxLength = 13
            Properties.OnEditValueChanged = grdwRezultatEMSOPropertiesEditValueChanged
          end
          object grdwRezultatOPOMBA: TcxGridDBColumn
            Caption = 'Opomba'
            DataBinding.FieldName = 'OPOMBA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatOPOMBAPropertiesEditValueChanged
            Width = 250
          end
          object grdwRezultatFAX: TcxGridDBColumn
            Caption = 'Fax'
            DataBinding.FieldName = 'FAX'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatFAXPropertiesEditValueChanged
            Visible = False
            Width = 130
          end
          object grdwRezultatTITULA: TcxGridDBColumn
            Caption = 'Titula'
            DataBinding.FieldName = 'TITULA'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnEditValueChanged = grdwRezultatTITULAPropertiesEditValueChanged
          end
          object grdwRezultatGOST_ID: TcxGridDBColumn
            Caption = 'Gost ID'
            DataBinding.FieldName = 'GOST_ID'
            Options.Editing = False
          end
        end
        object grdRezultatLevel1: TcxGridLevel
          GridView = grdwRezultat
        end
      end
    end
    object pnlDivider: TPanel
      Left = 0
      Top = 241
      Width = 1272
      Height = 22
      Align = alBottom
      TabOrder = 2
      ExplicitLeft = 1
      ExplicitTop = 236
      ExplicitWidth = 1266
      object lblRezultat: TcxLabel
        Left = 2
        Top = 0
        Caption = 'Zdru'#382'en Gost (Rezultat): '
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Transparent = True
      end
    end
    object lbl_warning: TcxLabel
      Left = 176
      Top = 244
      Caption = '[TEST WARNING LABELE]'
      ParentColor = False
      Style.Color = clWhite
      Style.LookAndFeel.NativeStyle = False
      Style.TextColor = clRed
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      Transparent = True
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 553
    Width = 1272
    Height = 35
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      1272
      35)
    object btnZdruziGoste: TcxButton
      Left = 163
      Top = 6
      Width = 114
      Height = 25
      Caption = 'Zdru'#382'i Goste'
      OptionsImage.ImageIndex = 19
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      OptionsImage.Spacing = 5
      TabOrder = 0
      OnClick = btnZdruziGosteClick
    end
    object btnOdstraniGosta: TcxButton
      Left = 6
      Top = 5
      Width = 151
      Height = 25
      Caption = 'Odstrani gosta iz veze'
      OptionsImage.ImageIndex = 10
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      OptionsImage.Spacing = 5
      TabOrder = 1
      OnClick = btnOdstraniGostaClick
    end
    object btnStornoZdruzitveGosta: TcxButton
      Left = 283
      Top = 6
      Width = 132
      Height = 25
      Caption = 'Storno zdru'#382'itve'
      Enabled = False
      OptionsImage.ImageIndex = 364
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      Visible = False
      OnClick = btnStornoZdruzitveGostaClick
    end
    object btnZapriOkno: TcxButton
      Left = 1194
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      OnClick = btnZapriOknoClick
    end
  end
  object pnlGrid: TPanel
    Left = 0
    Top = 22
    Width = 1272
    Height = 131
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 1268
    object grid: TcxGrid
      AlignWithMargins = True
      Left = 6
      Top = 3
      Width = 1260
      Height = 125
      Margins.Left = 6
      Margins.Right = 6
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      TabOrder = 0
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 1266
      ExplicitHeight = 129
      object grdw: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        OnFocusedRecordChanged = grdwFocusedRecordChanged
        DataController.DataSource = dsVeza
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        FilterRow.InfoText = 'Vpi'#353'ite Filter'
        FilterRow.ApplyChanges = fracImmediately
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
        OptionsView.ExpandButtonsForEmptyDetails = False
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object grdwVEZA_ID: TcxGridDBColumn
          Caption = 'Veza'
          DataBinding.FieldName = 'VEZA_ID'
          MinWidth = 50
          Options.Editing = False
          Options.Filtering = False
          Options.FilteringFilteredItemsList = False
          Options.FilteringMRUItemsList = False
          Options.FilteringPopup = False
          Options.FilteringPopupMultiSelect = False
          Options.GroupFooters = False
          Options.Grouping = False
          Options.Moving = False
          Width = 100
        end
        object grdwNAZIV: TcxGridDBColumn
          Caption = 'Naziv'
          DataBinding.FieldName = 'NAZIV'
          Width = 221
        end
        object grdwSTATUS: TcxGridDBColumn
          DataBinding.FieldName = 'STATUS'
          Visible = False
        end
        object grdwSTATUS_STRING: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'STATUS_STRING'
          Width = 161
        end
        object grdwDATUM_SPREMEMBE: TcxGridDBColumn
          Caption = 'Datum Spremembe'
          DataBinding.FieldName = 'DATUM_SPREMEMBE'
          PropertiesClassName = 'TcxDateEditProperties'
        end
        object grdwOSEBA_ID: TcxGridDBColumn
          Caption = 'Oseba ID'
          DataBinding.FieldName = 'OSEBA_ID'
        end
        object grdwOSEBA_NAZIV: TcxGridDBColumn
          Caption = 'Naziv Osebe'
          DataBinding.FieldName = 'OSEBA_NAZIV'
        end
      end
      object grdlvl: TcxGridLevel
        GridView = grdw
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1272
    Height = 22
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 1268
    object chkPrikazUrejenih: TcxCheckBox
      Left = 6
      Top = 0
      Caption = 'Prika'#382'i '#382'e urejene veze gostov'
      Properties.OnEditValueChanged = chkPrikazUrejenihPropertiesEditValueChanged
      TabOrder = 0
    end
  end
  object pnlDrzava: TPanel
    Left = 524
    Top = 450
    Width = 390
    Height = 135
    TabOrder = 4
    Visible = False
    object grdDrzava: TcxGrid
      Left = 1
      Top = 1
      Width = 388
      Height = 105
      Align = alClient
      TabOrder = 0
      object grdwDrzava: TcxGridDBTableView
        OnKeyPress = grdwDrzavaKeyPress
        Navigator.Buttons.CustomButtons = <>
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = grdwDrzavaCellDblClick
        OnSelectionChanged = grdwDrzavaSelectionChanged
        DataController.DataSource = dsListaDrzav
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        FilterRow.InfoText = 'Vpi'#353'ite Filter'
        FilterRow.ApplyChanges = fracImmediately
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object grdwDrzavaDRZAVA_ID: TcxGridDBColumn
          Caption = 'ID'
          DataBinding.FieldName = 'DRZAVA_ID'
        end
        object grdwDrzavaNAZIV: TcxGridDBColumn
          Caption = 'Naziv'
          DataBinding.FieldName = 'NAZIV'
        end
      end
      object grdwPoste: TcxGridDBTableView
        OnKeyPress = grdwPosteKeyPress
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = grdwPosteCellDblClick
        OnSelectionChanged = grdwPosteSelectionChanged
        DataController.DataSource = dsListaPoste
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object grdwPostePOSTA_ID: TcxGridDBColumn
          Caption = 'ID'
          DataBinding.FieldName = 'POSTA_ID'
        end
        object grdwPosteNAZIVPOSTA: TcxGridDBColumn
          Caption = 'Naziv'
          DataBinding.FieldName = 'NAZIVPOSTA'
        end
        object grdwPosteDRZAVA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DRZAVA_ID'
          Visible = False
        end
        object grdwPosteREGIJA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'REGIJA_ID'
          Visible = False
        end
      end
      object Level1: TcxGridLevel
        GridView = grdwDrzava
      end
      object Level2: TcxGridLevel
        GridView = grdwPoste
      end
    end
    object pnlDrzavaIzbor: TPanel
      Left = 1
      Top = 106
      Width = 388
      Height = 28
      Align = alBottom
      TabOrder = 1
      Visible = False
      object btnPrekliciDrzava: TcxButton
        Left = 308
        Top = 3
        Width = 75
        Height = 22
        Caption = 'Prekli'#269'i'
        OptionsImage.ImageIndex = 4
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 0
        OnClick = btnPrekliciDrzavaClick
      end
      object btnIzberiDrzava: TcxButton
        Left = 227
        Top = 3
        Width = 75
        Height = 22
        Caption = 'Izberi'
        OptionsImage.ImageIndex = 3
        OptionsImage.Images = frmStylesRcp.IkoneRcp
        TabOrder = 1
        OnClick = btnIzberiDrzavaClick
      end
    end
  end
  object sqlVeza: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        '/* V BEFORE OPEN EVENTU DATASETA SE NASTAVI SQL DODATNI POGOJI *' +
        '/'
      
        'SELECT VEZA_ID,G.NAZIV,DV.STATUS,DV.DATUM_SPREMEMBE,DV.OSEBA_ID,' +
        'O.NAZIV OSEBA_NAZIV,CASE STATUS WHEN 0 THEN '#39'Odprto'#39' WHEN 1 THEN' +
        ' '#39'V teku'#39' ELSE '#39'Obdelano'#39' END AS STATUS_STRING FROM DUPLIKAT_VEZ' +
        'A DV LEFT OUTER JOIN GOST G ON G.GOST_ID = DV.GOST_ID LEFT OUTER' +
        ' JOIN OSEBJE O ON DV.OSEBA_ID = O.OSEBA_ID WHERE DV.MASTER = 1')
    Left = 192
    Top = 38
    object sqlVezaVEZA_ID: TFloatField
      FieldName = 'VEZA_ID'
    end
    object sqlVezaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlVezaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object sqlVezaSTATUS_STRING: TStringField
      FieldName = 'STATUS_STRING'
      FixedChar = True
      Size = 8
    end
    object sqlVezaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object sqlVezaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object sqlVezaOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Size = 50
    end
  end
  object dsVeza: TDataSource
    DataSet = tblVeza
    Left = 386
    Top = 36
  end
  object vezaProvider: TDataSetProvider
    DataSet = sqlVeza
    Left = 254
    Top = 38
  end
  object tblVeza: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'vezaProvider'
    BeforeOpen = tblVezaBeforeOpen
    Left = 326
    Top = 38
    object tblVezaVEZA_ID: TFloatField
      FieldName = 'VEZA_ID'
    end
    object tblVezaNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblVezaSTATUS: TFloatField
      FieldName = 'STATUS'
    end
    object tblVezaSTATUS_STRING: TStringField
      FieldName = 'STATUS_STRING'
      FixedChar = True
      Size = 128
    end
    object tblVezaDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblVezaOSEBA_ID: TFloatField
      FieldName = 'OSEBA_ID'
    end
    object tblVezaOSEBA_NAZIV: TStringField
      FieldName = 'OSEBA_NAZIV'
      Size = 50
    end
  end
  object sqlGosti: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      '* se polni v NaloziPrimerjavoGostov funkcija*')
    Left = 194
    Top = 192
    object sqlGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object sqlGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      Size = 3
    end
    object sqlGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlGostiSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlGostiEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object sqlGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object sqlGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Size = 40
    end
    object sqlGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object sqlGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object sqlGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
    end
    object sqlGostiSTAN: TFloatField
      FieldName = 'STAN'
    end
    object sqlGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object sqlGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object sqlGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object sqlGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object sqlGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object sqlGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object sqlGostiINTERES: TFloatField
      FieldName = 'INTERES'
    end
    object sqlGostiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
    object sqlGostiTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object sqlGostiFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object sqlGostiEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlGostiZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'
      Size = 9
    end
    object sqlGostiTITULA: TStringField
      FieldName = 'TITULA'
    end
    object sqlGostiKREDIT_KARD: TStringField
      FieldName = 'KREDIT_KARD'
      Size = 150
    end
    object sqlGostiPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
    end
    object sqlGostiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object sqlGostiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object sqlGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlGostiIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlGostiBONUS: TFloatField
      FieldName = 'BONUS'
    end
    object sqlGostiDRZAVLJAN_ID: TFloatField
      FieldName = 'DRZAVLJAN_ID'
    end
    object sqlGostiNASLOV_PODJETJE: TStringField
      FieldName = 'NASLOV_PODJETJE'
      Size = 40
    end
    object sqlGostiKRAJ_PODJETJE: TStringField
      FieldName = 'KRAJ_PODJETJE'
      Size = 40
    end
    object sqlGostiDAVCNAST_PODJETJE: TStringField
      FieldName = 'DAVCNAST_PODJETJE'
      Size = 24
    end
    object sqlGostiCRM_ID: TStringField
      FieldName = 'CRM_ID'
      Size = 24
    end
    object sqlGostiOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
    end
    object sqlGostiCRM_RAZRED_ID: TFloatField
      FieldName = 'CRM_RAZRED_ID'
    end
    object sqlGostiDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object sqlGostiSPREJET_OBRAZEC: TStringField
      FieldName = 'SPREJET_OBRAZEC'
      Size = 1
    end
    object sqlGostiDATUM_OBRAZEC: TDateTimeField
      FieldName = 'DATUM_OBRAZEC'
    end
    object sqlGostiJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
    end
    object sqlGostiCRM: TFloatField
      FieldName = 'CRM'
    end
    object sqlGostiTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlGostiPZ_KARTICA: TStringField
      FieldName = 'PZ_KARTICA'
      Size = 255
    end
    object sqlGostiVIR_PRIDOBITVE: TStringField
      FieldName = 'VIR_PRIDOBITVE'
      Size = 255
    end
    object sqlGostiSTRM_PRISTOPA: TFloatField
      FieldName = 'STRM_PRISTOPA'
    end
    object sqlGostiOPERATER_PRISTOPA: TFloatField
      FieldName = 'OPERATER_PRISTOPA'
    end
    object sqlGostiDATUM_PRISTOPA: TDateTimeField
      FieldName = 'DATUM_PRISTOPA'
    end
    object sqlGostiSKUPAJ_TOCKE: TFloatField
      FieldName = 'SKUPAJ_TOCKE'
    end
    object sqlGostiKORISCENE_TOCKE: TFloatField
      FieldName = 'KORISCENE_TOCKE'
    end
    object sqlGostiSTANJE: TFloatField
      FieldName = 'STANJE'
    end
    object sqlGostiNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
    end
    object sqlGostiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object sqlGostiCRM_OBRAZEC_PODPISAN: TFloatField
      FieldName = 'CRM_OBRAZEC_PODPISAN'
    end
    object sqlGostiCRM_DATUM_PODPISA: TDateTimeField
      FieldName = 'CRM_DATUM_PODPISA'
    end
    object sqlGostiCRM_STATUS_CLANSTVA: TFloatField
      FieldName = 'CRM_STATUS_CLANSTVA'
    end
    object sqlGostiKREDIT_KARD_2: TStringField
      FieldName = 'KREDIT_KARD_2'
      Size = 50
    end
    object sqlGostiOSEBA_ID_SPREMEMBE: TFloatField
      FieldName = 'OSEBA_ID_SPREMEMBE'
    end
    object sqlGostiSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
    object sqlGostiTIP_OBRAZEC: TStringField
      FieldName = 'TIP_OBRAZEC'
      Size = 1
    end
    object sqlGostiWRM: TStringField
      FieldName = 'WRM'
      Size = 1
    end
    object sqlGostiTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
    end
    object sqlGostiTIP_SPECIFIK_ID: TFloatField
      FieldName = 'TIP_SPECIFIK_ID'
    end
    object sqlGostiTIP_SLH_ID: TFloatField
      FieldName = 'TIP_SLH_ID'
    end
    object sqlGostiOZNACENO: TFloatField
      FieldName = 'OZNACENO'
    end
    object sqlGostiPZ: TStringField
      FieldName = 'PZ'
      Size = 10
    end
    object sqlGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 8
    end
    object sqlGostiMASTER: TFloatField
      FieldName = 'MASTER'
    end
    object sqlGostiNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 40
    end
    object sqlGostiINDEKS: TFloatField
      FieldName = 'INDEKS'
    end
    object sqlGostiOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 1000
    end
  end
  object gostiProvider: TDataSetProvider
    DataSet = sqlGosti
    Left = 250
    Top = 194
  end
  object tblGosti: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'gostiProvider'
    Left = 320
    Top = 194
    object tblGostiGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblGostiTIP_GOST: TStringField
      FieldName = 'TIP_GOST'
      Size = 1
    end
    object tblGostiSTALNOST: TStringField
      FieldName = 'STALNOST'
      Size = 3
    end
    object tblGostiNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object tblGostiSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblGostiDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object tblGostiEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
    object tblGostiKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object tblGostiNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblGostiNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblGostiNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblGostiOBCINA_ID: TFloatField
      FieldName = 'OBCINA_ID'
    end
    object tblGostiDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblGostiPODJETJE: TStringField
      FieldName = 'PODJETJE'
      Size = 40
    end
    object tblGostiPOKLIC_ID: TStringField
      FieldName = 'POKLIC_ID'
      Size = 2
    end
    object tblGostiDEJAVNOST_ID: TStringField
      FieldName = 'DEJAVNOST_ID'
      Size = 10
    end
    object tblGostiSTOPNJA_IZOB: TFloatField
      FieldName = 'STOPNJA_IZOB'
    end
    object tblGostiSTAN: TFloatField
      FieldName = 'STAN'
    end
    object tblGostiTIP_OS_DOK: TStringField
      FieldName = 'TIP_OS_DOK'
      Size = 2
    end
    object tblGostiID_OS_DOK: TStringField
      FieldName = 'ID_OS_DOK'
      Size = 15
    end
    object tblGostiIZD_OS_DOK: TStringField
      FieldName = 'IZD_OS_DOK'
      Size = 25
    end
    object tblGostiDAT_IZD_OS_DOK: TDateTimeField
      FieldName = 'DAT_IZD_OS_DOK'
    end
    object tblGostiDAT_VELJ_OS_DOK: TDateTimeField
      FieldName = 'DAT_VELJ_OS_DOK'
    end
    object tblGostiSPOROCILA: TStringField
      FieldName = 'SPOROCILA'
      Size = 1
    end
    object tblGostiINTERES: TFloatField
      FieldName = 'INTERES'
    end
    object tblGostiOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblGostiSTEVILO_BIVANJ: TFloatField
      FieldName = 'STEVILO_BIVANJ'
    end
    object tblGostiTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object tblGostiFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object tblGostiEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblGostiZZZSSTEV: TStringField
      FieldName = 'ZZZSSTEV'
      Size = 9
    end
    object tblGostiTITULA: TStringField
      FieldName = 'TITULA'
    end
    object tblGostiKREDIT_KARD: TStringField
      FieldName = 'KREDIT_KARD'
      Size = 150
    end
    object tblGostiPRIPADNOST: TStringField
      FieldName = 'PRIPADNOST'
    end
    object tblGostiPOPUST_ID: TFloatField
      FieldName = 'POPUST_ID'
    end
    object tblGostiODSTOTEK: TFloatField
      FieldName = 'ODSTOTEK'
    end
    object tblGostiPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object tblGostiIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object tblGostiBONUS: TFloatField
      FieldName = 'BONUS'
    end
    object tblGostiDRZAVLJAN_ID: TFloatField
      FieldName = 'DRZAVLJAN_ID'
    end
    object tblGostiNASLOV_PODJETJE: TStringField
      FieldName = 'NASLOV_PODJETJE'
      Size = 40
    end
    object tblGostiKRAJ_PODJETJE: TStringField
      FieldName = 'KRAJ_PODJETJE'
      Size = 40
    end
    object tblGostiDAVCNAST_PODJETJE: TStringField
      FieldName = 'DAVCNAST_PODJETJE'
      Size = 24
    end
    object tblGostiCRM_ID: TStringField
      FieldName = 'CRM_ID'
      Size = 24
    end
    object tblGostiOSEBA_ID_STAT: TFloatField
      FieldName = 'OSEBA_ID_STAT'
    end
    object tblGostiCRM_RAZRED_ID: TFloatField
      FieldName = 'CRM_RAZRED_ID'
    end
    object tblGostiDATUM_SPREMEMBE: TDateTimeField
      FieldName = 'DATUM_SPREMEMBE'
    end
    object tblGostiSPREJET_OBRAZEC: TStringField
      FieldName = 'SPREJET_OBRAZEC'
      Size = 1
    end
    object tblGostiDATUM_OBRAZEC: TDateTimeField
      FieldName = 'DATUM_OBRAZEC'
    end
    object tblGostiJEZIK_SK: TFloatField
      FieldName = 'JEZIK_SK'
    end
    object tblGostiCRM: TFloatField
      FieldName = 'CRM'
    end
    object tblGostiTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object tblGostiPZ_KARTICA: TStringField
      FieldName = 'PZ_KARTICA'
      Size = 255
    end
    object tblGostiVIR_PRIDOBITVE: TStringField
      FieldName = 'VIR_PRIDOBITVE'
      Size = 255
    end
    object tblGostiSTRM_PRISTOPA: TFloatField
      FieldName = 'STRM_PRISTOPA'
    end
    object tblGostiOPERATER_PRISTOPA: TFloatField
      FieldName = 'OPERATER_PRISTOPA'
    end
    object tblGostiDATUM_PRISTOPA: TDateTimeField
      FieldName = 'DATUM_PRISTOPA'
    end
    object tblGostiSKUPAJ_TOCKE: TFloatField
      FieldName = 'SKUPAJ_TOCKE'
    end
    object tblGostiKORISCENE_TOCKE: TFloatField
      FieldName = 'KORISCENE_TOCKE'
    end
    object tblGostiSTANJE: TFloatField
      FieldName = 'STANJE'
    end
    object tblGostiNIVO_CLANSTVA: TFloatField
      FieldName = 'NIVO_CLANSTVA'
    end
    object tblGostiPARTNER_ID: TFloatField
      FieldName = 'PARTNER_ID'
    end
    object tblGostiCRM_OBRAZEC_PODPISAN: TFloatField
      FieldName = 'CRM_OBRAZEC_PODPISAN'
    end
    object tblGostiCRM_DATUM_PODPISA: TDateTimeField
      FieldName = 'CRM_DATUM_PODPISA'
    end
    object tblGostiCRM_STATUS_CLANSTVA: TFloatField
      FieldName = 'CRM_STATUS_CLANSTVA'
    end
    object tblGostiKREDIT_KARD_2: TStringField
      FieldName = 'KREDIT_KARD_2'
      Size = 50
    end
    object tblGostiOSEBA_ID_SPREMEMBE: TFloatField
      FieldName = 'OSEBA_ID_SPREMEMBE'
    end
    object tblGostiSPOROCILA_PREK: TStringField
      FieldName = 'SPOROCILA_PREK'
      Size = 5
    end
    object tblGostiTIP_OBRAZEC: TStringField
      FieldName = 'TIP_OBRAZEC'
      Size = 1
    end
    object tblGostiWRM: TStringField
      FieldName = 'WRM'
      Size = 1
    end
    object tblGostiTIP_STALNOSTI_ID: TFloatField
      FieldName = 'TIP_STALNOSTI_ID'
    end
    object tblGostiTIP_SPECIFIK_ID: TFloatField
      FieldName = 'TIP_SPECIFIK_ID'
    end
    object tblGostiTIP_SLH_ID: TFloatField
      FieldName = 'TIP_SLH_ID'
    end
    object tblGostiOZNACENO: TFloatField
      FieldName = 'OZNACENO'
      ProviderFlags = []
    end
    object tblGostiPZ: TStringField
      FieldName = 'PZ'
      Size = 10
    end
    object tblGostiSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 8
    end
    object tblGostiMASTER: TFloatField
      FieldName = 'MASTER'
    end
    object tblGostiNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 40
    end
    object tblGostiINDEKS: TFloatField
      FieldName = 'INDEKS'
    end
    object tblGostiOPOMBA2: TStringField
      FieldName = 'OPOMBA2'
      Size = 1000
    end
  end
  object dsGosti: TDataSource
    DataSet = tblGosti
    Left = 386
    Top = 192
  end
  object dsRezultat: TDataSource
    DataSet = tblRezultat
    Left = 234
    Top = 294
  end
  object sqlRezultat: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'SELECT '
      'G.GOST_ID,'
      'G.IME,'
      'G.PRIIMEK,'
      #39'PRAZNO'#39' AS PZ,'
      #39'PRAZNO'#39' AS STATUS,'
      'G.DAT_ROJSTVA,'
      'G.NAS_ULICA,'
      'G.NAS_POSTA,'
      'G.NAS_KRAJ,'
      'G.KRAJ_ROJSTVA,'
      'G.OPOMBA,'
      'G.DRZAVA_ID,'
      'D.NAZIV AS NAZIV_DRZAVA,'
      'G.TEL,'
      'G.TEL_GSM,'
      'G.FAX,'
      'G.EMAIL,'
      'G.TITULA,'
      'G.SPOL,'
      'G.EMSO'
      'FROM GOST G'
      'LEFT OUTER JOIN DRZAVA D ON G.DRZAVA_ID=D.DRZAVA_ID'
      'WHERE 1=0')
    Left = 34
    Top = 294
    object sqlRezultatGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object sqlRezultatIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object sqlRezultatPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object sqlRezultatPZ: TStringField
      FieldName = 'PZ'
      FixedChar = True
      Size = 6
    end
    object sqlRezultatSTATUS: TStringField
      FieldName = 'STATUS'
      FixedChar = True
      Size = 6
    end
    object sqlRezultatDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object sqlRezultatNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object sqlRezultatNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object sqlRezultatNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object sqlRezultatKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object sqlRezultatOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object sqlRezultatDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlRezultatNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 40
    end
    object sqlRezultatTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object sqlRezultatTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object sqlRezultatFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object sqlRezultatEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object sqlRezultatTITULA: TStringField
      FieldName = 'TITULA'
    end
    object sqlRezultatSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object sqlRezultatEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
  end
  object providerRezultat: TDataSetProvider
    DataSet = sqlRezultat
    Left = 100
    Top = 296
  end
  object tblRezultat: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerRezultat'
    BeforeApplyUpdates = tblRezultatBeforeApplyUpdates
    Left = 178
    Top = 296
    object tblRezultatGOST_ID: TFloatField
      FieldName = 'GOST_ID'
    end
    object tblRezultatIME: TStringField
      FieldName = 'IME'
      Size = 40
    end
    object tblRezultatPRIIMEK: TStringField
      FieldName = 'PRIIMEK'
      Size = 40
    end
    object tblRezultatPZ: TStringField
      FieldName = 'PZ'
      FixedChar = True
      Size = 6
    end
    object tblRezultatSTATUS: TStringField
      FieldName = 'STATUS'
      FixedChar = True
      Size = 6
    end
    object tblRezultatDAT_ROJSTVA: TDateTimeField
      FieldName = 'DAT_ROJSTVA'
    end
    object tblRezultatNAS_ULICA: TStringField
      FieldName = 'NAS_ULICA'
      Size = 30
    end
    object tblRezultatNAS_POSTA: TStringField
      FieldName = 'NAS_POSTA'
      Size = 9
    end
    object tblRezultatNAS_KRAJ: TStringField
      FieldName = 'NAS_KRAJ'
      Size = 30
    end
    object tblRezultatKRAJ_ROJSTVA: TStringField
      FieldName = 'KRAJ_ROJSTVA'
      Size = 60
    end
    object tblRezultatOPOMBA: TStringField
      FieldName = 'OPOMBA'
      Size = 255
    end
    object tblRezultatDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblRezultatNAZIV_DRZAVA: TStringField
      FieldName = 'NAZIV_DRZAVA'
      Size = 40
    end
    object tblRezultatTEL: TStringField
      FieldName = 'TEL'
      Size = 50
    end
    object tblRezultatTEL_GSM: TStringField
      FieldName = 'TEL_GSM'
      Size = 100
    end
    object tblRezultatFAX: TStringField
      FieldName = 'FAX'
      Size = 50
    end
    object tblRezultatEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 50
    end
    object tblRezultatTITULA: TStringField
      FieldName = 'TITULA'
    end
    object tblRezultatSPOL: TStringField
      FieldName = 'SPOL'
      Size = 1
    end
    object tblRezultatEMSO: TStringField
      FieldName = 'EMSO'
      Size = 13
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 1154
    Top = 96
  end
  object sqlListaDrzav: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      
        'SELECT DRZAVA_ID,NAZIV,SIFRANT_POST FROM DRZAVA ORDER BY DRZAVA_' +
        'ID')
    Left = 648
    Top = 246
    object sqlListaDrzavDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlListaDrzavNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object sqlListaDrzavSIFRANT_POST: TStringField
      FieldName = 'SIFRANT_POST'
      Size = 1
    end
  end
  object dsListaDrzav: TDataSource
    DataSet = tblListaDrzav
    Left = 836
    Top = 246
  end
  object tblListaDrzav: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerListaDrzav'
    Left = 784
    Top = 248
    object tblListaDrzavDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblListaDrzavNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 40
    end
    object tblListaDrzavSIFRANT_POST: TStringField
      FieldName = 'SIFRANT_POST'
      Size = 1
    end
  end
  object providerListaDrzav: TDataSetProvider
    DataSet = sqlListaDrzav
    Left = 722
    Top = 246
  end
  object sqlListaPoste: TFDQuery
    ConnectionName = 'DBRECEPC'
    UpdateOptions.AssignedValues = [uvUpdateMode]
    UpdateOptions.UpdateMode = upWhereAll
    SQL.Strings = (
      
        'SELECT * FROM POSTA WHERE DRZAVA_ID = :DRZAVA_ID ORDER BY POSTA_' +
        'ID')
    Left = 646
    Top = 304
    ParamData = <
      item
        Name = 'DRZAVA_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlListaPostePOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object sqlListaPosteNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 40
    end
    object sqlListaPosteDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object sqlListaPosteREGIJA_ID: TFloatField
      FieldName = 'REGIJA_ID'
    end
  end
  object providerListaPoste: TDataSetProvider
    DataSet = sqlListaPoste
    Left = 722
    Top = 308
  end
  object tblListaPoste: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'providerListaPoste'
    Left = 812
    Top = 310
    object tblListaPostePOSTA_ID: TStringField
      FieldName = 'POSTA_ID'
      Size = 9
    end
    object tblListaPosteNAZIVPOSTA: TStringField
      FieldName = 'NAZIVPOSTA'
      Size = 40
    end
    object tblListaPosteDRZAVA_ID: TFloatField
      FieldName = 'DRZAVA_ID'
    end
    object tblListaPosteREGIJA_ID: TFloatField
      FieldName = 'REGIJA_ID'
    end
  end
  object dsListaPoste: TDataSource
    DataSet = tblListaPoste
    Left = 872
    Top = 312
  end
end
