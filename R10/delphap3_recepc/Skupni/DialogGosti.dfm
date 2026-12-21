object dlgGosti: TdlgGosti
  Left = 480
  Top = 75
  Caption = 'Gosti'
  ClientHeight = 783
  ClientWidth = 805
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poDesigned
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 788
    Top = 36
    Width = 5
    Height = 690
    Align = alRight
    ExplicitLeft = 749
    ExplicitTop = 38
    ExplicitHeight = 755
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 36
    Width = 788
    Height = 690
    ActivePage = TabSheet2
    Align = alClient
    MultiLine = True
    Style = tsFlatButtons
    TabOrder = 2
    TabStop = False
    object TabSheet1: TTabSheet
      Caption = 'Gost'
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 780
        Height = 659
        HorzScrollBar.Tracking = True
        VertScrollBar.Position = 253
        Align = alClient
        BevelInner = bvNone
        BevelOuter = bvNone
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Panel2: TPanel
          Left = 0
          Top = -253
          Width = 763
          Height = 61
          Align = alTop
          TabOrder = 0
          OnExit = Panel2Exit
          ExplicitWidth = 767
          object Label23: TLabel
            Left = 63
            Top = 7
            Width = 51
            Height = 16
            Caption = 'Priimek:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label24: TLabel
            Left = 85
            Top = 34
            Width = 29
            Height = 16
            Caption = 'Ime:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBEdit6: TDBEdit
            Left = 120
            Top = 4
            Width = 382
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'PRIIMEK'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnExit = DBEdit6Exit
            OnKeyPress = DBEdit6KeyPress
          end
          object DBEdit7: TDBEdit
            Left = 120
            Top = 29
            Width = 382
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IME'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            OnExit = DBEdit7Exit
            OnKeyPress = DBEdit7KeyPress
          end
        end
        object pnlKK: TPanel
          Left = 0
          Top = 318
          Width = 763
          Height = 34
          Align = alTop
          BevelOuter = bvNone
          ParentBackground = False
          TabOrder = 6
          ExplicitWidth = 767
          object Label30: TLabel
            Left = 5
            Top = 9
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Kreditna kartica:'
            FocusControl = DBEdit11
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton1: TButton
            Left = 491
            Top = 5
            Width = 25
            Height = 24
            ImageAlignment = iaCenter
            ImageIndex = 28
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 1
            TabStop = False
            Visible = False
            OnClick = SpeedButton1Click
          end
          object DBEdit11: TcxDBTextEdit
            Left = 120
            Top = 5
            DataBinding.DataField = 'KREDIT_KARD'
            DataBinding.DataSource = dmGosti.dsGosti
            Properties.HideSelection = False
            Properties.PasswordChar = '*'
            TabOrder = 0
            OnEnter = DBEdit11Enter
            OnExit = DBEdit11Exit
            Width = 369
          end
        end
        object pnlSprememba: TPanel
          Left = 0
          Top = 628
          Width = 763
          Height = 32
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 11
          ExplicitWidth = 767
          object Label67: TLabel
            Left = 28
            Top = 10
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum spremembe:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object edOsebaSprem: TEdit
            Left = 307
            Top = 6
            Width = 229
            Height = 24
            TabStop = False
            Enabled = False
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit33: TDBEdit
            Left = 165
            Top = 6
            Width = 136
            Height = 24
            TabStop = False
            AutoSelect = False
            DataField = 'DATUM_SPREMEMBE'
            DataSource = dmGosti.dsGosti
            ReadOnly = True
            TabOrder = 1
            OnExit = wwDBDateTimePicker1Exit
          end
        end
        object pnlPartner: TPanel
          Left = 0
          Top = 540
          Width = 763
          Height = 30
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 10
          ExplicitWidth = 767
          object Label69: TLabel
            Left = 61
            Top = 4
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #268'lan DU:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object PartnerID: TDBEdit
            Left = 165
            Top = 0
            Width = 68
            Height = 24
            DataField = 'PARTNER_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnChange = PartnerIDChange
            OnExit = PartnerIDExit
            OnKeyDown = PartnerIDKeyDown
          end
          object PartnerNaziv: TEdit
            Left = 239
            Top = 0
            Width = 297
            Height = 24
            Enabled = False
            TabOrder = 1
          end
        end
        object pnlWRM: TPanel
          Left = 0
          Top = 506
          Width = 763
          Height = 34
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 9
          ExplicitWidth = 582
          object Label70: TLabel
            Left = -9
            Top = 6
            Width = 168
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'WRM (Wyndham rewards):'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object wwDBComboBox5: TwwDBComboBox
            Left = 165
            Top = 4
            Width = 68
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'WRM'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            ItemHeight = 0
            Items.Strings = (
              'Ne'#9'N'
              'Da'#9'D')
            Sorted = False
            TabOrder = 0
            UnboundDataType = wwDefault
            OnChange = wwDBComboBox5Change
          end
          object DBEdit36: TDBEdit
            Left = 239
            Top = 4
            Width = 144
            Height = 24
            DataField = 'CRM_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
          end
        end
        object Panel11: TPanel
          Left = 0
          Top = -192
          Width = 763
          Height = 41
          Align = alTop
          TabOrder = 1
          ExplicitWidth = 767
          object Label4: TLabel
            Left = 23
            Top = 9
            Width = 92
            Height = 16
            Caption = 'Priimek in ime:'
            FocusControl = NAZIV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object NAZIV: TDBEdit
            Left = 121
            Top = 6
            Width = 381
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NAZIV'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnEnter = NAZIVEnter
            OnExit = NAZIVExit
            OnKeyPress = NAZIVKeyPress
          end
          object DBEdit3: TDBEdit
            Left = 562
            Top = 6
            Width = 144
            Height = 24
            DataField = 'PRIPADNOST'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            Visible = False
          end
        end
        object GroupBox6: TGroupBox
          Left = 0
          Top = -151
          Width = 763
          Height = 131
          Align = alTop
          Caption = ' Osebni podatki in dokument   '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          ExplicitWidth = 582
          object Label5: TLabel
            Left = 14
            Top = 23
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Spol:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 270
            Top = 23
            Width = 70
            Height = 16
            Caption = 'Vrsta gosta:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 14
            Top = 50
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum rojstva:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 241
            Top = 48
            Width = 32
            Height = 16
            Caption = 'Kraj :'
            FocusControl = KRAJ_ROJSTVA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label29: TLabel
            Left = 14
            Top = 74
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'avljanstvo:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 14
            Top = 100
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dokument:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SPOL: TwwDBComboBox
            Left = 120
            Top = 20
            Width = 99
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'SPOL'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 0
            Items.Strings = (
              'Mo'#353'ki'#9'M'
              #381'enska'#9'Z')
            ParentFont = False
            Sorted = False
            TabOrder = 0
            UnboundDataType = wwDefault
            OnEnter = SPOLEnter
            OnExit = SPOLExit
            OnKeyPress = SPOLKeyPress
          end
          object TIP_GOST: TwwDBComboBox
            Left = 346
            Top = 20
            Width = 156
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'TIP_GOST'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 0
            Items.Strings = (
              'Doma'#269'i'#9'D'
              'Tuji'#9'T')
            ParentFont = False
            Sorted = False
            TabOrder = 1
            UnboundDataType = wwDefault
            OnEnter = TIP_GOSTEnter
            OnExit = TIP_GOSTExit
          end
          object DAT_ROJSTVA: TDBEdit
            Left = 120
            Top = 45
            Width = 99
            Height = 24
            AutoSelect = False
            DataField = 'DAT_ROJSTVA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = wwDBDateTimePicker1Exit
            OnKeyPress = DAT_ROJSTVAKeyPress
          end
          object KRAJ_ROJSTVA: TDBEdit
            Left = 276
            Top = 45
            Width = 226
            Height = 24
            CharCase = ecUpperCase
            DataField = 'KRAJ_ROJSTVA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = KRAJ_ROJSTVAExit
            OnKeyDown = KRAJ_ROJSTVAKeyDown
          end
          object DBEdit9: TDBEdit
            Left = 120
            Top = 70
            Width = 68
            Height = 24
            DataField = 'DRZAVLJAN_ID'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnChange = DBEdit9Change
            OnExit = DBEdit9Exit
            OnKeyDown = DBEdit9KeyDown
            OnKeyPress = DBEdit9KeyPress
          end
          object Edit1: TEdit
            Left = 194
            Top = 70
            Width = 308
            Height = 24
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            Text = 'DRZAVA'
          end
          object TIP_OS_DOK: TwwDBComboBox
            Left = 120
            Top = 96
            Width = 277
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'TIP_OS_DOK'
            DataSource = dmGosti.dsGosti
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
            TabOrder = 6
            UnboundDataType = wwDefault
            OnKeyPress = TIP_OS_DOKKeyPress
          end
          object ID_OS_DOK: TDBEdit
            Left = 403
            Top = 96
            Width = 99
            Height = 24
            CharCase = ecUpperCase
            DataField = 'ID_OS_DOK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
            OnExit = ID_OS_DOKExit
            OnKeyPress = ID_OS_DOKKeyPress
          end
        end
        object GroupBox7: TGroupBox
          Left = 0
          Top = -20
          Width = 763
          Height = 184
          Align = alTop
          Caption = ' Kontaktni podatki  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 3
          ExplicitWidth = 771
          object Label9: TLabel
            Left = 14
            Top = 21
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Naslov:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label10: TLabel
            Left = 14
            Top = 48
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Po'#353'ta:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label13: TLabel
            Left = 14
            Top = 74
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'ava:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label17: TLabel
            Left = 14
            Top = 126
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Titula:'
            FocusControl = TITULA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 504
            Top = 23
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Telefon:'
            FocusControl = DBEdit4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label72: TLabel
            Left = 504
            Top = 48
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'GSM:'
            FocusControl = DBEdit4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label65: TLabel
            Left = 504
            Top = 74
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Fax:'
            FocusControl = DBEdit30
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 73
            Top = 98
            Width = 41
            Height = 16
            Alignment = taRightJustify
            Caption = 'E-mail:'
            FocusControl = DBEdit5
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label32: TLabel
            Left = 14
            Top = 151
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Jezik. skupina:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object NAS_ULICA: TDBEdit
            Left = 120
            Top = 20
            Width = 382
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NAS_ULICA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnExit = NAS_ULICAExit
            OnKeyPress = NAS_ULICAKeyPress
          end
          object NAS_POSTA: TDBEdit
            Left = 120
            Top = 45
            Width = 68
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NAS_POSTA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = NAS_POSTAExit
            OnKeyDown = NAS_POSTAKeyDown
            OnKeyPress = NAS_POSTAKeyPress
          end
          object NAS_KRAJ: TDBEdit
            Left = 192
            Top = 45
            Width = 310
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NAS_KRAJ'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnExit = NAS_KRAJExit
            OnKeyDown = NAS_POSTAKeyDown
            OnKeyPress = NAS_KRAJKeyPress
          end
          object DRZAVA_ID: TDBEdit
            Left = 120
            Top = 70
            Width = 68
            Height = 24
            Color = clInfoBk
            DataField = 'DRZAVA_ID'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnChange = DRZAVA_IDChange
            OnEnter = DRZAVA_IDEnter
            OnExit = DRZAVA_IDExit
            OnKeyDown = DRZAVA_IDKeyDown
          end
          object DRZAVA: TEdit
            Left = 192
            Top = 70
            Width = 310
            Height = 24
            Color = clInfoBk
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            Text = 'DRZAVA'
          end
          object TITULA: TDBEdit
            Left = 120
            Top = 122
            Width = 225
            Height = 24
            Color = clInfoBk
            DataField = 'TITULA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 9
          end
          object DBEdit4: TDBEdit
            Left = 570
            Top = 20
            Width = 144
            Height = 24
            Color = clInfoBk
            DataField = 'TEL'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = DBEdit4Exit
          end
          object DBEdit34: TDBEdit
            Left = 570
            Top = 45
            Width = 144
            Height = 24
            Color = clInfoBk
            DataField = 'TEL_GSM'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            OnExit = DBEdit34Exit
          end
          object DBEdit30: TDBEdit
            Left = 570
            Top = 70
            Width = 144
            Height = 24
            Color = clInfoBk
            DataField = 'FAX'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
            OnExit = DBEdit30Exit
          end
          object DBEdit5: TDBEdit
            Left = 120
            Top = 96
            Width = 382
            Height = 24
            Color = clInfoBk
            DataField = 'EMAIL'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 8
            OnExit = DBEdit5Exit
          end
          object wwDBLookupCombo8: TwwDBLookupCombo
            Left = 120
            Top = 148
            Width = 225
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            DropDownAlignment = taLeftJustify
            Selected.Strings = (
              'NAZIV'#9'30'#9'NAZIV'#9'F')
            DataField = 'JEZIK_SK'
            DataSource = dmGosti.dsGosti
            LookupTable = dmGosti.tbl_JS
            LookupField = 'JEZIKOVNA_SKUPINA'
            Style = csDropDownList
            ParentFont = False
            TabOrder = 10
            AutoDropDown = False
            ShowButton = True
            PreciseEditRegion = False
            AllowClearKey = False
          end
        end
        object GroupBox8: TGroupBox
          Left = 0
          Top = 352
          Width = 763
          Height = 100
          Align = alTop
          Caption = ' Obve'#353#269'anja  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          object Label34: TLabel
            Left = 3
            Top = 47
            Width = 137
            Height = 16
            Alignment = taRightJustify
            Caption = 'Po'#353'iljanje sporo'#269'il prek:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 278
            Top = 23
            Width = 72
            Height = 16
            Caption = 'Tip obrazca:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label11: TLabel
            Left = 620
            Top = 23
            Width = 63
            Height = 16
            Caption = 'Zgodovina:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton6: TButton
            Left = 689
            Top = 20
            Width = 25
            Height = 25
            ImageAlignment = iaCenter
            ImageIndex = 212
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 7
            TabStop = False
            OnClick = SpeedButton6Click
          end
          object SPOROCILA1: TwwDBComboBox
            Left = 606
            Top = 64
            Width = 65
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            Color = clInfoBk
            DataField = 'SPOROCILA'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 0
            Items.Strings = (
              'Ne'#9'N'
              'Da'#9'D'
              '??'#9)
            ParentFont = False
            Sorted = False
            TabOrder = 3
            UnboundDataType = wwDefault
            Visible = False
            OnExit = SPOROCILA1Exit
          end
          object cbSporocila_prek1: TcxDBCheckListBox
            Left = 142
            Top = 46
            Width = 348
            Height = 20
            Columns = 4
            DataBinding.DataSource = dmGosti.dsGosti
            DataBinding.DataField = 'SPOROCILA_PREK'
            EditValueFormat = cvfStatesString
            Items = <
              item
                Text = 'Po'#353'ta'
              end
              item
                Text = 'E-mail'
              end
              item
                Text = 'Telefon'
              end
              item
                Text = 'SMS'
              end>
            ParentColor = False
            ParentFont = False
            Style.BorderStyle = cbs3D
            Style.Color = clWindow
            Style.Font.Charset = EASTEUROPE_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -13
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.HotTrack = True
            Style.TextColor = clWindowText
            Style.TransparentBorder = True
            Style.IsFontAssigned = True
            TabOrder = 4
            OnExit = cbSporocila_prek1Exit
          end
          object DBCheckBox2: TDBCheckBox
            Left = 33
            Top = 22
            Width = 126
            Height = 17
            Alignment = taLeftJustify
            Caption = 'Obrazec podpisan:'
            Color = clBtnFace
            DataField = 'SPREJET_OBRAZEC'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 0
            ValueChecked = 'D'
            ValueUnchecked = 'N'
            OnExit = DBCheckBox1Exit
          end
          object wwDBDateTimePicker3: TwwDBDateTimePicker
            Left = 165
            Top = 20
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'Tahoma'
            CalendarAttributes.Font.Style = []
            Color = clInfoBk
            DataField = 'DATUM_OBRAZEC'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = True
            TabOrder = 1
            DisplayFormat = 'DD.MM.YYYY'
          end
          object wwDBComboBox6: TwwDBComboBox
            Left = 356
            Top = 20
            Width = 134
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            Color = clInfoBk
            DataField = 'TIP_OBRAZEC'
            DataSource = dmGosti.dsGosti
            DropDownCount = 6
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 0
            Items.Strings = (
              'prijavni obrazec'#9'O'
              'nagradna igra'#9'N'
              'ankete'#9'A'
              'kratki obrazec P'#9'P'
              'zdravstvo'#9'Z'
              'pisna izjava'#9'I')
            ParentFont = False
            Sorted = False
            TabOrder = 2
            UnboundDataType = wwDefault
          end
          object wwDBDateTimePicker4: TwwDBDateTimePicker
            Left = 165
            Top = 68
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'Tahoma'
            CalendarAttributes.Font.Style = []
            Color = clInfoBk
            DataField = 'DATUM_PREKLIC'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = True
            TabOrder = 6
            DisplayFormat = 'DD.MM.YYYY'
          end
          object CheckBox1: TCheckBox
            Left = 29
            Top = 71
            Width = 130
            Height = 17
            Alignment = taLeftJustify
            Caption = 'Preklic obve'#353#269'anja:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnExit = CheckBox1Exit
          end
        end
        object GroupBox9: TGroupBox
          Left = 0
          Top = 164
          Width = 763
          Height = 154
          Align = alTop
          Caption = ' Ostali podatki  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          ExplicitWidth = 771
          object Label3: TLabel
            Left = 14
            Top = 26
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label71: TLabel
            Left = 302
            Top = 23
            Width = 95
            Height = 16
            Caption = 'Datum v'#269'lanitve:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label38: TLabel
            Left = 14
            Top = 50
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status odobril:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label28: TLabel
            Left = 14
            Top = 72
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Popust:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 477
            Top = 73
            Width = 12
            Height = 16
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label26: TLabel
            Left = 14
            Top = 98
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Opomba:'
            FocusControl = OPOMBA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 14
            Top = 124
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #352'tevilo bivanj:'
            FocusControl = DBEdit1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 293
            Top = 125
            Width = 39
            Height = 16
            Caption = 'EM'#352'O:'
            FocusControl = DBEdit2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label35: TLabel
            Left = 578
            Top = 22
            Width = 105
            Height = 16
            Caption = 'Dodatne ponudbe:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label31: TLabel
            Left = 459
            Top = 48
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Pomembnost :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton3: TButton
            Left = 491
            Top = 95
            Width = 25
            Height = 24
            ImageAlignment = iaCenter
            ImageIndex = 1
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 13
            TabStop = False
            Visible = False
            OnClick = SpeedButton3Click
          end
          object SpeedButton2: TButton
            Left = 689
            Top = 18
            Width = 25
            Height = 25
            ImageAlignment = iaCenter
            ImageIndex = 1
            Images = frmStylesRcp.IkoneRcp
            TabOrder = 12
            TabStop = False
            OnClick = SpeedButton2Click
          end
          object wwDBLookupCombo1: TwwDBLookupCombo
            Left = 120
            Top = 20
            Width = 146
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            DropDownAlignment = taLeftJustify
            Selected.Strings = (
              'NAZIV'#9'30'#9'NAZIV'#9'F')
            DataField = 'STALNOST'
            DataSource = dmGosti.dsGosti
            LookupTable = dmGosti.tblStatusGosta
            LookupField = 'STATUS_GOSTA_ID'
            Style = csDropDownList
            ParentFont = False
            TabOrder = 0
            AutoDropDown = False
            ShowButton = True
            PreciseEditRegion = False
            AllowClearKey = False
            OnExit = wwDBLookupCombo1Exit
          end
          object wwDBDateTimePicker2: TwwDBDateTimePicker
            Left = 403
            Top = 20
            Width = 86
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'Tahoma'
            CalendarAttributes.Font.Style = []
            DataField = 'DATUM_CLAN'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = True
            TabOrder = 1
            DisplayFormat = 'DD.MM.YYYY'
          end
          object Oseba_id: TDBEdit
            Left = 120
            Top = 45
            Width = 68
            Height = 24
            DataField = 'OSEBA_ID_STAT'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnChange = Oseba_idChange
            OnExit = Oseba_idExit
            OnKeyDown = Oseba_idKeyDown
          end
          object OsebaNaziv: TEdit
            Left = 192
            Top = 45
            Width = 297
            Height = 24
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            Text = 'OsebaNaziv'
          end
          object Popust_id: TDBEdit
            Left = 120
            Top = 70
            Width = 68
            Height = 24
            DataField = 'POPUST_ID'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            OnChange = Popust_idChange
            OnExit = Popust_idExit
            OnKeyDown = Popust_idKeyDown
          end
          object POPUST: TEdit
            Left = 192
            Top = 70
            Width = 230
            Height = 24
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            Text = 'POPUST'
          end
          object Odstotek: TDBEdit
            Left = 428
            Top = 70
            Width = 43
            Height = 24
            DataField = 'ODSTOTEK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
          end
          object OPOMBA: TDBEdit
            Left = 120
            Top = 95
            Width = 369
            Height = 24
            AutoSelect = False
            DataField = 'OPOMBA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 8
          end
          object DBEdit1: TDBEdit
            Left = 120
            Top = 120
            Width = 68
            Height = 24
            DataField = 'STEVILO_BIVANJ'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 9
          end
          object DBEdit2: TDBEdit
            Left = 338
            Top = 120
            Width = 151
            Height = 24
            DataField = 'EMSO'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 10
          end
          object edPromet: TEdit
            Left = 414
            Top = 120
            Width = 151
            Height = 24
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 11
            Text = 'edPromet'
          end
          object wwDBLookupCombo7: TwwDBLookupCombo
            Left = 562
            Top = 45
            Width = 146
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            DropDownAlignment = taLeftJustify
            Selected.Strings = (
              'NAZIV'#9'30'#9'NAZIV'#9'F')
            DataField = 'TIP_STALNOSTI_ID'
            DataSource = dmGosti.dsGosti
            LookupTable = dmGosti.sqlTipStalnosti
            LookupField = 'TIP_STALNOSTI_ID'
            Style = csDropDownList
            ParentFont = False
            TabOrder = 2
            AutoDropDown = False
            ShowButton = True
            PreciseEditRegion = False
            AllowClearKey = False
          end
        end
        object pnlOpom: TPanel
          Left = 0
          Top = 452
          Width = 763
          Height = 54
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 8
          ExplicitWidth = 582
          object Label25: TLabel
            Left = 28
            Top = 6
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Vstopno mesto:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 28
            Top = 30
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Veljavnost vizuma:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object DBEdit8: TDBEdit
            Left = 240
            Top = 2
            Width = 296
            Height = 24
            CharCase = ecUpperCase
            DataField = 'IZD_OS_DOK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = ID_OS_DOKExit
          end
          object VrstaVize: TwwDBComboBox
            Left = 165
            Top = 28
            Width = 171
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'POKLIC_ID'
            DataSource = dmGosti.dsGosti
            DropDownCount = 4
            ItemHeight = 0
            Items.Strings = (
              'Putna viza'#9'PV'
              'Tranzitna viza'#9'TV'
              'Zrakoplovno-tranzitna'#9'ZT'
              'Grupna viza'#9'GV'
              'Diplomatska viza'#9'DV'
              'Slu'#382'bena viza'#9'SV')
            Sorted = False
            TabOrder = 2
            UnboundDataType = wwDefault
          end
          object StVize: TDBEdit
            Left = 339
            Top = 28
            Width = 99
            Height = 24
            CharCase = ecUpperCase
            DataField = 'PODJETJE'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnExit = ID_OS_DOKExit
          end
          object Veljavnost: TwwDBDateTimePicker
            Left = 439
            Top = 28
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'Tahoma'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_VELJ_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 4
            DisplayFormat = 'DD.MM.YYYY'
            OnExit = VeljavnostExit
          end
          object DBEdit10: TDBEdit
            Left = 165
            Top = 2
            Width = 68
            Height = 24
            DataField = 'DEJAVNOST_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnChange = DBEdit10Change
            OnExit = DBEdit10Exit
            OnKeyDown = DBEdit10KeyDown
          end
        end
        object pnlOpomba: TPanel
          Left = 508
          Top = -246
          Width = 211
          Height = 113
          BevelOuter = bvNone
          BorderStyle = bsSingle
          TabOrder = 5
          Visible = False
          object Memo1: TMemo
            Left = 0
            Top = 23
            Width = 207
            Height = 86
            Align = alClient
            BevelInner = bvNone
            BevelOuter = bvNone
            MaxLength = 1255
            ScrollBars = ssVertical
            TabOrder = 0
            OnEnter = Memo1Enter
            OnExit = Memo1Exit
          end
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 207
            Height = 23
            Align = alTop
            BevelOuter = bvNone
            Caption = 'Opomba'
            Color = 12477460
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clHighlightText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentBackground = False
            ParentFont = False
            TabOrder = 1
          end
        end
        object GroupBox10: TGroupBox
          Left = 0
          Top = 570
          Width = 763
          Height = 58
          Align = alTop
          Caption = ' Deaktivacija '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 12
          TabStop = True
          ExplicitWidth = 771
          object DBCheckBox3: TDBCheckBox
            Left = 69
            Top = 24
            Width = 90
            Height = 17
            TabStop = False
            Alignment = taLeftJustify
            Caption = 'Deaktivacija:'
            Color = clBtnFace
            DataField = 'DEAKTIVACIJA'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 0
            ValueChecked = '1'
            ValueUnchecked = '0'
            OnClick = DBCheckBox3Click
          end
          object wwDBDateTimePicker5: TwwDBDateTimePicker
            Left = 165
            Top = 20
            Width = 104
            Height = 24
            TabStop = False
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            Color = clInfoBk
            DataField = 'DATUM_DEAKTIVACIJE'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowButton = True
            TabOrder = 1
            DisplayFormat = 'DD.MM.YYYY'
          end
          object DBEdit37: TDBEdit
            Left = 275
            Top = 20
            Width = 261
            Height = 24
            TabStop = False
            AutoSelect = False
            DataField = 'OPIS_DEAKTIVACIJE'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Gost'
      object ScrollBox2: TScrollBox
        Left = 0
        Top = 0
        Width = 780
        Height = 659
        HorzScrollBar.Tracking = True
        Align = alClient
        BevelInner = bvNone
        BevelOuter = bvNone
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Panel5: TPanel
          Left = 0
          Top = 39
          Width = 780
          Height = 58
          Align = alTop
          TabOrder = 0
          OnEnter = NAZIVEnter
          OnExit = edPriimekImeExit
          object Label39: TLabel
            Left = 53
            Top = 6
            Width = 51
            Height = 16
            Caption = 'Priimek:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label40: TLabel
            Left = 75
            Top = 32
            Width = 29
            Height = 16
            Caption = 'Ime:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBEdit12: TDBEdit
            Left = 110
            Top = 3
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'PRIIMEK'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnExit = DBEdit12Exit
            OnKeyPress = DBEdit12KeyPress
          end
          object DBEdit13: TDBEdit
            Left = 110
            Top = 29
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IME'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            OnExit = DBEdit13Exit
            OnKeyPress = DBEdit13KeyPress
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 780
          Height = 39
          Align = alTop
          TabOrder = 1
          object Label41: TLabel
            Left = 12
            Top = 13
            Width = 92
            Height = 16
            Caption = 'Priimek in ime:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edPriimekIme: TDBEdit
            Left = 110
            Top = 9
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'NAZIV'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnEnter = NAZIVEnter
            OnExit = edPriimekImeExit
            OnKeyPress = edPriimekImeKeyPress
          end
        end
        object Panel7: TPanel
          Left = 0
          Top = 151
          Width = 780
          Height = 508
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 3
          object GroupBox1: TGroupBox
            Left = 0
            Top = 161
            Width = 780
            Height = 155
            Align = alTop
            Caption = ' Kontaktni podatki '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label46: TLabel
              Left = 6
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Naslov:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label47: TLabel
              Left = 6
              Top = 73
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Po'#353'ta:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label48: TLabel
              Left = 6
              Top = 48
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dr'#382'ava:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label49: TLabel
              Left = 6
              Top = 122
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Titula:'
              FocusControl = DBEdit21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label50: TLabel
              Left = 485
              Top = 48
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'GSM:'
              FocusControl = DBEdit22
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label51: TLabel
              Left = 6
              Top = 98
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'E-mail:'
              FocusControl = DBEdit23
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label52: TLabel
              Left = 484
              Top = 23
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Telefon:'
              FocusControl = DBEdit24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label73: TLabel
              Left = 484
              Top = 73
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Fax:'
              FocusControl = DBEdit35
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object DBEdit17: TDBEdit
              Left = 110
              Top = 20
              Width = 369
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_ULICA'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              OnExit = DBEdit17Exit
              OnKeyPress = DBEdit17KeyPress
            end
            object DBEdit18: TDBEdit
              Left = 110
              Top = 70
              Width = 70
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_POSTA'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              OnExit = NAS_POSTAExit
              OnKeyDown = NAS_POSTAKeyDown
              OnKeyPress = DBEdit18KeyPress
            end
            object DBEdit19: TDBEdit
              Left = 183
              Top = 70
              Width = 296
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_KRAJ'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              OnExit = NAS_KRAJExit
              OnKeyPress = DBEdit19KeyPress
            end
            object DBEdit20: TDBEdit
              Left = 110
              Top = 45
              Width = 70
              Height = 24
              Color = clInfoBk
              DataField = 'DRZAVA_ID'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnChange = DRZAVA_IDChange
              OnEnter = DRZAVA_IDEnter
              OnExit = DBEdit20Exit
              OnKeyDown = DRZAVA_IDKeyDown
            end
            object Edit3: TEdit
              Left = 183
              Top = 45
              Width = 296
              Height = 24
              Color = clInfoBk
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              Text = 'DRZAVA'
            end
            object DBEdit21: TDBEdit
              Left = 110
              Top = 120
              Width = 369
              Height = 24
              Color = clInfoBk
              DataField = 'TITULA'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
            end
            object DBEdit22: TDBEdit
              Left = 546
              Top = 20
              Width = 179
              Height = 24
              Color = clInfoBk
              DataField = 'TEL'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
              OnExit = DBEdit22Exit
            end
            object DBEdit23: TDBEdit
              Left = 110
              Top = 95
              Width = 369
              Height = 24
              Color = clInfoBk
              DataField = 'EMAIL'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
              OnExit = DBEdit23Exit
            end
            object DBEdit24: TDBEdit
              Left = 546
              Top = 45
              Width = 179
              Height = 24
              Color = clInfoBk
              DataField = 'TEL_GSM'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 8
              OnExit = DBEdit24Exit
            end
            object DBEdit35: TDBEdit
              Left = 546
              Top = 70
              Width = 179
              Height = 24
              Color = clInfoBk
              DataField = 'FAX'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 9
              OnExit = DBEdit35Exit
            end
          end
          object GroupBox2: TGroupBox
            Left = 0
            Top = 54
            Width = 780
            Height = 107
            Align = alTop
            Caption = ' Ajpes '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            ExplicitWidth = 599
            object Label42: TLabel
              Left = 6
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Spol gosta:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label43: TLabel
              Left = 194
              Top = 23
              Width = 88
              Height = 16
              AutoSize = False
              Caption = 'Datum rojstva:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label44: TLabel
              Left = 404
              Top = 23
              Width = 71
              Height = 16
              Caption = 'Kraj rojstva:'
              FocusControl = DBEdit15
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label45: TLabel
              Left = 6
              Top = 49
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dr'#382'ava dokum:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label53: TLabel
              Left = 6
              Top = 75
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dokument:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 501
              Top = 74
              Width = 39
              Height = 16
              Alignment = taRightJustify
              Caption = 'EM'#352'O:'
              FocusControl = DBEdit38
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object wwDBComboBox2: TwwDBComboBox
              Left = 110
              Top = 20
              Width = 70
              Height = 24
              ShowButton = True
              Style = csDropDownList
              MapList = True
              AllowClearKey = False
              DataField = 'SPOL'
              DataSource = dmGosti.dsGosti
              DropDownCount = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 0
              Items.Strings = (
                'Mo'#353'ki'#9'M'
                #381'enska'#9'Z')
              ParentFont = False
              Sorted = False
              TabOrder = 0
              UnboundDataType = wwDefault
              OnEnter = SPOLEnter
              OnExit = SPOLExit
              OnKeyPress = wwDBComboBox2KeyPress
            end
            object DBEdit14: TDBEdit
              Left = 288
              Top = 20
              Width = 97
              Height = 24
              AutoSelect = False
              DataField = 'DAT_ROJSTVA'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnExit = wwDBDateTimePicker1Exit
              OnKeyPress = DBEdit14KeyPress
            end
            object DBEdit15: TDBEdit
              Left = 480
              Top = 20
              Width = 245
              Height = 24
              CharCase = ecUpperCase
              DataField = 'KRAJ_ROJSTVA'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              OnExit = DBEdit15Exit
            end
            object DBEdit16: TDBEdit
              Left = 110
              Top = 45
              Width = 70
              Height = 24
              DataField = 'DRZAVLJAN_ID'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              OnChange = DBEdit9Change
              OnExit = DBEdit16Exit
              OnKeyDown = DBEdit9KeyDown
              OnKeyPress = DBEdit16KeyPress
            end
            object Edit2: TEdit
              Left = 183
              Top = 45
              Width = 296
              Height = 24
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              Text = 'DRZAVA'
            end
            object wwDBComboBox3: TwwDBComboBox
              Left = 110
              Top = 71
              Width = 237
              Height = 24
              ShowButton = True
              Style = csDropDownList
              MapList = True
              AllowClearKey = False
              DataField = 'TIP_OS_DOK'
              DataSource = dmGosti.dsGosti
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
              OnKeyPress = wwDBComboBox3KeyPress
            end
            object DBEdit25: TDBEdit
              Left = 349
              Top = 71
              Width = 130
              Height = 24
              CharCase = ecUpperCase
              DataField = 'ID_OS_DOK'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 6
              OnExit = DBEdit25Exit
              OnKeyPress = DBEdit25KeyPress
            end
            object DBEdit38: TDBEdit
              Left = 546
              Top = 71
              Width = 179
              Height = 24
              DataField = 'EMSO'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 7
            end
          end
          object GroupBox3: TGroupBox
            Left = 0
            Top = 316
            Width = 521
            Height = 192
            Align = alLeft
            Caption = ' Ostalo '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            DesignSize = (
              521
              192)
            object Label54: TLabel
              Left = 6
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Kreditna kartica:'
              FocusControl = DBEdit26
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label55: TLabel
              Left = 6
              Top = 73
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Popust:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label56: TLabel
              Left = 460
              Top = 71
              Width = 15
              Height = 18
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label57: TLabel
              Left = 6
              Top = 48
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'VIP status:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label61: TLabel
              Left = 6
              Top = 98
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Opomba:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label74: TLabel
              Left = 258
              Top = 48
              Width = 74
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Zvestoba :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label58: TLabel
              Left = 229
              Top = 127
              Width = 103
              Height = 16
              Caption = 'Po'#353'iljanje sporo'#269'il'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label59: TLabel
              Left = 6
              Top = 155
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Jezik. skupina:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label62: TLabel
              Left = 310
              Top = 155
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = #352'tevilo bivanj:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object SpeedButton4: TButton
              Left = 485
              Top = 20
              Width = 25
              Height = 25
              ImageAlignment = iaCenter
              ImageIndex = 28
              Images = frmStylesRcp.IkoneRcp
              TabOrder = 7
              TabStop = False
              Visible = False
              OnClick = SpeedButton4Click
            end
            object DBEdit26: TcxDBTextEdit
              Left = 110
              Top = 20
              DataBinding.DataField = 'KREDIT_KARD'
              DataBinding.DataSource = dmGosti.dsGosti
              ParentFont = False
              Properties.PasswordChar = '*'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              OnEnter = DBEdit26Enter
              OnExit = DBEdit26Exit
              Width = 369
            end
            object DBEdit27: TDBEdit
              Left = 110
              Top = 70
              Width = 70
              Height = 24
              DataField = 'POPUST_ID'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 3
              OnChange = Popust_idChange
              OnExit = DBEdit27Exit
              OnKeyDown = Popust_idKeyDown
            end
            object Edit4: TEdit
              Left = 183
              Top = 70
              Width = 230
              Height = 24
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 4
              Text = 'POPUST'
            end
            object DBEdit28: TDBEdit
              Left = 416
              Top = 70
              Width = 38
              Height = 24
              DataField = 'ODSTOTEK'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
            end
            object wwDBLookupCombo2: TwwDBLookupCombo
              Left = 110
              Top = 45
              Width = 146
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'STALNOST'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.tblStatusGosta
              LookupField = 'STATUS_GOSTA_ID'
              Style = csDropDownList
              ParentFont = False
              TabOrder = 1
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
            object Memo2: TMemo
              Left = 110
              Top = 95
              Width = 370
              Height = 20
              TabStop = False
              Anchors = [akLeft, akTop, akRight, akBottom]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              Lines.Strings = (
                'Memo2')
              MaxLength = 1250
              ParentFont = False
              TabOrder = 6
              OnExit = Memo2Exit
            end
            object wwDBLookupCombo4: TwwDBLookupCombo
              Left = 335
              Top = 45
              Width = 144
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'TIP_STALNOSTI_ID'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.sqlTipStalnosti
              LookupField = 'TIP_STALNOSTI_ID'
              Style = csDropDownList
              ParentFont = False
              TabOrder = 2
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
            object DBCheckBox1: TDBCheckBox
              Left = 6
              Top = 128
              Width = 117
              Height = 17
              Alignment = taLeftJustify
              Caption = 'Obrazec podpisan'
              DataField = 'SPREJET_OBRAZEC'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 8
              ValueChecked = 'D'
              ValueUnchecked = 'N'
              OnExit = DBCheckBox1Exit
            end
            object wwDBDateTimePicker1: TwwDBDateTimePicker
              Left = 129
              Top = 124
              Width = 95
              Height = 24
              CalendarAttributes.Font.Charset = DEFAULT_CHARSET
              CalendarAttributes.Font.Color = clWindowText
              CalendarAttributes.Font.Height = -11
              CalendarAttributes.Font.Name = 'Tahoma'
              CalendarAttributes.Font.Style = []
              DataField = 'DATUM_OBRAZEC'
              DataSource = dmGosti.dsGosti
              Epoch = 1950
              ShowButton = True
              TabOrder = 9
              DisplayFormat = 'DD.MM.YYYY'
            end
            object wwDBComboBox4: TwwDBComboBox
              Left = 335
              Top = 124
              Width = 144
              Height = 24
              ShowButton = True
              Style = csDropDownList
              MapList = True
              AllowClearKey = False
              DataField = 'SPOROCILA'
              DataSource = dmGosti.dsGosti
              DropDownCount = 3
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 0
              Items.Strings = (
                'Neizpolnjeno'#9'N'
                'Da, prilagojene ponudbe'#9'D'
                'Izrecno ne '#382'elim'#9'O')
              ParentFont = False
              Sorted = False
              TabOrder = 10
              UnboundDataType = wwDefault
              OnExit = wwDBComboBox4Exit
            end
            object DBEdit29: TDBEdit
              Left = 414
              Top = 152
              Width = 65
              Height = 24
              TabStop = False
              DataField = 'STEVILO_BIVANJ'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 11
            end
            object wwDBLookupCombo3: TwwDBLookupCombo
              Left = 110
              Top = 152
              Width = 146
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'JEZIK_SK'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.tbl_JS
              LookupField = 'JEZIKOVNA_SKUPINA'
              Style = csDropDownList
              ParentFont = False
              TabOrder = 12
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
          end
          object GroupBox4: TGroupBox
            Left = 521
            Top = 316
            Width = 259
            Height = 192
            Align = alClient
            Caption = ' Zanima me '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            object Panel10: TPanel
              Left = 2
              Top = 140
              Width = 255
              Height = 50
              Align = alBottom
              BevelOuter = bvNone
              TabOrder = 0
              ExplicitTop = 141
              ExplicitWidth = 263
              object Label75: TLabel
                Left = 9
                Top = 2
                Width = 74
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Zahtevnost :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object wwDBLookupCombo5: TwwDBLookupCombo
                Left = 11
                Top = 20
                Width = 192
                Height = 24
                DropDownAlignment = taLeftJustify
                Selected.Strings = (
                  'NAZIV'#9'30'#9'NAZIV'#9'F')
                DataField = 'TIP_SPECIFIK_ID'
                DataSource = dmGosti.dsGosti
                LookupTable = dmGosti.sqlTipSpecifik
                LookupField = 'TIP_SPECIFIK_ID'
                Style = csDropDownList
                TabOrder = 0
                AutoDropDown = False
                ShowButton = True
                PreciseEditRegion = False
                AllowClearKey = False
              end
            end
            object clbTipi: TCheckListBox
              AlignWithMargins = True
              Left = 8
              Top = 21
              Width = 246
              Height = 116
              Margins.Left = 6
              Align = alClient
              BorderStyle = bsNone
              Color = clBtnFace
              Ctl3D = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 20
              Items.Strings = (
                'TIP 1'
                'TIP 2'
                'TIP 3'
                'TIP 4'
                'MMMMMMMMMMOOOOOOOOOONNNNNNNNNN')
              ParentCtl3D = False
              ParentFont = False
              Style = lbOwnerDrawFixed
              TabOrder = 1
              OnClickCheck = clbTipiClickCheck
              OnDrawItem = clbTipiDrawItem
              OnExit = clbTipiExit
            end
          end
          object GroupBox5: TGroupBox
            Left = 0
            Top = 0
            Width = 780
            Height = 54
            Align = alTop
            Caption = ' PZ SLH'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            ExplicitWidth = 788
            object Label76: TLabel
              Left = 6
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Status:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object wwDBLookupCombo6: TwwDBLookupCombo
              Left = 110
              Top = 20
              Width = 262
              Height = 24
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'TIP_SLH_ID'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.sqlTipSLH
              LookupField = 'TIP_SLH_ID'
              Style = csDropDownList
              ParentFont = False
              TabOrder = 0
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
          end
        end
        object gb_PZ: TGroupBox
          Left = 0
          Top = 97
          Width = 780
          Height = 54
          Align = alTop
          Caption = ' PZ '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
          object Label63: TLabel
            Left = 6
            Top = 23
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'PZ status:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label64: TLabel
            Left = 271
            Top = 23
            Width = 42
            Height = 16
            Caption = 'Stanje:'
            FocusControl = DBEdit31
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label20: TLabel
            Left = 424
            Top = 23
            Width = 51
            Height = 16
            Caption = 'Brisanje:'
            FocusControl = DBEdit31
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton5: TButton
            Left = 583
            Top = 20
            Width = 142
            Height = 25
            Caption = 'PZ - opomba'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageIndex = 123
            ImageMargins.Left = 3
            Images = frmStylesRcp.IkoneRcp
            ParentFont = False
            TabOrder = 2
            OnClick = SpeedButton5Click
          end
          object DBEdit31: TDBEdit
            Left = 319
            Top = 20
            Width = 88
            Height = 24
            TabStop = False
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'STANJE'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = DBEdit15Exit
          end
          object Edit5: TEdit
            Left = 110
            Top = 20
            Width = 146
            Height = 24
            TabStop = False
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
            Text = 'CRM'
          end
          object DBEdit39: TDBEdit
            Left = 480
            Top = 20
            Width = 97
            Height = 24
            TabStop = False
            AutoSelect = False
            Color = clInfoBk
            DataField = 'CRM_DATUM_BRISANJE'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 3
            OnExit = wwDBDateTimePicker1Exit
            OnKeyPress = DBEdit14KeyPress
          end
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 764
    Width = 805
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 726
    Width = 805
    Height = 38
    Align = alBottom
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      805
      38)
    object btnOpomba: TButton
      Left = 203
      Top = 6
      Width = 95
      Height = 25
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 123
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = btnOpombaClick
    end
    object btnDeaktivacija: TButton
      Left = 102
      Top = 6
      Width = 95
      Height = 25
      Caption = 'Deaktivacija'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ImageIndex = 364
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = btnDeaktivacijaClick
    end
    object btnOk: TButton
      Left = 529
      Top = 6
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 3
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      ParentFont = False
      TabOrder = 0
      OnClick = btnOkClick
      ExplicitLeft = 533
    end
    object btnCancel: TButton
      Left = 615
      Top = 6
      Width = 80
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 4
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnCancelClick
      ExplicitLeft = 619
    end
    object btnPrijavnica: TButton
      Left = 6
      Top = 6
      Width = 90
      Height = 25
      Caption = 'Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 271
      ImageMargins.Left = 3
      Images = frmStylesRcp.IkoneRcp
      ParentFont = False
      TabOrder = 2
      OnClick = btnPrijavnicaClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 805
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    object gpGostGlava: TGridPanel
      Left = 0
      Top = 0
      Width = 809
      Height = 36
      Align = alClient
      ColumnCollection = <
        item
          SizeStyle = ssAbsolute
          Value = 55.000000000000000000
        end
        item
          Value = 18.498619109281700000
        end
        item
          SizeStyle = ssAbsolute
          Value = 45.000000000000000000
        end
        item
          Value = 17.745418204718130000
        end
        item
          SizeStyle = ssAbsolute
          Value = 40.000000000000000000
        end
        item
          SizeStyle = ssAbsolute
          Value = 80.000000000000000000
        end
        item
          Value = 16.092791298198360000
        end
        item
          Value = 16.329784719364600000
        end
        item
          Value = 15.993886209359660000
        end
        item
          Value = 15.339500459077560000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = Label1
          Row = 0
        end
        item
          Column = 1
          Control = GOST_ID
          Row = 0
        end
        item
          Column = 2
          Control = Label12
          Row = 0
        end
        item
          Column = 3
          Control = DBEdit32
          Row = 0
        end
        item
          Column = 4
          Control = btnSFgost
          Row = 0
        end
        item
          Column = 6
          Control = btn_ScanLista
          Row = 0
        end
        item
          Column = 7
          Control = btn_IR
          Row = 0
        end
        item
          Column = 8
          Control = btnCRM_P
          Row = 0
        end
        item
          Column = 9
          Control = btnCRM_R
          Row = 0
        end
        item
          Column = 5
          Control = DBText1
          Row = 0
        end>
      RowCollection = <
        item
          Value = 100.000000000000000000
        end>
      TabOrder = 0
      ExplicitWidth = 805
      object Label1: TLabel
        AlignWithMargins = True
        Left = 8
        Top = 10
        Width = 45
        Height = 13
        Margins.Top = 9
        Align = alClient
        Alignment = taRightJustify
        Caption = #352't.gosta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object GOST_ID: TDBEdit
        AlignWithMargins = True
        Left = 59
        Top = 4
        Width = 103
        Height = 28
        TabStop = False
        Align = alClient
        DataField = 'GOST_ID'
        DataSource = dmGosti.dsGosti
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        ExplicitHeight = 24
      end
      object Label12: TLabel
        AlignWithMargins = True
        Left = 171
        Top = 10
        Width = 36
        Height = 16
        Margins.Top = 9
        Align = alClient
        Alignment = taRightJustify
        Caption = 'ID SF:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object DBEdit32: TDBEdit
        AlignWithMargins = True
        Left = 213
        Top = 4
        Width = 98
        Height = 28
        TabStop = False
        Align = alClient
        DataField = 'TUJA_SIFRA'
        DataSource = dmGosti.dsGosti
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        ExplicitHeight = 24
      end
      object btnSFgost: TButton
        AlignWithMargins = True
        Left = 317
        Top = 4
        Width = 34
        Height = 28
        Hint = 'Odpiranje stranke v aplikaciji Salesforce'
        Align = alClient
        ImageAlignment = iaCenter
        ImageIndex = 264
        Images = frmStylesRcp.IkoneRcp
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = btnSFgostClick
      end
      object btn_ScanLista: TSpeedButton
        AlignWithMargins = True
        Left = 435
        Top = 4
        Width = 92
        Height = 28
        Margins.Left = 1
        Margins.Right = 1
        Align = alClient
        Caption = 'Seznam dok.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000092683ECCB8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFF0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000B8824DFF92683ECC00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000B8824DFFB8824DFF0000000000000000848484FF848484FF848484FF8484
          84FF848484FF848484FF848484FF848484FF0000000000000000000000000000
          0000251A0F33B8824DFF00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        OnClick = btn_ScanListaClick
        ExplicitLeft = 361
        ExplicitWidth = 101
      end
      object btn_IR: TSpeedButton
        AlignWithMargins = True
        Left = 529
        Top = 4
        Width = 94
        Height = 28
        Hint = 'Uvozi kontaktne podatke iz igralni'#353'ke recepcije'
        Margins.Left = 1
        Margins.Right = 1
        Align = alClient
        Caption = 'Igral. recepcija'
        ImageIndex = 365
        Images = frmStylesRcp.IkoneRcp
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btn_IRClick
        ExplicitLeft = 531
        ExplicitWidth = 95
      end
      object btnCRM_P: TButton
        AlignWithMargins = True
        Left = 625
        Top = 4
        Width = 92
        Height = 28
        Margins.Left = 1
        Margins.Right = 1
        Align = alClient
        Caption = 'CRM - Prijava'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 1
        ImageMargins.Left = 1
        Images = frmStylesRcp.IkoneRcp
        ParentFont = False
        TabOrder = 3
        OnClick = btnCRM_PClick
      end
      object btnCRM_R: TButton
        AlignWithMargins = True
        Left = 719
        Top = 4
        Width = 88
        Height = 28
        Margins.Left = 1
        Margins.Right = 1
        Align = alClient
        Caption = 'CRM - Rez.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ImageIndex = 366
        ImageMargins.Left = 3
        Images = frmStylesRcp.IkoneRcp
        ParentFont = False
        TabOrder = 4
        OnClick = btnCRM_RClick
      end
      object DBText1: TDBText
        AlignWithMargins = True
        Left = 357
        Top = 10
        Width = 74
        Height = 22
        Margins.Top = 9
        Align = alClient
        DataField = 'ZZZS_gost'
        DataSource = dmGosti.dsGosti
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitLeft = 365
        ExplicitTop = 9
        ExplicitWidth = 70
        ExplicitHeight = 17
      end
    end
  end
  object pnlOpombeGost: TPanel
    Left = 793
    Top = 36
    Width = 12
    Height = 690
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 4
  end
  object sqlPonudbe: TFDQuery
    Connection = dmBazeRos.dbRecepcija
    SQL.Strings = (
      'select PONUDBE.*, NULL AS BARVA from PONUDBE order by PONUDBA_ID')
    Left = 636
    Top = 136
    object sqlPonudbePONUDBA_ID: TFloatField
      FieldName = 'PONUDBA_ID'
    end
    object sqlPonudbeNAZIV: TStringField
      FieldName = 'NAZIV'
      Size = 50
    end
    object sqlPonudbeOPIS: TStringField
      FieldName = 'OPIS'
      Size = 250
    end
    object sqlPonudbeBARVA: TStringField
      FieldName = 'BARVA'
      Origin = 'BARVA'
      Size = 10
    end
  end
end
