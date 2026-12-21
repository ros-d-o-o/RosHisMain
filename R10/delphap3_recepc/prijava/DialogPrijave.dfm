object dlgPrijave: TdlgPrijave
  Left = 261
  Top = 49
  Caption = '     PRIJAVE GOSTOV'
  ClientHeight = 858
  ClientWidth = 1021
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnPaint = FormPaint
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 1004
    Top = 32
    Width = 5
    Height = 771
    Align = alRight
    ExplicitLeft = 749
    ExplicitTop = 38
    ExplicitHeight = 755
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1021
    Height = 32
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 2
    object Label1: TLabel
      Left = 14
      Top = 7
      Width = 127
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = #352'tevilka prijave :'
      FocusControl = PRIJAVA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton1: TSpeedButton
      Left = 278
      Top = 3
      Width = 123
      Height = 26
      Hint = 'Izbira gost iz seznama pripravljenih klju'#269'ev'
      Caption = 'F3 - Klju'#269'i sob'
      ImageIndex = 401
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object lblF4: TSpeedButton
      Left = 410
      Top = 3
      Width = 120
      Height = 26
      Caption = 'F4 - podatki gosta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = lblF4Click
    end
    object lblF5: TSpeedButton
      Left = 530
      Top = 3
      Width = 120
      Height = 26
      Caption = 'F5 - vsebina gosta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = lblF5Click
    end
    object lblF7: TSpeedButton
      Left = 658
      Top = 3
      Width = 120
      Height = 26
      Caption = 'PZ opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      NumGlyphs = 2
      ParentFont = False
      OnClick = lblF7Click
    end
    object btn_ScanLista: TSpeedButton
      AlignWithMargins = True
      Left = 788
      Top = 3
      Width = 101
      Height = 28
      Margins.Left = 1
      Margins.Right = 1
      Caption = 'Seznam dok.'
      ImageIndex = 44
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      OnClick = btn_ScanListaClick
    end
    object btnAvtoScan: TSpeedButton
      Left = 889
      Top = 3
      Width = 103
      Height = 28
      Caption = 'Avtomatski scan'
      Images = frmStylesRcp.IkoneRcp
      OnClick = btnAvtoScanClick
    end
    object PRIJAVA_ID: TDBEdit
      Left = 150
      Top = 5
      Width = 103
      Height = 24
      DataField = 'PRIJAVA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 32
    Width = 1004
    Height = 771
    VertScrollBar.Position = 49
    Align = alClient
    TabOrder = 1
    object Panel7: TPanel
      Left = 0
      Top = 218
      Width = 983
      Height = 435
      Align = alTop
      BevelOuter = bvNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object pnlDatumi: TPanel
        Left = 0
        Top = 0
        Width = 983
        Height = 57
        Align = alTop
        TabOrder = 0
        ExplicitWidth = 586
        object prihodOd: TLabel
          Left = 16
          Top = 5
          Width = 50
          Height = 16
          Caption = 'Prihod :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 16
          Top = 28
          Width = 50
          Height = 16
          Caption = 'Odhod :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 118
          Top = 5
          Width = 46
          Height = 16
          Alignment = taRightJustify
          Caption = 'Datum :'
          FocusControl = DAT_PRI
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 118
          Top = 28
          Width = 46
          Height = 16
          Alignment = taRightJustify
          Caption = 'Datum :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object StDni: TLabel
          Left = 316
          Top = 4
          Width = 65
          Height = 16
          AutoSize = False
          Caption = #352't. dni'
        end
        object Label16: TLabel
          Left = 391
          Top = 5
          Width = 80
          Height = 16
          Caption = 'Prva storitev :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label17: TLabel
          Left = 376
          Top = 30
          Width = 94
          Height = 16
          Caption = 'Zadnja storitev :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 899
          Top = 5
          Width = 29
          Height = 16
          Caption = 'Ura :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object Label15: TLabel
          Left = 899
          Top = 30
          Width = 29
          Height = 16
          Caption = 'Ura :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object Label47: TLabel
          Left = 646
          Top = 5
          Width = 244
          Height = 16
          Alignment = taCenter
          AutoSize = False
          Caption = 'T e r m i n i    o b r o k o v'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object DAT_PRI: TDBEdit
          Left = 176
          Top = 3
          Width = 80
          Height = 24
          AutoSelect = False
          DataField = 'DAT_PRI'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          TabOrder = 0
          OnChange = DAT_PRIChange
          OnEnter = DAT_PRIEnter
          OnExit = DAT_PRIExit
        end
        object DAT_ODH: TDBEdit
          Left = 176
          Top = 30
          Width = 80
          Height = 24
          AutoSelect = False
          DataField = 'DAT_ODH'
          DataSource = dmPrijave.dsPrijave
          TabOrder = 1
          OnExit = DAT_ODHExit
        end
        object wwDBDateTimePicker1: TwwDBDateTimePicker
          Left = 270
          Top = 3
          Width = 40
          Height = 24
          TabStop = False
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          DataField = 'DAT_PRI'
          DataSource = dmPrijave.dsPrijave
          Epoch = 1950
          Enabled = False
          ReadOnly = True
          ShowButton = False
          TabOrder = 2
          DisplayFormat = 'ddd'
        end
        object wwDBDateTimePicker2: TwwDBDateTimePicker
          Left = 270
          Top = 30
          Width = 40
          Height = 24
          TabStop = False
          CalendarAttributes.Font.Charset = DEFAULT_CHARSET
          CalendarAttributes.Font.Color = clWindowText
          CalendarAttributes.Font.Height = -11
          CalendarAttributes.Font.Name = 'Tahoma'
          CalendarAttributes.Font.Style = []
          DataField = 'DAT_ODH'
          DataSource = dmPrijave.dsPrijave
          Epoch = 1950
          Enabled = False
          ReadOnly = True
          ShowButton = False
          TabOrder = 3
          DisplayFormat = 'ddd'
        end
        object edDni: TEdit
          Left = 316
          Top = 30
          Width = 38
          Height = 24
          TabStop = False
          Enabled = False
          ReadOnly = True
          TabOrder = 4
          Text = 'edDni'
        end
        object TIP_OBROK_P: TwwDBComboBox
          Left = 495
          Top = 3
          Width = 138
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'TIP_OBROK_P'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 4
          ItemHeight = 0
          Items.Strings = (
            'No'#269'itev'#9'N'
            'Zajtrk'#9'Z'
            'Kosilo'#9'K'
            'Ve'#269'erja'#9'V')
          Sorted = False
          TabOrder = 5
          UnboundDataType = wwDefault
        end
        object TIP_OBROK_O: TwwDBComboBox
          Left = 495
          Top = 30
          Width = 138
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'TIP_OBROK_O'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 4
          ItemHeight = 0
          Items.Strings = (
            'No'#269'itev'#9'N'
            'Zajtrk'#9'Z'
            'Kosilo'#9'K'
            'Ve'#269'erja'#9'V')
          Sorted = False
          TabOrder = 6
          UnboundDataType = wwDefault
        end
        object CAS_PRI: TEdit
          Left = 934
          Top = 0
          Width = 41
          Height = 24
          Enabled = False
          TabOrder = 7
          Text = 'CAS_PRI'
          Visible = False
        end
        object CAS_ODH: TwwDBEdit
          Left = 934
          Top = 27
          Width = 41
          Height = 24
          AutoSelect = False
          Enabled = False
          MaxLength = 10
          Picture.PictureMask = '{0#,1#,2{0,1,2,3}}:{0,1,2,3,4,5}#:00'
          TabOrder = 8
          UnboundDataType = wwDefault
          Visible = False
          WantReturns = False
          WordWrap = False
        end
        object wwDBComboBox1: TwwDBComboBox
          Left = 646
          Top = 27
          Width = 80
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'URA_Z'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 4
          ItemHeight = 0
          Items.Strings = (
            'Zajtrk 1'#9'1'
            'Zajtrk 2'#9'2'
            'Zajtrk 3'#9'3')
          Sorted = False
          TabOrder = 9
          UnboundDataType = wwDefault
          OnKeyDown = wwDBComboBox1KeyDown
        end
        object wwDBComboBox2: TwwDBComboBox
          Left = 728
          Top = 27
          Width = 80
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'URA_K'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 4
          ItemHeight = 0
          Items.Strings = (
            'Kosilo 1'#9'1'
            'Kosilo 2'#9'2'
            'Kosilo 3'#9'3')
          Sorted = False
          TabOrder = 10
          UnboundDataType = wwDefault
          OnKeyDown = wwDBComboBox2KeyDown
        end
        object wwDBComboBox3: TwwDBComboBox
          Left = 810
          Top = 27
          Width = 80
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'URA_V'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 4
          ItemHeight = 0
          Items.Strings = (
            'Ve'#269'erja 1'#9'1'
            'Ve'#269'erja 2'#9'2'
            'Ve'#269'erja 3'#9'3')
          Sorted = False
          TabOrder = 11
          UnboundDataType = wwDefault
          OnKeyDown = wwDBComboBox3KeyDown
        end
      end
      object pnlProstor: TPanel
        Left = 0
        Top = 57
        Width = 983
        Height = 60
        Align = alTop
        Color = 15330795
        ParentBackground = False
        TabOrder = 1
        ExplicitWidth = 586
        object Label23: TLabel
          Left = 13
          Top = 6
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Tip prostora :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label24: TLabel
          Left = 13
          Top = 33
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Prostor :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object LegaSobe: TLabel
          Left = 270
          Top = 33
          Width = 153
          Height = 16
          AutoSize = False
          Caption = 'LegaSobe'
        end
        object Label20: TLabel
          Left = 428
          Top = 33
          Width = 50
          Height = 16
          Caption = 'Zaseda :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label30: TLabel
          Left = 642
          Top = 33
          Width = 94
          Height = 16
          Caption = 'Koli'#269'ina paketa :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object TIP_PROSTOR_ID: TEdit
          Left = 176
          Top = 3
          Width = 80
          Height = 24
          TabOrder = 0
          Text = 'TIP_PROSTOR_ID'
          OnChange = TIP_PROSTOR_IDChange
          OnExit = TIP_PROSTOR_IDExit
          OnKeyDown = TIP_PROSTOR_IDKeyDown
        end
        object TIPPROSTORA: TEdit
          Left = 270
          Top = 3
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'TIPPROSTORA'
        end
        object PROSTOR_ID: TEdit
          Left = 176
          Top = 30
          Width = 80
          Height = 24
          TabOrder = 2
          Text = 'PROSTOR_ID'
          OnExit = PROSTOR_IDExit
          OnKeyDown = PROSTOR_IDKeyDown
        end
        object ALI_ZASEDA_LEZ: TwwDBComboBox
          Left = 493
          Top = 30
          Width = 138
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'ALI_ZASEDA_LEZ'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Sobo'#9'N'
            'Le'#382'i'#353#269'e'#9'D')
          Sorted = False
          TabOrder = 3
          UnboundDataType = wwDefault
        end
        object KOLICINA: TEdit
          Left = 742
          Top = 30
          Width = 26
          Height = 24
          Enabled = False
          TabOrder = 4
          Text = 'KOLICINA'
          Visible = False
        end
      end
      object pnlStoritve: TPanel
        Left = 0
        Top = 117
        Width = 983
        Height = 156
        Align = alTop
        TabOrder = 2
        object Label22: TLabel
          Left = 11
          Top = 8
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Valuta :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label34: TLabel
          Left = 441
          Top = 8
          Width = 40
          Height = 16
          Caption = 'Cenik :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label25: TLabel
          Left = 13
          Top = 38
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Storitev :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object ov1: TLabel
          Left = 726
          Top = 42
          Width = 20
          Height = 16
          Caption = 'SIT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label26: TLabel
          Left = 13
          Top = 68
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Dajatev 1 :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object ov2: TLabel
          Left = 728
          Top = 68
          Width = 20
          Height = 16
          Caption = 'SIT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object ov3: TLabel
          Left = 728
          Top = 98
          Width = 20
          Height = 16
          Caption = 'SIT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label28: TLabel
          Left = 13
          Top = 126
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Popust :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label21: TLabel
          Left = 702
          Top = 124
          Width = 16
          Height = 19
          Caption = '%'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 13
          Top = 98
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Dajatev 2 :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object ov4: TLabel
          Left = 802
          Top = 124
          Width = 20
          Height = 16
          Caption = 'SIT'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object VALUTA_ID: TEdit
          Left = 176
          Top = 5
          Width = 80
          Height = 24
          TabOrder = 0
          Text = 'VALUTA_ID'
          OnChange = VALUTA_IDChange
          OnExit = VALUTA_IDExit
          OnKeyDown = VALUTA_IDKeyDown
        end
        object VALUTA: TEdit
          Left = 270
          Top = 5
          Width = 165
          Height = 24
          Enabled = False
          TabOrder = 1
          Text = 'VALUTA'
        end
        object cbPogodbaID: TwwDBLookupCombo
          Left = 495
          Top = 5
          Width = 138
          Height = 24
          DropDownAlignment = taLeftJustify
          Selected.Strings = (
            'NAZIV'#9'20'#9'NAZIV'#9'F')
          LookupTable = sqlCeniki
          LookupField = 'NAZIV'
          Style = csDropDownList
          TabOrder = 2
          AutoDropDown = True
          ShowButton = True
          PreciseEditRegion = False
          AllowClearKey = False
          OnChange = cbPogodbaIDChange
          OnEnter = cbPogodbaIDEnter
          OnExit = cbPogodbaIDExit
        end
        object STORITEV_ID: TEdit
          Left = 176
          Top = 35
          Width = 80
          Height = 24
          TabOrder = 3
          Text = 'STORITEV_ID'
          OnChange = STORITEV_IDChange
          OnExit = STORITEV_IDExit
          OnKeyDown = STORITEV_IDKeyDown
        end
        object STORITEV: TEdit
          Left = 270
          Top = 35
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 4
          Text = 'STORITEV'
        end
        object CenaStoritve_B: TEdit
          Left = 646
          Top = 36
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 5
          Text = 'CenaStoritve_B'
        end
        object DAJATEV1_ID: TEdit
          Left = 176
          Top = 64
          Width = 80
          Height = 24
          TabOrder = 6
          Text = 'DAJATEV1_ID'
          OnChange = DAJATEV1_IDChange
          OnExit = DAJATEV1_IDExit
          OnKeyDown = DAJATEV1_IDKeyDown
        end
        object DAJATEV1: TEdit
          Left = 270
          Top = 64
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 7
          Text = 'DAJATEV1'
        end
        object CenaDajatve1: TEdit
          Left = 646
          Top = 64
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 8
          Text = 'CenaDajatve1'
        end
        object CenaDajatve2: TEdit
          Left = 646
          Top = 94
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 9
          Text = 'CenaDajatve2'
        end
        object DAJATEV2: TEdit
          Left = 270
          Top = 94
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 10
          Text = 'DAJATEV2'
        end
        object POPUST_ID: TEdit
          Left = 176
          Top = 124
          Width = 80
          Height = 24
          TabOrder = 13
          Text = 'POPUST_ID'
          OnChange = POPUST_IDChange
          OnExit = POPUST_IDExit
          OnKeyDown = POPUST_IDKeyDown
        end
        object POPUST: TEdit
          Left = 270
          Top = 124
          Width = 363
          Height = 24
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 14
          Text = 'POPUST'
        end
        object POPUST_ODS: TEdit
          Left = 646
          Top = 124
          Width = 50
          Height = 24
          Enabled = False
          TabOrder = 15
          Text = 'POPUST_ODS'
          OnChange = POPUST_ODSChange
          OnExit = POPUST_ODSExit
        end
        object ZnizanaCena_B: TEdit
          Left = 722
          Top = 124
          Width = 74
          Height = 24
          Enabled = False
          TabOrder = 16
          Text = 'ZnizanaCena_B'
          OnExit = ZnizanaCena_BExit
        end
        object DAJATEV2_ID: TEdit
          Left = 176
          Top = 94
          Width = 80
          Height = 24
          TabOrder = 12
          Text = 'DAJATEV2_ID'
          OnChange = DAJATEV2_IDChange
          OnExit = DAJATEV2_IDExit
          OnKeyDown = DAJATEV2_IDKeyDown
        end
        object cbPrijavnina: TComboBox
          Left = 192
          Top = 94
          Width = 64
          Height = 24
          TabOrder = 11
          Text = 'NE'
          Visible = False
          Items.Strings = (
            'NE'
            'DA')
        end
      end
      object pnlOstalo: TPanel
        Left = 0
        Top = 273
        Width = 983
        Height = 159
        Align = alTop
        Color = 15330795
        ParentBackground = False
        TabOrder = 3
        object Label33: TLabel
          Left = 13
          Top = 6
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Postre'#382'ba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label18: TLabel
          Left = 346
          Top = 6
          Width = 119
          Height = 16
          Caption = 'Sprememba cenika :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object Label29: TLabel
          Left = 13
          Top = 36
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Jezikovna skupina :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label32: TLabel
          Left = 13
          Top = 66
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label36: TLabel
          Left = 13
          Top = 96
          Width = 153
          Height = 18
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Garancija :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label38: TLabel
          Left = 13
          Top = 126
          Width = 153
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Prodajnik :'
          FocusControl = edProdajnik
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label37: TLabel
          Left = 376
          Top = 96
          Width = 69
          Height = 16
          Caption = 'Pripadnost :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lblReg: TLabel
          Left = 650
          Top = 66
          Width = 79
          Height = 16
          Caption = 'Reg. oznaka :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          Visible = False
        end
        object cbObroki: TComboBox
          Left = 176
          Top = 3
          Width = 80
          Height = 24
          TabOrder = 0
          Text = 'cbObroki'
          OnEnter = cbObrokiEnter
          OnExit = cbObrokiExit
          Items.Strings = (
            '-- --'
            'BB'
            'HB - K'
            'HB - V'
            'FB')
        end
        object cmbFiksnaCena: TwwDBComboBox
          Left = 493
          Top = 3
          Width = 138
          Height = 24
          ShowButton = True
          Style = csDropDownList
          MapList = True
          AllowClearKey = False
          DataField = 'FIKSNA_CENA'
          DataSource = dmPrijave.dsPrijave
          DropDownCount = 2
          ItemHeight = 0
          Items.Strings = (
            'Sprememba cene'#9'N'
            'Fiksna cena'#9'D')
          Sorted = False
          TabOrder = 1
          UnboundDataType = wwDefault
          Visible = False
        end
        object JEZIKOVNA_SKUPINA: TEdit
          Left = 176
          Top = 33
          Width = 80
          Height = 24
          TabOrder = 2
          Text = 'JEZIKOVNA_SKUPINA'
          OnChange = JEZIKOVNA_SKUPINAChange
          OnExit = JEZIKOVNA_SKUPINAExit
          OnKeyDown = JEZIKOVNA_SKUPINAKeyDown
        end
        object JEZIKOVNASKUPINA: TEdit
          Left = 270
          Top = 33
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 3
          Text = 'JEZIKOVNASKUPINA'
        end
        object DBEdit1: TDBEdit
          Left = 176
          Top = 63
          Width = 457
          Height = 24
          DataField = 'OPOMBA'
          DataSource = dmPrijave.dsPrijave
          TabOrder = 4
        end
        object DBLookupComboBox1: TDBLookupComboBox
          Left = 176
          Top = 93
          Width = 180
          Height = 24
          DataField = 'PLACILO_ID'
          DataSource = dmPrijave.dsPrijave
          KeyField = 'TIP_PLACILO_ID'
          ListField = 'TIP_PLACILO'
          ListSource = dmPrijave.dsDokument
          TabOrder = 5
          OnExit = DBLookupComboBox1Exit
        end
        object edProdajnik: TDBEdit
          Left = 176
          Top = 123
          Width = 74
          Height = 24
          DataField = 'NOSILEC_ID'
          DataSource = dmPrijave.dsPrijave
          TabOrder = 6
          OnChange = edProdajnikChange
          OnExit = edProdajnikExit
          OnKeyDown = edProdajnikKeyDown
        end
        object edNazivProdajnik: TEdit
          Left = 270
          Top = 123
          Width = 363
          Height = 24
          Enabled = False
          TabOrder = 7
          Text = 'edNazivProdajnik'
        end
        object DBEdit2: TDBEdit
          Left = 493
          Top = 93
          Width = 138
          Height = 24
          TabStop = False
          DataField = 'PRIPADNOST'
          DataSource = dmPrijave.dsPrijave
          TabOrder = 8
        end
        object edReg: TDBEdit
          Left = 736
          Top = 63
          Width = 120
          Height = 24
          DataField = 'REGTABLICA'
          DataSource = dmPrijave.dsPrijave
          TabOrder = 9
        end
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = -49
      Width = 983
      Height = 138
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Panel3: TPanel
        Left = 279
        Top = 0
        Width = 704
        Height = 138
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 0
        object Label3: TLabel
          Left = 3
          Top = 3
          Width = 113
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Priimek in ime :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 3
          Top = 29
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naslov :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 3
          Top = 49
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Kraj :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 3
          Top = 69
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Rojen :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = -1
          Top = 108
          Width = 113
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object podatki2: TEdit
          Left = 122
          Top = 29
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object podatki3: TEdit
          Left = 122
          Top = 49
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object podatki4: TEdit
          Left = 122
          Top = 69
          Width = 379
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object podatki5: TEdit
          Left = 122
          Top = 107
          Width = 457
          Height = 21
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
        object pnlIme: TPanel
          Left = 122
          Top = 3
          Width = 455
          Height = 24
          TabOrder = 0
          OnEnter = pnlImeEnter
          OnExit = pnlImeExit
          object podatki1: TEdit
            Left = 0
            Top = 0
            Width = 379
            Height = 21
            CharCase = ecUpperCase
            TabOrder = 2
            Text = 'PODATKI1'
            OnExit = podatki1Exit
            OnKeyDown = podatki1KeyDown
          end
          object Edit1: TEdit
            Left = 0
            Top = 0
            Width = 247
            Height = 24
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            Text = 'EDIT1'
            OnExit = Edit1Exit
            OnKeyDown = podatki1KeyDown
          end
          object Edit2: TEdit
            Left = 248
            Top = 0
            Width = 206
            Height = 24
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Text = 'EDIT2'
            OnExit = Edit2Exit
            OnKeyDown = podatki1KeyDown
          end
        end
        object pnlHitriGost: TPanel
          Left = 3
          Top = 29
          Width = 578
          Height = 78
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 5
          OnEnter = pnlHitriGostEnter
          OnExit = pnlHitriGostExit
          object Label43: TLabel
            Left = 60
            Top = 29
            Width = 55
            Height = 16
            Alignment = taRightJustify
            Caption = 'Dr'#382'ava :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label44: TLabel
            Left = 2
            Top = 4
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Spol gosta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label45: TLabel
            Left = 247
            Top = 4
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum rojstva :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label53: TLabel
            Left = 2
            Top = 55
            Width = 113
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dokument :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label46: TLabel
            Left = 463
            Top = 4
            Width = 64
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Starost :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Podatki6: TComboBox
            Left = 121
            Top = 0
            Width = 70
            Height = 24
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = Podatki6Exit
            OnKeyDown = Podatki6KeyDown
            Items.Strings = (
              'Mo'#353'ki'
              #381'enska')
          end
          object Podatki7: TMaskEdit
            Left = 370
            Top = 0
            Width = 84
            Height = 24
            AutoSelect = False
            EditMask = '!99/99/0000;1; '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            MaxLength = 10
            ParentFont = False
            TabOrder = 1
            Text = '  .  .    '
            OnExit = Podatki7Exit
            OnKeyDown = Podatki6KeyDown
          end
          object Podatki8: TEdit
            Left = 121
            Top = 26
            Width = 70
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = Podatki8Exit
            OnKeyDown = Podatki8KeyDown
          end
          object Podatki9: TEdit
            Left = 196
            Top = 26
            Width = 381
            Height = 24
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object Podatki10: TwwDBComboBox
            Left = 121
            Top = 52
            Width = 247
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DropDownCount = 4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 0
            Items.Strings = (
              'Osebna izkaznica'#9'OI'
              'Potni list'#9'PL'
              'Vozni'#353'ko dovoljenje'#9'VD'
              'Osebna izkaznica za tujce'#9'OT'
              'Propustnica'#9'PR'
              'Diplomatski potni list'#9'DP'
              'Otrok - brez dokumenta'#9'BD')
            ParentFont = False
            Sorted = False
            TabOrder = 5
            UnboundDataType = wwDefault
            OnExit = Podatki10Exit
            OnKeyDown = Podatki6KeyDown
          end
          object Podatki11: TEdit
            Left = 370
            Top = 52
            Width = 207
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            OnExit = Podatki11Exit
            OnKeyDown = Podatki6KeyDown
          end
          object Edit3: TEdit
            Left = 533
            Top = 0
            Width = 44
            Height = 24
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
            OnExit = Podatki11Exit
            OnKeyDown = Podatki6KeyDown
          end
        end
      end
      object Panel4: TPanel
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 273
        Height = 132
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 12
          Top = 3
          Width = 127
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = #352'tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_K_vr: TLabel
          Left = 148
          Top = 49
          Width = 18
          Height = 16
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbl_K: TLabel
          Left = 12
          Top = 49
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Stanje kapljic :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R: TLabel
          Left = 12
          Top = 29
          Width = 127
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'PZ status :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl_R_vr: TLabel
          Left = 148
          Top = 29
          Width = 18
          Height = 16
          Caption = '---'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 147
          Top = 3
          Width = 103
          Height = 24
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = GOST_IDChange
        end
      end
    end
    object Panel5: TPanel
      Left = 0
      Top = 89
      Width = 983
      Height = 103
      Align = alTop
      BevelOuter = bvNone
      Color = 15330795
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      object Label8: TLabel
        Left = 12
        Top = 6
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = #352'tevilka rezervacije :'
        FocusControl = REZERVACIJA_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 270
        Top = 6
        Width = 53
        Height = 16
        Caption = 'Dolo'#269'ilo :'
        FocusControl = POSTAVKA_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 12
        Top = 31
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Skupina :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 12
        Top = 56
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Tip gosta :'
        FocusControl = TIP_GOST_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label31: TLabel
        Left = 12
        Top = 80
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Tip programa :'
        FocusControl = TIP_PROGRAM_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label39: TLabel
        Left = 455
        Top = 6
        Width = 58
        Height = 16
        Caption = 'Pogodba :'
        FocusControl = DBEdit3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object REZERVACIJA_ID: TDBEdit
        Left = 176
        Top = 3
        Width = 80
        Height = 24
        DataField = 'REZERVACIJA_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnChange = REZERVACIJA_IDChange
        OnExit = REZERVACIJA_IDExit
        OnKeyDown = REZERVACIJA_IDKeyDown
      end
      object POSTAVKA_ID: TDBEdit
        Left = 348
        Top = 3
        Width = 74
        Height = 24
        DataField = 'POSTAVKA_ID'
        DataSource = dmPrijave.dsPrijave
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object SKUPINA_ID: TDBEdit
        Left = 176
        Top = 28
        Width = 80
        Height = 24
        DataField = 'SKUPINA_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnChange = SKUPINA_IDChange
        OnExit = SKUPINA_IDExit
        OnKeyDown = SKUPINA_IDKeyDown
      end
      object TIP_GOST_ID: TDBEdit
        Left = 176
        Top = 53
        Width = 80
        Height = 24
        DataField = 'TIP_GOST_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnChange = TIP_GOST_IDChange
        OnExit = TIP_GOST_IDExit
        OnKeyDown = TIP_GOST_IDKeyDown
      end
      object tip_gosta: TEdit
        Left = 270
        Top = 53
        Width = 363
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Text = 'tip_gosta'
      end
      object TIP_PROGRAM_ID: TDBEdit
        Left = 176
        Top = 78
        Width = 80
        Height = 24
        DataField = 'TIP_PROGRAM_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        OnChange = TIP_PROGRAM_IDChange
        OnExit = TIP_PROGRAM_IDExit
        OnKeyDown = TIP_PROGRAM_IDKeyDown
      end
      object tip_program: TEdit
        Left = 270
        Top = 78
        Width = 363
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        Text = 'tip_program'
      end
      object DBEdit3: TDBEdit
        Left = 519
        Top = 3
        Width = 114
        Height = 24
        DataField = 'POGODBA_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnExit = DBEdit3Exit
        OnKeyDown = DBEdit3KeyDown
      end
      object skupina: TEdit
        Left = 270
        Top = 28
        Width = 363
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Text = 'skupina'
      end
    end
    object Panel6: TPanel
      Left = 0
      Top = 192
      Width = 983
      Height = 26
      Align = alTop
      BevelOuter = bvNone
      Color = 15330795
      ParentBackground = False
      TabOrder = 2
      object Label35: TLabel
        Left = 13
        Top = 4
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prodajni kanal :'
        FocusControl = TIP_PK_ID
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object TIP_PK_ID: TDBEdit
        Left = 176
        Top = 0
        Width = 80
        Height = 24
        DataField = 'TIP_PK_ID'
        DataSource = dmPrijave.dsPrijave
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnChange = TIP_PK_IDChange
        OnExit = TIP_PK_IDExit
        OnKeyDown = TIP_PK_IDKeyDown
      end
      object tip_prodkanal: TEdit
        Left = 270
        Top = 0
        Width = 363
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'tip_prodkanal'
      end
    end
    object Panel8: TPanel
      Left = 0
      Top = 681
      Width = 983
      Height = 17
      Align = alTop
      BevelInner = bvRaised
      BevelOuter = bvNone
      TabOrder = 4
      object btnDS: TButton
        Left = 1
        Top = 1
        Width = 981
        Height = 17
        Align = alTop
        Caption = 'D O D A T N E    S T O R I T V E'
        TabOrder = 0
        TabStop = False
        OnClick = btnDSClick
      end
    end
    object pnlKK: TPanel
      Left = 0
      Top = 653
      Width = 983
      Height = 28
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 5
      OnEnter = pnlKKEnter
      OnExit = pnlKKExit
      object Label40: TLabel
        Left = 558
        Top = 4
        Width = 24
        Height = 16
        Caption = 'CVC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label41: TLabel
        Left = 404
        Top = 4
        Width = 59
        Height = 16
        Caption = 'Veljavnost'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object SpeedButton2: TSpeedButton
        Left = 646
        Top = 3
        Width = 22
        Height = 21
        Hint = 'Dodatni podatki dokumenta'
        ImageIndex = 28
        Images = frmStylesRcp.IkoneRcp
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = SpeedButton2Click
      end
      object Label42: TLabel
        Left = 12
        Top = 4
        Width = 153
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Kreditna kartica :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object DBEdit7: TcxDBTextEdit
        Left = 176
        Top = 3
        DataBinding.DataField = 'KK_1'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.PasswordChar = '*'
        TabOrder = 0
        OnExit = DBEdit7Exit
        OnKeyPress = DBEdit7KeyPress
        Width = 224
      end
      object DBEdit8: TcxDBTextEdit
        Left = 587
        Top = 3
        DataBinding.DataField = 'KK_2'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.MaxLength = 5
        Properties.PasswordChar = '*'
        TabOrder = 2
        OnKeyPress = DBEdit8KeyPress
        Width = 46
      end
      object DBEdit9: TcxDBTextEdit
        Left = 468
        Top = 3
        DataBinding.DataField = 'KK_VELJ'
        DataBinding.DataSource = dmPrijave.dsPrijave
        Properties.HideSelection = False
        Properties.PasswordChar = '*'
        TabOrder = 1
        OnKeyPress = DBEdit9KeyPress
        Width = 86
      end
    end
    object grdDodatne: TStringGrid
      Left = 0
      Top = 698
      Width = 983
      Height = 70
      Align = alTop
      ColCount = 16
      DefaultRowHeight = 20
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ScrollBars = ssVertical
      TabOrder = 6
      OnDblClick = grdDodatneDblClick
      OnKeyDown = grdDodatneKeyDown
      ColWidths = (
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64)
      RowHeights = (
        20
        20)
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 803
    Width = 1021
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    DesignSize = (
      1021
      36)
    object btnOpomba: TSpeedButton
      Left = 453
      Top = 6
      Width = 95
      Height = 25
      Caption = 'Opomba'
      ImageIndex = 123
      Images = frmStylesRcp.IkoneRcp
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
      OnClick = btnOpombaClick
    end
    object btnOk: TBitBtn
      Left = 849
      Top = 5
      Width = 77
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 4
      OnClick = btnOkClick
    end
    object btnOK_vpis: TBitBtn
      Left = 5
      Top = 6
      Width = 100
      Height = 25
      Caption = 'Vpis'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnOK_vpisClick
    end
    object btnOK_ohrani: TBitBtn
      Left = 111
      Top = 6
      Width = 100
      Height = 25
      Caption = 'Ohrani'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnOK_ohraniClick
    end
    object Button1: TBitBtn
      Left = 357
      Top = 6
      Width = 90
      Height = 25
      Caption = 'Nalepka'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 271
      Images = frmStylesRcp.IkoneRcp
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 3
      OnClick = Button1Click
    end
    object btnOK_vpis_prijavnica: TBitBtn
      Left = 217
      Top = 6
      Width = 130
      Height = 25
      Caption = 'Vpis + Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 2
      OnClick = btnOK_vpis_prijavnicaClick
    end
    object btnCancel: TBitBtn
      Left = 932
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 4
      Images = frmStylesRcp.IkoneRcp
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 5
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 839
    Width = 1021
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
    SimplePanel = True
    SizeGrip = False
  end
  object pnlOpombePrijava: TPanel
    Left = 1009
    Top = 32
    Width = 12
    Height = 771
    Align = alRight
    TabOrder = 4
  end
  object sqlPrijava: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select VRSTA_STORITVE,PRIJAVLJEN,STATUS,NAC_OBR_STORITEV,'
      '       DAT_ZAC,DAT_KON,OBLIKA_STORITVE,'
      '       CENA_SIT,CENA_VLT,VALUTA_ID,KOLICINA'
      'from PREMESTITEV'
      'where PRIJAVLJEN <> '#39'S'#39' and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 662
    Top = 168
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlPrijavaVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
    end
    object sqlPrijavaPRIJAVLJEN: TStringField
      FieldName = 'PRIJAVLJEN'
      Size = 1
    end
    object sqlPrijavaSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlPrijavaNAC_OBR_STORITEV: TFloatField
      FieldName = 'NAC_OBR_STORITEV'
    end
    object sqlPrijavaDAT_ZAC: TDateTimeField
      FieldName = 'DAT_ZAC'
    end
    object sqlPrijavaDAT_KON: TDateTimeField
      FieldName = 'DAT_KON'
    end
    object sqlPrijavaCENA_SIT: TFloatField
      FieldName = 'CENA_SIT'
    end
    object sqlPrijavaKOLICINA: TFloatField
      FieldName = 'KOLICINA'
    end
    object sqlPrijavaCENA_VLT: TFloatField
      FieldName = 'CENA_VLT'
    end
    object sqlPrijavaVALUTA_ID: TFloatField
      FieldName = 'VALUTA_ID'
    end
    object sqlPrijavaOBLIKA_STORITVE: TFloatField
      FieldName = 'OBLIKA_STORITVE'
    end
  end
  object sqlCeniki: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select NAZIV,CENIK_ID'
      'from VRSTA_CENIKA'
      'where VRSTA<=2'
      '  and REC_ZDR=1'
      '  and (CENIK_ID in (999999,999998,:MaxPogCen) OR'
      '       CENIK_ID in (select distinct POGODBA_ID from CENIK'
      '                     where CENIK.OBRAT_ID = :Obrat'
      '                       and CENIK.DAT_VELJ_OD <= :DatDo'
      '                       and CENIK.DAT_VELJ_DO >= :DatOd'
      '                       and CENIK.POGODBA_ID >= :MaxPogCen))'
      'order by NAZIV')
    Left = 738
    Top = 145
    ParamData = <
      item
        Name = 'MaxPogCen'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'Obrat'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatDo'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DatOd'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object sqlCenikiNAZIV: TStringField
      DisplayWidth = 20
      FieldName = 'NAZIV'
      Size = 30
    end
    object sqlCenikiCENIK_ID: TFloatField
      FieldName = 'CENIK_ID'
      Visible = False
    end
  end
  object popGost: TPopupMenu
    Left = 926
    Top = 160
    object miHotelska: TMenuItem
      Caption = 'Hotelska recepcija'
      OnClick = miHotelskaClick
    end
    object miIgralniska: TMenuItem
      Caption = 'Igralni'#353'ka recepcija'
      OnClick = miIgralniskaClick
    end
  end
  object TimerScan: TTimer
    Enabled = False
    Interval = 2000
    OnTimer = TimerScanTimer
    Left = 896
    Top = 52
  end
  object sqlCene_stor: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select C.POGODBA_ID, C.OBRAT_ID,'
      '       C.DAT_VELJ_OD D_OD, C.DAT_VELJ_DO+1 D_DO,'
      '       C.VRSTA_STORITVE, C.STORITEV_ID,'
      '       C.CENIK_AI,'
      '       CV.CENA'
      'from CENIK C'
      '     inner join CENIK_VR CV on CV.SES_CENIK_AI = C.CENIK_AI'
      '                           and CV.VALUTA_ID = :ValId'
      'where C.OBRAT_ID = :ObrId'
      '  and C.POGODBA_ID = :PogId'
      '  and C.DAT_VELJ_DO >= :D_od'
      '  and C.DAT_VELJ_OD <  :D_do'
      '  and C.VRSTA_STORITVE = :VS'
      '  and C.STORITEV_ID = :Sid'
      'order by C.DAT_VELJ_OD')
    Left = 804
    Top = 240
    ParamData = <
      item
        Name = 'VALID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OBRID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'POGID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'D_OD'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'D_DO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'VS'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object sqlCene_storPOGODBA_ID: TFloatField
      FieldName = 'POGODBA_ID'
      Origin = 'POGODBA_ID'
      Required = True
    end
    object sqlCene_storOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
      Origin = 'OBRAT_ID'
      Required = True
    end
    object sqlCene_storD_OD: TDateTimeField
      FieldName = 'D_OD'
      Origin = 'D_OD'
      Required = True
    end
    object sqlCene_storD_DO: TDateTimeField
      FieldName = 'D_DO'
      Origin = 'D_DO'
    end
    object sqlCene_storVRSTA_STORITVE: TFloatField
      FieldName = 'VRSTA_STORITVE'
      Origin = 'VRSTA_STORITVE'
      Required = True
    end
    object sqlCene_storSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
      Origin = 'STORITEV_ID'
      Required = True
    end
    object sqlCene_storCENIK_AI: TFloatField
      FieldName = 'CENIK_AI'
      Origin = 'CENIK_AI'
      Required = True
    end
    object sqlCene_storCENA: TFloatField
      FieldName = 'CENA'
      Origin = 'CENA'
    end
  end
end
