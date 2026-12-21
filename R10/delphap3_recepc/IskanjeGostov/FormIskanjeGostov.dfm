object frmIskanjeGostov: TfrmIskanjeGostov
  Left = 0
  Top = 0
  BiDiMode = bdLeftToRight
  Caption = 'Gosti'
  ClientHeight = 544
  ClientWidth = 1488
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  ParentBiDiMode = False
  Position = poScreenCenter
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1488
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 1268
    object Label1: TLabel
      Left = 8
      Top = 9
      Width = 46
      Height = 16
      Caption = 'Iskanje:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edIskanje: TcxTextEdit
      Left = 60
      Top = 6
      BeepOnEnter = False
      Properties.AutoSelect = False
      Properties.CharCase = ecUpperCase
      Properties.OnEditValueChanged = edIskanjePropertiesEditValueChanged
      StyleFocused.Color = clWindow
      TabOrder = 0
      OnKeyPress = edIskanjeKeyPress
      Width = 209
    end
    object btnPobrisiIzbor: TcxButton
      Left = 275
      Top = 6
      Width = 113
      Height = 26
      Caption = 'Pobri'#353'i Izbor'
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnPobrisiIzborClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 36
    Width = 1488
    Height = 472
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 1268
    ExplicitHeight = 471
    object grid: TcxGrid
      Left = 0
      Top = 0
      Width = 1488
      Height = 472
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1268
      ExplicitHeight = 471
      object grdw: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = grdwCellDblClick
        OnCustomDrawCell = grdwCustomDrawCell
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dmIskanjeGostov.dsGosti
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        FilterRow.InfoText = 'Kliknite tukaj, da definirate filter'
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.HideFocusRectOnExit = False
        OptionsSelection.UnselectFocusedRecordOnExit = False
        OptionsView.NoDataToDisplayInfoText = '<ni podatkov za prikaz>'
        OptionsView.GroupByBox = False
        Styles.Content = Default
        Styles.OnGetContentStyle = gd
        Styles.Inactive = Default
        Styles.Selection = styleFocused
        object grdwOZNACENO: TcxGridDBColumn
          Caption = 'Ozn.'
          DataBinding.FieldName = 'OZNACENO'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taRightJustify
          Properties.DisplayGrayed = 'False'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          Properties.OnChange = grdwOZNACENOPropertiesChange
          Properties.OnEditValueChanged = grdwOZNACENOPropertiesEditValueChanged
          VisibleForCustomization = False
          Width = 53
        end
        object grdwGOST_ID_STR: TcxGridDBColumn
          DataBinding.FieldName = 'GOST_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwNAZIV: TcxGridDBColumn
          DataBinding.FieldName = 'NAZIV'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 208
        end
        object grdwSPOL: TcxGridDBColumn
          DataBinding.FieldName = 'SPOL'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 35
        end
        object grdwDAT_ROJSTVA: TcxGridDBColumn
          DataBinding.FieldName = 'DAT_ROJSTVA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 116
        end
        object grdwKRAJ_ROJSTVA: TcxGridDBColumn
          DataBinding.FieldName = 'KRAJ_ROJSTVA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 96
        end
        object grdwNAS_ULICA: TcxGridDBColumn
          DataBinding.FieldName = 'NAS_ULICA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 149
        end
        object grdwNAS_KRAJ: TcxGridDBColumn
          DataBinding.FieldName = 'NAS_KRAJ'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 128
        end
        object grdwNAS_POSTA: TcxGridDBColumn
          DataBinding.FieldName = 'NAS_POSTA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 60
        end
        object grdwDRZAVA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DRZAVA_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDRZAVA_NAZIV: TcxGridDBColumn
          Caption = 'Dr'#382'ava'
          DataBinding.FieldName = 'NAZIV_DRZAVA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 95
        end
        object grdwEMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMAIL'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 131
        end
        object grdwTEL: TcxGridDBColumn
          DataBinding.FieldName = 'TEL'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 136
        end
        object grdwTEL_GSM: TcxGridDBColumn
          DataBinding.FieldName = 'TEL_GSM'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 130
        end
        object grdwPZ: TcxGridDBColumn
          DataBinding.FieldName = 'PZ'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 107
        end
        object grdwSTATUS: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'STATUS'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 117
        end
        object grdwOPOMBA: TcxGridDBColumn
          DataBinding.FieldName = 'OPOMBA'
          Options.Editing = False
          VisibleForCustomization = False
          Width = 373
        end
        object grdwEMSO: TcxGridDBColumn
          DataBinding.FieldName = 'EMSO'
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPRIPADNOST: TcxGridDBColumn
          DataBinding.FieldName = 'PRIPADNOST'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwGOST_ID: TcxGridDBColumn
          DataBinding.FieldName = 'GOST_ID'
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_GOST: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_GOST'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSTALNOST: TcxGridDBColumn
          DataBinding.FieldName = 'STALNOST'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDAT_ROJSTVA_STR_KRATKO: TcxGridDBColumn
          Caption = 'Datum Rojstva'
          DataBinding.FieldName = 'DAT_ROJSTVA_STR_KRATKO'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDAT_ROJSTVA_STR: TcxGridDBColumn
          Caption = 'Datum Rojstva'
          DataBinding.FieldName = 'DAT_ROJSTVA_STR'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwLETO_STR: TcxGridDBColumn
          DataBinding.FieldName = 'LETO_STR'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwOBCINA_ID: TcxGridDBColumn
          DataBinding.FieldName = 'OBCINA_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPODJETJE: TcxGridDBColumn
          DataBinding.FieldName = 'PODJETJE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPOKLIC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'POKLIC_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDEJAVNOST_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DEJAVNOST_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSTOPNJA_IZOB: TcxGridDBColumn
          DataBinding.FieldName = 'STOPNJA_IZOB'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSTAN: TcxGridDBColumn
          DataBinding.FieldName = 'STAN'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_OS_DOK: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_OS_DOK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwID_OS_DOK: TcxGridDBColumn
          DataBinding.FieldName = 'ID_OS_DOK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwIZD_OS_DOK: TcxGridDBColumn
          DataBinding.FieldName = 'IZD_OS_DOK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDAT_IZD_OS_DOK: TcxGridDBColumn
          DataBinding.FieldName = 'DAT_IZD_OS_DOK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDAT_VELJ_OS_DOK: TcxGridDBColumn
          DataBinding.FieldName = 'DAT_VELJ_OS_DOK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSPOROCILA: TcxGridDBColumn
          DataBinding.FieldName = 'SPOROCILA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwINTERES: TcxGridDBColumn
          DataBinding.FieldName = 'INTERES'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSTEVILO_BIVANJ: TcxGridDBColumn
          DataBinding.FieldName = 'STEVILO_BIVANJ'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwFAX: TcxGridDBColumn
          DataBinding.FieldName = 'FAX'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwZZZSSTEV: TcxGridDBColumn
          DataBinding.FieldName = 'ZZZSSTEV'
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTITULA: TcxGridDBColumn
          DataBinding.FieldName = 'TITULA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwKREDIT_KARD: TcxGridDBColumn
          DataBinding.FieldName = 'KREDIT_KARD'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPOPUST_ID: TcxGridDBColumn
          DataBinding.FieldName = 'POPUST_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwODSTOTEK: TcxGridDBColumn
          DataBinding.FieldName = 'ODSTOTEK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPRIIMEK: TcxGridDBColumn
          DataBinding.FieldName = 'PRIIMEK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwIME: TcxGridDBColumn
          DataBinding.FieldName = 'IME'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwBONUS: TcxGridDBColumn
          DataBinding.FieldName = 'BONUS'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDRZAVLJAN_ID: TcxGridDBColumn
          DataBinding.FieldName = 'DRZAVLJAN_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwNASLOV_PODJETJE: TcxGridDBColumn
          DataBinding.FieldName = 'NASLOV_PODJETJE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwKRAJ_PODJETJE: TcxGridDBColumn
          DataBinding.FieldName = 'KRAJ_PODJETJE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDAVCNAST_PODJETJE: TcxGridDBColumn
          DataBinding.FieldName = 'DAVCNAST_PODJETJE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwCRM_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CRM_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 58
        end
        object grdwOPOMBA2: TcxGridDBColumn
          DataBinding.FieldName = 'OPOMBA2'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwOSEBA_ID_STAT: TcxGridDBColumn
          DataBinding.FieldName = 'OSEBA_ID_STAT'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwCRM_RAZRED_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CRM_RAZRED_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDATUM_SPREMEMBE: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM_SPREMEMBE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSPREJET_OBRAZEC: TcxGridDBColumn
          DataBinding.FieldName = 'SPREJET_OBRAZEC'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDATUM_OBRAZEC: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM_OBRAZEC'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwJEZIK_SK: TcxGridDBColumn
          DataBinding.FieldName = 'JEZIK_SK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwCRM: TcxGridDBColumn
          DataBinding.FieldName = 'CRM'
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPZ_KARTICA: TcxGridDBColumn
          DataBinding.FieldName = 'PZ_KARTICA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 171
        end
        object grdwVIR_PRIDOBITVE: TcxGridDBColumn
          DataBinding.FieldName = 'VIR_PRIDOBITVE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSTRM_PRISTOPA: TcxGridDBColumn
          DataBinding.FieldName = 'STRM_PRISTOPA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwOPERATER_PRISTOPA: TcxGridDBColumn
          DataBinding.FieldName = 'OPERATER_PRISTOPA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwDATUM_PRISTOPA: TcxGridDBColumn
          DataBinding.FieldName = 'DATUM_PRISTOPA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSKUPAJ_TOCKE: TcxGridDBColumn
          DataBinding.FieldName = 'SKUPAJ_TOCKE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 81
        end
        object grdwKORISCENE_TOCKE: TcxGridDBColumn
          DataBinding.FieldName = 'KORISCENE_TOCKE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 88
        end
        object grdwSTANJE: TcxGridDBColumn
          DataBinding.FieldName = 'STANJE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwNIVO_CLANSTVA: TcxGridDBColumn
          DataBinding.FieldName = 'NIVO_CLANSTVA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 71
        end
        object grdwPARTNER_ID: TcxGridDBColumn
          DataBinding.FieldName = 'PARTNER_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwCRM_OBRAZEC_PODPISAN: TcxGridDBColumn
          DataBinding.FieldName = 'CRM_OBRAZEC_PODPISAN'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
          Width = 110
        end
        object grdwCRM_DATUM_PODPISA: TcxGridDBColumn
          DataBinding.FieldName = 'CRM_DATUM_PODPISA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwCRM_STATUS_CLANSTVA: TcxGridDBColumn
          DataBinding.FieldName = 'CRM_STATUS_CLANSTVA'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwKREDIT_KARD_2: TcxGridDBColumn
          DataBinding.FieldName = 'KREDIT_KARD_2'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwOSEBA_ID_SPREMEMBE: TcxGridDBColumn
          DataBinding.FieldName = 'OSEBA_ID_SPREMEMBE'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwSPOROCILA_PREK: TcxGridDBColumn
          DataBinding.FieldName = 'SPOROCILA_PREK'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_OBRAZEC: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_OBRAZEC'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwWRM: TcxGridDBColumn
          DataBinding.FieldName = 'WRM'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_STALNOSTI_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_STALNOSTI_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_SPECIFIK_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_SPECIFIK_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwTIP_SLH_ID: TcxGridDBColumn
          DataBinding.FieldName = 'TIP_SLH_ID'
          Visible = False
          Options.Editing = False
          VisibleForCustomization = False
        end
        object grdwPOZOR: TcxGridDBColumn
          DataBinding.FieldName = 'POZOR'
          Visible = False
        end
      end
      object grdLvl: TcxGridLevel
        GridView = grdw
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 508
    Width = 1488
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 507
    ExplicitWidth = 1268
    DesignSize = (
      1488
      36)
    object btnShraniOznacene: TcxButton
      Left = 139
      Top = 6
      Width = 180
      Height = 25
      Caption = 'Shrani izbrano kot duplikat'
      OptionsImage.ImageIndex = 266
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 0
      OnClick = btnShraniOznaceneClick
    end
    object btnIzberiGosta: TcxButton
      Left = 1286
      Top = 6
      Width = 105
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Izberi gosta'
      ModalResult = 1
      OptionsImage.ImageIndex = 3
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 1
      OnClick = btnIzberiGostaClick
      ExplicitLeft = 1066
    end
    object btnPreklici: TcxButton
      Left = 1397
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Prekli'#269'i'
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 2
      OnClick = btnPrekliciClick
      ExplicitLeft = 1177
    end
    object BitBtn2: TcxButton
      Left = 325
      Top = 6
      Width = 121
      Height = 25
      Caption = 'Urejanje gosta'
      OptionsImage.ImageIndex = 137
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 3
      Visible = False
      OnClick = BitBtn2Click
    end
    object btnLista_KK: TcxButton
      Left = 582
      Top = 6
      Width = 110
      Height = 25
      Hint = 'Podatki o kreditnih karticah'
      Caption = 'Podatki KK'
      OptionsImage.ImageIndex = 369
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = False
      TabOrder = 5
      Visible = False
      OnClick = btnLista_KKClick
    end
    object btnBrisanje: TcxButton
      Left = 698
      Top = 6
      Width = 115
      Height = 25
      Caption = 'Brisanje gosta'
      OptionsImage.ImageIndex = 10
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 6
      Visible = False
      OnClick = btnBrisanjeClick
    end
    object BitBtn3: TcxButton
      Left = 452
      Top = 6
      Width = 124
      Height = 25
      Caption = 'Zgodovina gosta'
      OptionsImage.ImageIndex = 212
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 4
      Visible = False
      OnClick = BitBtn3Click
    end
    object BitBtn1: TcxButton
      Left = 1205
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Zapri'
      ModalResult = 2
      OptionsImage.ImageIndex = 4
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 7
      OnClick = btnPrekliciClick
      ExplicitLeft = 985
    end
    object btnPobrisiOznacbe: TcxButton
      Left = 8
      Top = 6
      Width = 125
      Height = 25
      Hint = 'Ponastavi izbor gostov na seznamu'
      Caption = 'Po'#269'i'#353'ti izbrane'
      OptionsImage.ImageIndex = 368
      OptionsImage.Images = frmStylesRcp.IkoneRcp
      TabOrder = 8
      OnClick = btnPobrisiOznacbeClick
    end
  end
  object TimerVpisa: TTimer
    Enabled = False
    Interval = 600
    OnTimer = TimerVpisaTimer
    Left = 354
    Top = 116
  end
  object grdwStili: TcxStyleRepository
    Left = 658
    Top = 284
    PixelsPerInch = 96
    object crmStyle: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clGreen
    end
    object zzzsStyle: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clBlue
    end
    object Default: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object styleMaster: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object styleFocused: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clHighlight
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clHighlightText
    end
    object zzzsCRMstyle: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clGradientActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clGreen
    end
    object PozorStyle: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clRed
    end
  end
end
