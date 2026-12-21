object frmRezervacije: TfrmRezervacije
  Left = 0
  Top = 44
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Rezervacije'
  ClientHeight = 718
  ClientWidth = 1286
  Color = clBtnFace
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 699
    Width = 1286
    Height = 19
    Panels = <>
  end
  object grd: TcxGrid
    Left = 0
    Top = 234
    Width = 1286
    Height = 429
    ParentCustomHint = False
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnEnter = grdEnter
    object grid: TcxGridDBTableView
      OnDblClick = gridDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCustomDrawCell = gridCustomDrawCell
      DataController.DataSource = dmGlaveRezervacij.dsGlaveRezervacijSQL
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      FilterRow.InfoText = '< filter >'
      FilterRow.Visible = True
      FilterRow.ApplyChanges = fracImmediately
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellSelect = False
      OptionsSelection.InvertSelect = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.NoDataToDisplayInfoText = '<Ni podatkov>'
      OptionsView.GroupByBox = False
      Styles.OnGetContentStyle = gridStylesGetContentStyle
      object gridREZERVACIJA_ID: TcxGridDBColumn
        Caption = 'Rez'
        DataBinding.FieldName = 'REZERVACIJA_ID'
      end
      object gridDOLOCILO_ID: TcxGridDBColumn
        Caption = 'Dol'
        DataBinding.FieldName = 'DOLOCILO_ID'
      end
      object gridRCG_ID: TcxGridDBColumn
        DataBinding.FieldName = 'RCG_ID'
        Width = 80
      end
      object gridTUJA_SIFRA: TcxGridDBColumn
        DataBinding.FieldName = 'TUJA_SIFRA'
      end
      object gridStat_Rez: TcxGridDBColumn
        Caption = 'Status'
        DataBinding.FieldName = 'Stat_Rez'
        Width = 120
      end
      object gridSTATUS: TcxGridDBColumn
        Caption = 'S'
        DataBinding.FieldName = 'STATUS'
      end
      object gridNAZIV_OSEBA: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_OSEBA'
        Width = 280
      end
      object gridCRMstatus: TcxGridDBColumn
        DataBinding.FieldName = 'CRMstatus'
        Width = 100
      end
      object gridPOMEMBNOST: TcxGridDBColumn
        DataBinding.FieldName = 'POMEMBNOST'
        Width = 84
      end
      object gridNAZIV: TcxGridDBColumn
        Caption = 'Partner'
        DataBinding.FieldName = 'NAZIV'
      end
      object gridObrat: TcxGridDBColumn
        DataBinding.FieldName = 'Obrat'
      end
      object gridNAZIVTIPA: TcxGridDBColumn
        Caption = 'Tip prostora'
        DataBinding.FieldName = 'NAZIVTIPA'
        Width = 120
      end
      object gridKOLIKO_SOB: TcxGridDBColumn
        Caption = #352't. Sob'
        DataBinding.FieldName = 'KOLIKO_SOB'
        Width = 45
      end
      object gridSteviloOseb: TcxGridDBColumn
        Caption = #352't. Oseb'
        DataBinding.FieldName = 'SteviloOseb'
        Width = 58
      end
      object gridFizicnaSoba: TcxGridDBColumn
        DataBinding.FieldName = 'FizicnaSoba'
        Width = 50
      end
      object gridDATUM_ZAC: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_ZAC'
        Width = 70
      end
      object gridDATUM_KON: TcxGridDBColumn
        DataBinding.FieldName = 'DATUM_KON'
        Width = 70
      end
      object gridStNoci: TcxGridDBColumn
        DataBinding.FieldName = 'StNoci'
        Width = 60
      end
      object gridStNocitev: TcxGridDBColumn
        DataBinding.FieldName = 'StNocitev'
        Width = 60
      end
      object gridNaziv_cenika: TcxGridDBColumn
        Caption = 'Cenik'
        DataBinding.FieldName = 'Naziv_cenika'
        Width = 124
      end
      object gridNAZIV_STORITVE: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_STORITVE'
        Width = 124
      end
      object gridCENA: TcxGridDBColumn
        DataBinding.FieldName = 'CENA'
      end
      object gridTIP_OBROK_P: TcxGridDBColumn
        Caption = 'Obrok p.'
        DataBinding.FieldName = 'TIP_OBROK_P'
        Width = 50
      end
      object gridTIP_OBROK_O: TcxGridDBColumn
        Caption = 'Obrok o.'
        DataBinding.FieldName = 'TIP_OBROK_O'
        Width = 50
      end
      object gridPostrezba: TcxGridDBColumn
        Caption = 'Postre'#382'ba'
        DataBinding.FieldName = 'Postrezba'
        Width = 55
      end
      object gridDAT_OPCIJA: TcxGridDBColumn
        Caption = 'Datum opcije'
        DataBinding.FieldName = 'DAT_OPCIJA'
        Width = 75
      end
      object gridDAT_REZERVACIJA: TcxGridDBColumn
        Caption = 'Datum rezerv.'
        DataBinding.FieldName = 'DAT_REZERVACIJA'
        Width = 75
      end
      object gridPOGODBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'POGODBA_ID'
      end
      object gridOpisPogodbe: TcxGridDBColumn
        DataBinding.FieldName = 'OpisPogodbe'
      end
      object gridPlacnik: TcxGridDBColumn
        Caption = 'Pla'#269'nik'
        DataBinding.FieldName = 'Placnik'
      end
      object gridKORISTI_OSEB: TcxGridDBColumn
        Caption = 'Kori'#353#269'eno'
        DataBinding.FieldName = 'KORISTI_OSEB'
        Width = 50
      end
      object gridNAZIV_TG: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_TG'
      end
      object gridNAZIV_TP: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_TP'
      end
      object gridNAZIV_PK: TcxGridDBColumn
        DataBinding.FieldName = 'NAZIV_PK'
      end
      object gridPROMO_KODA: TcxGridDBColumn
        DataBinding.FieldName = 'PROMO_KODA'
        Width = 106
      end
      object gridZadnjasprememba: TcxGridDBColumn
        DataBinding.FieldName = 'Zadnja_sprememba'
      end
      object gridDATUM_UPDATE: TcxGridDBColumn
        Caption = 'Datum'
        DataBinding.FieldName = 'DATUM_UPDATE'
      end
      object gridPrviVpis: TcxGridDBColumn
        DataBinding.FieldName = 'PrviVpis'
      end
      object gridNosilecPogodbe: TcxGridDBColumn
        Caption = 'Nosilec'
        DataBinding.FieldName = 'NosilecPogodbe'
      end
      object gridZNESEK: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK'
      end
      object gridZNESEK_O: TcxGridDBColumn
        DataBinding.FieldName = 'ZNESEK_O'
      end
      object gridOPOMBA: TcxGridDBColumn
        DataBinding.FieldName = 'OPOMBA'
        Width = 500
      end
      object gridJeCRM: TcxGridDBColumn
        DataBinding.FieldName = 'JeCRM'
        Visible = False
        VisibleForCustomization = False
        VisibleForEditForm = bFalse
      end
      object gridOSEBA_ID: TcxGridDBColumn
        DataBinding.FieldName = 'OSEBA_ID'
        Visible = False
        VisibleForCustomization = False
        VisibleForEditForm = bFalse
      end
      object gridAKONTACIJA: TcxGridDBColumn
        DataBinding.FieldName = 'AKONTACIJA'
        Visible = False
        VisibleForCustomization = False
        VisibleForEditForm = bTrue
      end
      object gridSTATUS_R: TcxGridDBColumn
        DataBinding.FieldName = 'STATUS_R'
        Visible = False
        VisibleForCustomization = False
        VisibleForEditForm = bFalse
      end
    end
    object grdLevel1: TcxGridLevel
      GridView = grid
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 663
    Width = 1286
    Height = 36
    Align = alBottom
    TabOrder = 3
    DesignSize = (
      1286
      36)
    object Label1: TLabel
      Left = 7
      Top = 9
      Width = 46
      Height = 16
      Caption = 'Iskanje:'
      Visible = False
    end
    object btnPZopomba: TSpeedButton
      Left = 483
      Top = 6
      Width = 100
      Height = 25
      Caption = 'PZ - opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnPZopombaClick
    end
    object fldSearch: TEdit
      Left = 59
      Top = 6
      Width = 130
      Height = 24
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 0
      Text = 'FLDSEARCH'
      Visible = False
    end
    object btnTiskaj: TBitBtn
      Left = 387
      Top = 6
      Width = 90
      Height = 25
      Caption = 'Tiskaj'
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      Spacing = 10
      TabOrder = 1
      OnClick = btnTiskajClick
    end
    object btnClose: TBitBtn
      Left = 1192
      Top = 5
      Width = 90
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Zapri'
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      Spacing = 10
      TabOrder = 2
      OnClick = btnCloseClick
    end
    object btnExcel2: TBitBtn
      Left = 291
      Top = 6
      Width = 90
      Height = 25
      Hint = 'Prenos podatkov o rezervacijah vkju'#269'no z opombami'
      Caption = 'Excel (+)'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      Spacing = 10
      TabOrder = 3
      OnClick = btnExcel2Click
    end
    object btnExcel1: TBitBtn
      Left = 195
      Top = 6
      Width = 90
      Height = 25
      Hint = 'Prenos podatkov o rezervacijah - brez opomb'
      Caption = 'Excel'
      ImageIndex = 153
      Images = frmStylesRcp.IkoneRcp
      ParentShowHint = False
      ShowHint = True
      Spacing = 10
      TabOrder = 4
      OnClick = btnExcel1Click
    end
  end
  object cpRezervacije: TCategoryPanelGroup
    Left = 0
    Top = 0
    Width = 1286
    Height = 234
    VertScrollBar.Tracking = True
    Align = alTop
    HeaderFont.Charset = DEFAULT_CHARSET
    HeaderFont.Color = clWindowText
    HeaderFont.Height = -13
    HeaderFont.Name = 'Tahoma'
    HeaderFont.Style = []
    TabOrder = 0
    object cpUrejanje: TCategoryPanel
      Top = 135
      Height = 90
      Caption = 'Urejanje'
      TabOrder = 0
      OnCollapse = cpUrejanjeCollapse
      object GridPanel1: TGridPanel
        Left = 0
        Top = 0
        Width = 1280
        Height = 64
        Align = alClient
        ColumnCollection = <
          item
            Value = 10.760519376940250000
          end
          item
            Value = 11.216733292662160000
          end
          item
            Value = 11.692273022993390000
          end
          item
            Value = 12.187954853070270000
          end
          item
            Value = 12.704645527996150000
          end
          item
            Value = 13.243246499214120000
          end
          item
            Value = 13.804688945961440000
          end
          item
            Value = 14.389938481162220000
          end>
        ControlCollection = <
          item
            Column = 0
            Control = LabelRezervacija
            Row = 0
          end
          item
            Column = 1
            Control = btnNovi
            Row = 0
          end
          item
            Column = 2
            Control = btnSpreminjanje
            Row = 0
          end
          item
            Column = 3
            Control = btnKopiranje
            Row = 0
          end
          item
            Column = 4
            Control = btnWordSeznam
            Row = 0
          end
          item
            Column = 6
            Control = btnSobe
            Row = 0
          end
          item
            Column = 7
            Control = btnBrisanje
            Row = 0
          end
          item
            Column = 0
            Control = LabelDolocila
            Row = 1
          end
          item
            Column = 1
            Control = btnNovoDolocilo
            Row = 1
          end
          item
            Column = 2
            Control = btnSpreminjanjeDolocila
            Row = 1
          end
          item
            Column = 3
            Control = btnStorno
            Row = 1
          end
          item
            Column = 4
            Control = btnWord
            Row = 1
          end
          item
            Column = 5
            Control = btnMail
            Row = 1
          end
          item
            Column = 6
            Control = cbUpostevajOpcijo
            Row = 1
          end
          item
            Column = 7
            Control = Label15
            Row = 1
          end
          item
            Column = 5
            Control = btnRCG
            Row = 0
          end>
        RowCollection = <
          item
            Value = 50.000000000000000000
          end
          item
            Value = 50.000000000000000000
          end
          item
            SizeStyle = ssAuto
          end>
        TabOrder = 0
        object LabelRezervacija: TLabel
          AlignWithMargins = True
          Left = 4
          Top = 11
          Width = 132
          Height = 18
          Margins.Top = 10
          Align = alClient
          Alignment = taCenter
          Caption = 'REZERVACIJA'
          ExplicitWidth = 78
          ExplicitHeight = 16
        end
        object btnNovi: TSpeedButton
          Left = 139
          Top = 1
          Width = 143
          Height = 31
          Align = alClient
          Caption = 'Nova'
          ImageIndex = 2
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnNoviClick
          ExplicitLeft = 90
          ExplicitTop = 4
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnSpreminjanje: TSpeedButton
          Left = 282
          Top = 1
          Width = 149
          Height = 31
          Align = alClient
          Caption = 'Vsebina'
          ImageIndex = 137
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnSpreminjanjeClick
          ExplicitLeft = 160
          ExplicitTop = 4
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnKopiranje: TSpeedButton
          Left = 431
          Top = 1
          Width = 156
          Height = 31
          Align = alClient
          Caption = 'Kopiraj'
          ImageIndex = 133
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = False
          OnClick = btnKopiranjeClick
          ExplicitLeft = 428
          ExplicitTop = 0
          ExplicitWidth = 188
        end
        object btnWordSeznam: TSpeedButton
          Left = 587
          Top = 1
          Width = 162
          Height = 31
          Align = alClient
          Caption = 'Seznam'
          ImageIndex = 44
          Images = frmStylesRcp.IkoneRcp
          OnClick = btnWordSeznamClick
          ExplicitLeft = 289
          ExplicitTop = -5
          ExplicitWidth = 78
          ExplicitHeight = 28
        end
        object btnSobe: TSpeedButton
          Left = 919
          Top = 1
          Width = 176
          Height = 31
          Hint = 'Razporedi rezervacije po sobah'
          Align = alClient
          Caption = 'Razporeditev sob'
          ImageIndex = 349
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          ParentShowHint = False
          ShowHint = True
          OnClick = btnSobeClick
          ExplicitLeft = 750
          ExplicitTop = -2
          ExplicitWidth = 175
        end
        object btnBrisanje: TSpeedButton
          Left = 1095
          Top = 1
          Width = 184
          Height = 31
          Align = alClient
          Caption = 'Brisanje'
          ImageIndex = 10
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnBrisanjeClick
          ExplicitTop = -2
        end
        object LabelDolocila: TLabel
          AlignWithMargins = True
          Left = 4
          Top = 42
          Width = 132
          Height = 18
          Margins.Top = 10
          Align = alClient
          Alignment = taCenter
          Caption = 'DOLO'#268'ILO'
          ExplicitWidth = 59
          ExplicitHeight = 16
        end
        object btnNovoDolocilo: TSpeedButton
          Left = 139
          Top = 32
          Width = 143
          Height = 31
          Align = alClient
          Caption = 'Nova'
          ImageIndex = 1
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnNovoDolociloClick
          ExplicitLeft = 90
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnSpreminjanjeDolocila: TSpeedButton
          Left = 282
          Top = 32
          Width = 149
          Height = 31
          Align = alClient
          Caption = 'Vsebina'
          ImageIndex = 137
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnSpreminjanjeDolocilaClick
          ExplicitLeft = 160
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnStorno: TSpeedButton
          Left = 431
          Top = 32
          Width = 156
          Height = 31
          Align = alClient
          Caption = 'Storno'
          ImageIndex = 364
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          OnClick = btnStornoClick
          ExplicitLeft = 234
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnWord: TBitBtn
          Left = 587
          Top = 32
          Width = 162
          Height = 31
          Align = alClient
          Caption = 'Word'
          ImageIndex = 143
          Images = frmStylesRcp.IkoneRcp
          TabOrder = 0
          OnClick = btnWordClick
        end
        object btnMail: TBitBtn
          Left = 749
          Top = 32
          Width = 170
          Height = 31
          Align = alClient
          Caption = 'E-mail'
          ImageIndex = 222
          Images = frmStylesRcp.IkoneRcp
          NumGlyphs = 2
          TabOrder = 1
          OnClick = btnMailClick
        end
        object cbUpostevajOpcijo: TCheckBox
          AlignWithMargins = True
          Left = 929
          Top = 35
          Width = 146
          Height = 25
          Margins.Left = 10
          Margins.Right = 20
          TabStop = False
          Align = alClient
          Alignment = taLeftJustify
          Caption = 'Opcija'
          TabOrder = 2
          Visible = False
          OnClick = cbUpostevajOpcijoClick
        end
        object Label15: TLabel
          Left = 1095
          Top = 32
          Width = 184
          Height = 31
          Align = alClient
          ExplicitWidth = 4
          ExplicitHeight = 16
        end
        object btnRCG: TSpeedButton
          Left = 749
          Top = 1
          Width = 170
          Height = 31
          Align = alClient
          Caption = 'RCG call center'
          ImageIndex = 399
          Images = frmStylesRcp.IkoneRcp
          OnClick = btnRCGClick
          ExplicitLeft = 758
          ExplicitTop = -2
        end
      end
    end
    object cpDodatenIzbor: TCategoryPanel
      Top = 105
      Height = 30
      Caption = 'Dodaten izbor'
      Collapsed = True
      TabOrder = 1
      OnCollapse = cpDodatenIzborCollapse
      OnExit = cpDodatenIzborExit
      OnExpand = cpDodatenIzborExpand
      object gpDodatenIzbor: TGridPanel
        Left = 0
        Top = 0
        Width = 1280
        Height = 0
        Margins.Left = 2
        Margins.Right = 0
        Align = alClient
        ColumnCollection = <
          item
            SizeStyle = ssAbsolute
            Value = 120.000000000000000000
          end
          item
            SizeStyle = ssAbsolute
            Value = 175.000000000000000000
          end
          item
            SizeStyle = ssAbsolute
            Value = 60.000000000000000000
          end
          item
            Value = 49.999999961334560000
          end
          item
            SizeStyle = ssAbsolute
            Value = 120.000000000000000000
          end
          item
            SizeStyle = ssAbsolute
            Value = 175.000000000000000000
          end
          item
            SizeStyle = ssAbsolute
            Value = 60.000000000000000000
          end
          item
            Value = 50.000000038665440000
          end>
        ControlCollection = <
          item
            Column = 1
            Control = rgTip_Gost
            Row = 0
          end
          item
            Column = 0
            Control = Label5
            Row = 0
          end
          item
            Column = 2
            Control = edTipG
            Row = 0
          end
          item
            Column = 3
            Control = NazivTipG
            Row = 0
          end
          item
            Column = 4
            Control = Label17
            Row = 0
          end
          item
            Column = 5
            Control = rgTip_Program
            Row = 0
          end
          item
            Column = 6
            Control = edTipP
            Row = 0
          end
          item
            Column = 7
            Control = NazivTipP
            Row = 0
          end
          item
            Column = 0
            Control = Label7
            Row = 1
          end
          item
            Column = 1
            Control = rgProdKanal
            Row = 1
          end
          item
            Column = 2
            Control = edProdKanal
            Row = 1
          end
          item
            Column = 3
            Control = NazivProdKanal
            Row = 1
          end
          item
            Column = 4
            Control = Label20
            Row = 2
          end
          item
            Column = 5
            Control = rgDrzava
            Row = 2
          end
          item
            Column = 6
            Control = edDrzava
            Row = 2
          end
          item
            Column = 7
            Control = NazivDrzava
            Row = 2
          end
          item
            Column = 0
            Control = Label29
            Row = 2
          end
          item
            Column = 1
            Control = rgRegija
            Row = 2
          end
          item
            Column = 2
            Control = edRegija
            Row = 2
          end
          item
            Column = 3
            Control = NazivRegija
            Row = 2
          end
          item
            Column = 4
            Control = Label19
            Row = 3
          end
          item
            Column = 5
            Control = rgSkupine
            Row = 3
          end
          item
            Column = 6
            Control = edKreditor
            Row = 3
          end
          item
            Column = 7
            Control = NazivKreditor
            Row = 3
          end
          item
            Column = 4
            Control = Label23
            Row = 4
          end
          item
            Column = 5
            Control = rgOseba
            Row = 4
          end
          item
            Column = 6
            Control = edOseba
            Row = 4
          end
          item
            Column = 7
            Control = NazivOseba
            Row = 4
          end
          item
            Column = 5
            Control = rgCenik
            Row = 1
          end
          item
            Column = 6
            Control = edCenik
            Row = 1
          end
          item
            Column = 7
            Control = NazivCenik
            Row = 1
          end
          item
            Column = 0
            Control = Label2
            Row = 4
          end
          item
            Column = 1
            Control = rgNosilec
            Row = 4
          end
          item
            Column = 2
            Control = edNosilec
            Row = 4
          end
          item
            Column = 3
            Control = NazivNosilec
            Row = 4
          end
          item
            Column = 4
            Control = Label25
            Row = 1
          end
          item
            Column = 0
            Control = Label3
            Row = 3
          end
          item
            Column = 1
            Control = rgPogodba
            Row = 3
          end
          item
            Column = 2
            Control = edPogodba
            Row = 3
          end
          item
            Column = 3
            Control = NazivPogodba
            Row = 3
          end
          item
            Column = 0
            Control = Label4
            Row = 5
          end
          item
            Column = 1
            Control = rgDStoritev
            Row = 5
          end
          item
            Column = 2
            Control = edDStoritev
            Row = 5
          end
          item
            Column = 3
            Control = NazivDStoritev
            Row = 5
          end>
        RowCollection = <
          item
            Value = 16.681392576483660000
          end
          item
            Value = 16.681195215065230000
          end
          item
            Value = 16.681316997903720000
          end
          item
            Value = 16.680248221071270000
          end
          item
            Value = 16.675977804219980000
          end
          item
            Value = 16.599869185256140000
          end>
        TabOrder = 0
        object rgTip_Gost: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 3
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Tip gosta')
          ParentFont = False
          TabOrder = 0
          OnClick = rgTip_GostClick
        end
        object Label5: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 7
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Tip gosta'
          ExplicitWidth = 53
          ExplicitHeight = 16
        end
        object edTipG: TEdit
          AlignWithMargins = True
          Left = 298
          Top = 3
          Width = 56
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 1
          Text = 'edTipG'
          OnKeyDown = edTipGKeyDown
          ExplicitHeight = 24
        end
        object NazivTipG: TEdit
          AlignWithMargins = True
          Left = 358
          Top = 3
          Width = 280
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 2
          Text = 'NazivTipG'
          ExplicitHeight = 24
        end
        object Label17: TLabel
          AlignWithMargins = True
          Left = 650
          Top = 7
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Tip programa'
          ExplicitWidth = 78
          ExplicitHeight = 16
        end
        object rgTip_Program: TRadioGroup
          AlignWithMargins = True
          Left = 762
          Top = 3
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Tip programa')
          ParentFont = False
          TabOrder = 3
          OnClick = rgTip_ProgramClick
        end
        object edTipP: TEdit
          AlignWithMargins = True
          Left = 937
          Top = 3
          Width = 56
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 4
          Text = 'edTipP'
          OnKeyDown = edTipPKeyDown
          ExplicitHeight = 24
        end
        object NazivTipP: TEdit
          AlignWithMargins = True
          Left = 997
          Top = 3
          Width = 280
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 5
          Text = 'NazivTipP'
          ExplicitHeight = 24
        end
        object Label7: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 7
          Width = 100
          Height = 16
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Prodajni kanal'
          ExplicitWidth = 81
        end
        object rgProdKanal: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 3
          Width = 171
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Prod. kanal')
          ParentFont = False
          TabOrder = 6
          OnClick = rgProdKanalClick
        end
        object edProdKanal: TEdit
          AlignWithMargins = True
          Left = 299
          Top = 4
          Width = 54
          Height = 24
          Align = alClient
          ReadOnly = True
          TabOrder = 7
          Text = 'edTipP'
          OnKeyDown = edProdKanalKeyDown
        end
        object NazivProdKanal: TEdit
          AlignWithMargins = True
          Left = 359
          Top = 4
          Width = 278
          Height = 24
          Align = alClient
          Enabled = False
          TabOrder = 8
          Text = 'NazivTipP'
        end
        object Label20: TLabel
          AlignWithMargins = True
          Left = 650
          Top = 6
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Dr'#382'ava'
          ExplicitWidth = 39
          ExplicitHeight = 16
        end
        object rgDrzava: TRadioGroup
          AlignWithMargins = True
          Left = 762
          Top = 2
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vse'
            'Dr'#382'ava')
          ParentFont = False
          TabOrder = 9
          OnClick = rgDrzavaClick
        end
        object edDrzava: TEdit
          AlignWithMargins = True
          Left = 937
          Top = 2
          Width = 56
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 10
          Text = 'edTipP'
          OnKeyDown = edDrzavaKeyDown
          ExplicitHeight = 24
        end
        object NazivDrzava: TEdit
          AlignWithMargins = True
          Left = 997
          Top = 2
          Width = 280
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 11
          Text = 'NazivTipP'
          ExplicitHeight = 24
        end
        object Label29: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 6
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Regija'
          ExplicitWidth = 36
          ExplicitHeight = 16
        end
        object rgRegija: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 2
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vse'
            'Regija')
          ParentFont = False
          TabOrder = 12
          OnClick = rgRegijaClick
        end
        object edRegija: TEdit
          AlignWithMargins = True
          Left = 299
          Top = 3
          Width = 54
          Height = 0
          Align = alClient
          ReadOnly = True
          TabOrder = 13
          Text = 'edTipP'
          OnKeyDown = edRegijaKeyDown
          ExplicitHeight = 24
        end
        object NazivRegija: TEdit
          AlignWithMargins = True
          Left = 359
          Top = 3
          Width = 278
          Height = 0
          Align = alClient
          Enabled = False
          TabOrder = 14
          Text = 'NazivTipP'
          ExplicitHeight = 24
        end
        object Label19: TLabel
          AlignWithMargins = True
          Left = 650
          Top = 6
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Skupina'
          ExplicitWidth = 45
          ExplicitHeight = 16
        end
        object rgSkupine: TRadioGroup
          AlignWithMargins = True
          Left = 762
          Top = 2
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vse'
            'Skupine')
          ParentFont = False
          TabOrder = 15
          OnClick = rgSkupineClick
        end
        object edKreditor: TEdit
          AlignWithMargins = True
          Left = 937
          Top = 2
          Width = 56
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 16
          Text = 'edKreditor'
          OnKeyDown = edKreditorKeyDown
          ExplicitHeight = 24
        end
        object NazivKreditor: TEdit
          AlignWithMargins = True
          Left = 997
          Top = 2
          Width = 280
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 17
          Text = 'NazivKreditor'
          ExplicitHeight = 24
        end
        object Label23: TLabel
          AlignWithMargins = True
          Left = 650
          Top = 6
          Width = 100
          Height = 16
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Vpisnik'
          ExplicitWidth = 40
        end
        object rgOseba: TRadioGroup
          AlignWithMargins = True
          Left = 762
          Top = 2
          Width = 171
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Vpisnik')
          ParentFont = False
          TabOrder = 18
          OnClick = rgOsebaClick
        end
        object edOseba: TEdit
          AlignWithMargins = True
          Left = 937
          Top = 2
          Width = 56
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 19
          Text = 'edOseba'
          OnKeyDown = edOsebaKeyDown
        end
        object NazivOseba: TEdit
          AlignWithMargins = True
          Left = 997
          Top = 2
          Width = 280
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 20
          Text = 'NazivOseba'
        end
        object rgCenik: TRadioGroup
          AlignWithMargins = True
          Left = 762
          Top = 3
          Width = 171
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Cenik')
          ParentFont = False
          TabOrder = 21
          OnClick = rgCenikClick
        end
        object edCenik: TEdit
          AlignWithMargins = True
          Left = 937
          Top = 3
          Width = 56
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 22
          Text = 'edCenik'
          OnKeyDown = edCenikKeyDown
        end
        object NazivCenik: TEdit
          AlignWithMargins = True
          Left = 997
          Top = 3
          Width = 280
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 23
          Text = 'NazivCenik'
        end
        object Label2: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 6
          Width = 100
          Height = 16
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Nosilec'
          ExplicitWidth = 40
        end
        object rgNosilec: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 2
          Width = 171
          Height = 24
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vsi'
            'Nosilec')
          ParentFont = False
          TabOrder = 24
          OnClick = rgNosilecClick
        end
        object edNosilec: TEdit
          AlignWithMargins = True
          Left = 299
          Top = 3
          Width = 54
          Height = 24
          Align = alClient
          ReadOnly = True
          TabOrder = 25
          Text = 'edNosilec'
          OnKeyDown = edNosilecKeyDown
        end
        object NazivNosilec: TEdit
          AlignWithMargins = True
          Left = 359
          Top = 3
          Width = 278
          Height = 24
          Align = alClient
          Enabled = False
          TabOrder = 26
          Text = 'NazivNosilec'
        end
        object Label25: TLabel
          AlignWithMargins = True
          Left = 650
          Top = 7
          Width = 100
          Height = 16
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Cenik'
          ExplicitWidth = 31
        end
        object Label3: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 6
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Pogodba'
          ExplicitWidth = 49
          ExplicitHeight = 16
        end
        object rgPogodba: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 2
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vse'
            'Pogodba')
          ParentFont = False
          TabOrder = 27
          OnClick = rgPogodbaClick
        end
        object edPogodba: TEdit
          AlignWithMargins = True
          Left = 299
          Top = 3
          Width = 54
          Height = 0
          Align = alClient
          ReadOnly = True
          TabOrder = 28
          Text = 'edTipP'
          OnKeyDown = edPogodbaKeyDown
          ExplicitHeight = 24
        end
        object NazivPogodba: TEdit
          AlignWithMargins = True
          Left = 359
          Top = 3
          Width = 278
          Height = 0
          Align = alClient
          Enabled = False
          TabOrder = 29
          Text = 'NazivTipP'
          ExplicitHeight = 24
        end
        object Label4: TLabel
          AlignWithMargins = True
          Left = 11
          Top = 5
          Width = 100
          Height = -8
          Margins.Left = 10
          Margins.Top = 6
          Margins.Right = 10
          Margins.Bottom = 2
          Align = alClient
          Caption = 'Dodatna storitev'
          ExplicitWidth = 93
          ExplicitHeight = 16
        end
        object rgDStoritev: TRadioGroup
          AlignWithMargins = True
          Left = 123
          Top = 1
          Width = 171
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Columns = 2
          DefaultHeaderFont = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -1
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          ItemIndex = 0
          Items.Strings = (
            'Vse'
            'Storitev')
          ParentFont = False
          TabOrder = 30
          OnClick = rgDStoritevClick
        end
        object edDStoritev: TEdit
          AlignWithMargins = True
          Left = 298
          Top = 1
          Width = 56
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          ReadOnly = True
          TabOrder = 31
          Text = 'edDStoritev'
          OnKeyDown = edDStoritevKeyDown
          ExplicitHeight = 24
        end
        object NazivDStoritev: TEdit
          AlignWithMargins = True
          Left = 358
          Top = 1
          Width = 280
          Height = 0
          Margins.Left = 2
          Margins.Top = 2
          Margins.Right = 2
          Margins.Bottom = 2
          Align = alClient
          Enabled = False
          TabOrder = 32
          Text = 'NazivDStoritev'
          ExplicitHeight = 24
        end
      end
    end
    object cpIzbor: TCategoryPanel
      Top = 0
      Height = 105
      Caption = 'Izbor'
      TabOrder = 2
      OnCollapse = cpIzborCollapse
      OnExit = cpIzborExit
      object gpIzborPogoji: TGridPanel
        Left = 0
        Top = 0
        Width = 1280
        Height = 79
        Align = alClient
        BorderStyle = bsSingle
        ColumnCollection = <
          item
            Value = 12.056969126063650000
          end
          item
            Value = 11.808961496402360000
          end
          item
            Value = 11.566055082987520000
          end
          item
            Value = 11.328144850306910000
          end
          item
            Value = 11.095128157189030000
          end
          item
            Value = 10.866904518766660000
          end
          item
            Value = 10.643375460679510000
          end
          item
            Value = 10.424444447342400000
          end
          item
            Value = 10.210016860261960000
          end>
        ControlCollection = <
          item
            Column = 8
            Control = cbDestinac
            Row = 2
          end
          item
            Column = 1
            Control = cbObrat
            Row = 0
          end
          item
            Column = 2
            Control = cbStatus
            Row = 0
          end
          item
            Column = 3
            Control = cbVsiObrati
            Row = 0
          end
          item
            Column = 4
            Control = cbVsi
            Row = 0
          end
          item
            Column = 5
            Control = cbPogodb
            Row = 0
          end
          item
            Column = 6
            Control = cbStorno
            Row = 0
          end
          item
            Column = 7
            Control = cbSamoStorno
            Row = 0
          end
          item
            Column = 2
            Control = btnF5
            Row = 1
          end
          item
            Column = 5
            Control = btnF13
            Row = 1
          end
          item
            Column = 0
            Control = btnF7
            Row = 1
          end
          item
            Column = 3
            Control = btnF8
            Row = 1
          end
          item
            Column = 4
            Control = btnF9
            Row = 1
          end
          item
            Column = 6
            Control = btnF10
            Row = 1
          end
          item
            Column = 7
            Control = btnF11
            Row = 1
          end
          item
            Column = 8
            Control = btnF12
            Row = 1
          end
          item
            Column = 0
            Control = edRezervacijaOd
            Row = 2
          end
          item
            Column = 1
            Control = edRezervacijaDo
            Row = 2
          end
          item
            Column = 2
            ColumnSpan = 2
            Control = edNaziv
            Row = 2
          end
          item
            Column = 4
            Control = edDatumOd
            Row = 2
          end
          item
            Column = 5
            Control = edDatumDo
            Row = 2
          end
          item
            Column = 1
            Control = btnF4
            Row = 1
          end
          item
            Column = 0
            Control = cbDestinacije
            Row = 0
          end>
        RowCollection = <
          item
            Value = 33.504923553084040000
          end
          item
            Value = 33.329647266838710000
          end
          item
            Value = 33.165429180077240000
          end>
        TabOrder = 0
        object cbDestinac: TComboBox
          Left = 1145
          Top = 50
          Width = 130
          Height = 24
          Hint = 'Destinacija'
          Align = alClient
          Style = csDropDownList
          DropDownCount = 10
          TabOrder = 0
          TabStop = False
          Visible = False
          OnChange = cbDestinacChange
        end
        object cbObrat: TComboBox
          Left = 155
          Top = 1
          Width = 150
          Height = 24
          Hint = 'Obrat'
          Align = alClient
          Style = csDropDownList
          DropDownCount = 45
          TabOrder = 1
          TabStop = False
        end
        object cbStatus: TComboBox
          Left = 305
          Top = 1
          Width = 147
          Height = 24
          Hint = 'Status rezervacije'
          Align = alClient
          Style = csDropDownList
          TabOrder = 2
          TabStop = False
          OnChange = cbStatusChange
          Items.Strings = (
            'Nepotrjena'
            'Potrjena'
            'Pogodbena'
            'Informativna'
            'Ponudba'
            'Napotnica'
            'Vse')
        end
        object cbVsiObrati: TCheckBox
          AlignWithMargins = True
          Left = 462
          Top = 4
          Width = 125
          Height = 18
          Margins.Left = 10
          Margins.Right = 10
          TabStop = False
          Align = alClient
          Caption = 'Vsi obrati'
          TabOrder = 3
        end
        object cbVsi: TCheckBox
          AlignWithMargins = True
          Left = 607
          Top = 4
          Width = 121
          Height = 18
          Margins.Left = 10
          Margins.Right = 10
          TabStop = False
          Align = alClient
          Caption = 'Potekle rezervacije'
          TabOrder = 4
        end
        object cbPogodb: TCheckBox
          AlignWithMargins = True
          Left = 748
          Top = 4
          Width = 119
          Height = 18
          Margins.Left = 10
          Margins.Right = 10
          TabStop = False
          Align = alClient
          Caption = 'Samo pogodbene'
          TabOrder = 5
        end
        object cbStorno: TCheckBox
          AlignWithMargins = True
          Left = 887
          Top = 4
          Width = 115
          Height = 18
          Margins.Left = 10
          Margins.Right = 10
          TabStop = False
          Align = alClient
          Caption = 'Stornirane'
          TabOrder = 6
          OnClick = cbStornoClick
        end
        object cbSamoStorno: TCheckBox
          AlignWithMargins = True
          Left = 1022
          Top = 4
          Width = 113
          Height = 18
          Margins.Left = 10
          Margins.Right = 10
          TabStop = False
          Align = alClient
          Caption = 'Samo stornirane'
          TabOrder = 7
          OnClick = cbSamoStornoClick
        end
        object btnF5: TSpeedButton
          Left = 305
          Top = 25
          Width = 147
          Height = 25
          Align = alClient
          Caption = 'F5 - Po ref. '#353'tevilki'
          OnClick = btnF5Click
          ExplicitLeft = 72
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF13: TSpeedButton
          Left = 738
          Top = 25
          Width = 139
          Height = 25
          Align = alClient
          Caption = 'F6 - Po obdobju'
          OnClick = btnF13Click
          ExplicitLeft = 238
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF7: TSpeedButton
          Left = 1
          Top = 25
          Width = 154
          Height = 25
          Align = alClient
          Caption = 'F7 - Po '#353'tevilki'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = btnF7Click
          ExplicitLeft = 404
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF8: TSpeedButton
          Left = 452
          Top = 25
          Width = 145
          Height = 25
          Align = alClient
          Caption = 'F8 - Po nazivu'
          OnClick = btnF8Click
          ExplicitLeft = 570
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF9: TSpeedButton
          Left = 597
          Top = 25
          Width = 141
          Height = 25
          Align = alClient
          Caption = 'F9 - Po prihodu'
          OnClick = btnF9Click
          ExplicitLeft = 736
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF10: TSpeedButton
          Left = 877
          Top = 25
          Width = 135
          Height = 25
          Align = alClient
          Caption = 'F10 - Po dat. opcije'
          OnClick = btnF10Click
          ExplicitLeft = 902
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF11: TSpeedButton
          Left = 1012
          Top = 25
          Width = 133
          Height = 25
          Align = alClient
          Caption = 'F11 - Po dat. vpisa'
          OnClick = btnF11Click
          ExplicitLeft = 1068
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object btnF12: TSpeedButton
          Left = 1145
          Top = 25
          Width = 130
          Height = 25
          Align = alClient
          Caption = 'F12 - Po dat. odh.'
          OnClick = btnF12Click
          ExplicitLeft = 1236
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object edRezervacijaOd: TMaskEdit
          Left = 1
          Top = 50
          Width = 154
          Height = 24
          Align = alClient
          TabOrder = 8
          Text = 'Rezervacija Od'
        end
        object edRezervacijaDo: TMaskEdit
          Left = 155
          Top = 50
          Width = 150
          Height = 24
          Align = alClient
          TabOrder = 9
          Text = 'Rezervacija Do'
        end
        object edNaziv: TEdit
          Left = 305
          Top = 50
          Width = 292
          Height = 24
          Align = alClient
          CharCase = ecUpperCase
          TabOrder = 10
          Text = 'NAZIV'
        end
        object edDatumOd: TwwDBDateTimePicker
          Left = 597
          Top = 50
          Width = 141
          Height = 24
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          Epoch = 1950
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowButton = True
          TabOrder = 11
          DisplayFormat = 'dd.mm.yyyy'
          OnExit = edDatumOdExit
          Align = alClient
        end
        object edDatumDo: TwwDBDateTimePicker
          Left = 738
          Top = 50
          Width = 139
          Height = 24
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          Epoch = 1950
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ShowButton = True
          TabOrder = 12
          DisplayFormat = 'dd.mm.yyyy'
          OnExit = edDatumDoExit
          Align = alClient
        end
        object btnF4: TSpeedButton
          Left = 155
          Top = 25
          Width = 150
          Height = 25
          Align = alClient
          Caption = 'F4 - Po RCG '#353'tevilki'
          OnClick = btnF4Click
          ExplicitLeft = 72
          ExplicitTop = 31
          ExplicitWidth = 23
          ExplicitHeight = 22
        end
        object cbDestinacije: TcxCheckComboBox
          Left = 1
          Top = 1
          Align = alClient
          ParentShowHint = False
          Properties.EmptySelectionText = 'Vse destinacije'
          Properties.EditValueFormat = cvfStatesString
          Properties.Items = <>
          Properties.OnCloseUp = cbDestinacijePropertiesCloseUp
          Properties.OnEditValueChanged = cbDestinacijePropertiesEditValueChanged
          ShowHint = True
          TabOrder = 13
          Width = 154
        end
      end
    end
  end
  object popWord: TPopupMenu
    Left = 712
    Top = 448
    object miObvestilo: TMenuItem
      Caption = 'Potrditev'
      Hint = 'Izpis obvestila o rezervaciji'
      OnClick = miObvestiloClick
    end
    object Obvestilorezervacija1: TMenuItem
      Caption = 'Potrditev - rezervacija'
      OnClick = Obvestilorezervacija1Click
    end
    object Obvestilodoloilo1: TMenuItem
      Caption = 'Potrditev - dolo'#269'ilo'
      OnClick = Obvestilodoloilo1Click
    end
    object Obvestilovsadoloila1: TMenuItem
      Caption = 'Potrditev - vsa dolo'#269'ila'
      OnClick = Obvestilovsadoloila1Click
    end
    object Ponudba1: TMenuItem
      Caption = 'Ponudba'
      OnClick = Ponudba1Click
    end
    object Storno1: TMenuItem
      Caption = 'Storno'
      OnClick = Storno1Click
    end
    object miOpozorilo: TMenuItem
      Caption = 'Ostalo'
      Hint = 'Izpis opozorila o nepla'#269'anju'
      OnClick = miOpozoriloClick
    end
    object Potrdilo1: TMenuItem
      Caption = 'Potrdilo'
      Hint = 'Izpis potrdila - blagajni'#353'ki prejemek'
      OnClick = Potrdilo1Click
    end
    object Obvestilooplailu1: TMenuItem
      Caption = 'Obvestilo o pla'#269'ilu'
      OnClick = Obvestilooplailu1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Polonica1: TMenuItem
      Caption = 'Polo'#382'nica'
      OnClick = Polonica1Click
    end
    object Polonicaakajoi1: TMenuItem
      Caption = 'Polo'#382'nica - '#269'akajo'#269'i'
      OnClick = Polonicaakajoi1Click
    end
  end
  object styleRepoRezervacije: TcxStyleRepository
    Left = 456
    Top = 464
    PixelsPerInch = 96
    object styleCRMRezervacije: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clGreen
    end
    object styleAkontacijaRezervacije: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clGreen
    end
    object styleStornoRezervacije: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clSilver
    end
    object styleStornoRezervacijeDOBRNA: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clRed
    end
    object styleStatusWX: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clSilver
    end
  end
end
