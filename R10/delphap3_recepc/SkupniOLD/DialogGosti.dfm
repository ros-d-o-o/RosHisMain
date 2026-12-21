object dlgGosti: TdlgGosti
  Left = 351
  Top = 0
  Caption = 'dlgGosti'
  ClientHeight = 872
  ClientWidth = 722
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 12
    Width = 722
    Height = 811
    ActivePage = TabSheet1
    Align = alClient
    MultiLine = True
    TabOrder = 2
    TabStop = False
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 714
        Height = 783
        HorzScrollBar.Tracking = True
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object pnlOsn: TPanel
          Left = 0
          Top = 0
          Width = 710
          Height = 125
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label4: TLabel
            Left = 65
            Top = 22
            Width = 106
            Height = 16
            Caption = 'Priimek in ime :'
            FocusControl = NAZIV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label5: TLabel
            Left = 73
            Top = 63
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Spol :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 319
            Top = 63
            Width = 74
            Height = 16
            Caption = 'Vrsta gosta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 73
            Top = 94
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 299
            Top = 94
            Width = 29
            Height = 16
            Caption = 'Kraj :'
            FocusControl = KRAJ_ROJSTVA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 3
            Top = 94
            Width = 95
            Height = 16
            Caption = 'Rojstni podatki :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 710
            Height = 61
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            OnExit = Panel2Exit
            object Label23: TLabel
              Left = 111
              Top = 5
              Width = 61
              Height = 16
              Caption = 'Priimek :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label24: TLabel
              Left = 138
              Top = 29
              Width = 34
              Height = 16
              Caption = 'Ime :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBEdit6: TDBEdit
              Left = 190
              Top = 4
              Width = 369
              Height = 24
              CharCase = ecUpperCase
              DataField = 'PRIIMEK'
              DataSource = dmGosti.dsGosti
              TabOrder = 0
              OnExit = DBEdit6Exit
              OnKeyPress = DBEdit6KeyPress
            end
            object DBEdit7: TDBEdit
              Left = 190
              Top = 28
              Width = 369
              Height = 24
              CharCase = ecUpperCase
              DataField = 'IME'
              DataSource = dmGosti.dsGosti
              TabOrder = 1
              OnExit = DBEdit7Exit
              OnKeyPress = DBEdit7KeyPress
            end
          end
          object NAZIV: TDBEdit
            Left = 190
            Top = 22
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            DataField = 'NAZIV'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            OnEnter = NAZIVEnter
            OnExit = NAZIVExit
            OnKeyPress = NAZIVKeyPress
          end
          object DBEdit3: TDBEdit
            Left = 562
            Top = 22
            Width = 144
            Height = 24
            DataField = 'PRIPADNOST'
            DataSource = dmGosti.dsGosti
            TabOrder = 2
            Visible = False
          end
          object SPOL: TwwDBComboBox
            Left = 190
            Top = 60
            Width = 99
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'SPOL'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            ItemHeight = 0
            Items.Strings = (
              'Mo'#353'ki'#9'M'
              #381'enska'#9'Z')
            Sorted = False
            TabOrder = 3
            UnboundDataType = wwDefault
            OnEnter = SPOLEnter
            OnExit = SPOLExit
            OnKeyPress = SPOLKeyPress
          end
          object TIP_GOST: TwwDBComboBox
            Left = 404
            Top = 60
            Width = 156
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'TIP_GOST'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            ItemHeight = 0
            Items.Strings = (
              'Doma'#269'i'#9'D'
              'Tuji'#9'T')
            Sorted = False
            TabOrder = 4
            UnboundDataType = wwDefault
            OnEnter = TIP_GOSTEnter
            OnExit = TIP_GOSTExit
          end
          object DAT_ROJSTVA: TDBEdit
            Left = 190
            Top = 90
            Width = 97
            Height = 24
            AutoSelect = False
            DataField = 'DAT_ROJSTVA'
            DataSource = dmGosti.dsGosti
            TabOrder = 5
            OnExit = wwDBDateTimePicker1Exit
            OnKeyPress = DAT_ROJSTVAKeyPress
          end
          object KRAJ_ROJSTVA: TDBEdit
            Left = 334
            Top = 90
            Width = 226
            Height = 24
            CharCase = ecUpperCase
            DataField = 'KRAJ_ROJSTVA'
            DataSource = dmGosti.dsGosti
            TabOrder = 6
            OnExit = KRAJ_ROJSTVAExit
          end
        end
        object pnlBiv: TPanel
          Left = 0
          Top = 125
          Width = 710
          Height = 64
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label11: TLabel
            Left = 3
            Top = 11
            Width = 55
            Height = 16
            Caption = 'Bivali'#353#269'e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label9: TLabel
            Left = 73
            Top = 11
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Naslov :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label10: TLabel
            Left = 73
            Top = 40
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Po'#353'ta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object NAS_ULICA: TDBEdit
            Left = 190
            Top = 8
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            DataField = 'NAS_ULICA'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnExit = NAS_ULICAExit
            OnKeyPress = NAS_ULICAKeyPress
          end
          object NAS_POSTA: TDBEdit
            Left = 190
            Top = 37
            Width = 68
            Height = 24
            CharCase = ecUpperCase
            DataField = 'NAS_POSTA'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            OnExit = NAS_POSTAExit
            OnKeyDown = NAS_POSTAKeyDown
            OnKeyPress = NAS_POSTAKeyPress
          end
          object NAS_KRAJ: TDBEdit
            Left = 263
            Top = 37
            Width = 296
            Height = 24
            CharCase = ecUpperCase
            DataField = 'NAS_KRAJ'
            DataSource = dmGosti.dsGosti
            TabOrder = 2
            OnExit = NAS_KRAJExit
            OnKeyPress = NAS_KRAJKeyPress
          end
        end
        object pnlDrz: TPanel
          Left = 0
          Top = 189
          Width = 710
          Height = 84
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object Label13: TLabel
            Left = 73
            Top = 4
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'ava :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label17: TLabel
            Left = 73
            Top = 59
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Titula :'
            FocusControl = TITULA
          end
          object Label29: TLabel
            Left = 73
            Top = 28
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'avljanstvo :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DRZAVA_ID: TDBEdit
            Left = 190
            Top = 2
            Width = 68
            Height = 24
            DataField = 'DRZAVA_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnChange = DRZAVA_IDChange
            OnEnter = DRZAVA_IDEnter
            OnExit = DRZAVA_IDExit
            OnKeyDown = DRZAVA_IDKeyDown
          end
          object DRZAVA: TEdit
            Left = 263
            Top = 2
            Width = 296
            Height = 24
            Enabled = False
            TabOrder = 1
            Text = 'DRZAVA'
          end
          object TITULA: TDBEdit
            Left = 190
            Top = 55
            Width = 225
            Height = 24
            DataField = 'TITULA'
            DataSource = dmGosti.dsGosti
            TabOrder = 4
          end
          object DBEdit9: TDBEdit
            Left = 190
            Top = 26
            Width = 68
            Height = 24
            DataField = 'DRZAVLJAN_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 2
            OnChange = DBEdit9Change
            OnExit = DBEdit9Exit
            OnKeyDown = DBEdit9KeyDown
          end
          object Edit1: TEdit
            Left = 263
            Top = 26
            Width = 296
            Height = 24
            Enabled = False
            TabOrder = 3
            Text = 'DRZAVA'
          end
        end
        object pnlDok: TPanel
          Left = 0
          Top = 273
          Width = 710
          Height = 192
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 3
          object Label12: TLabel
            Left = 3
            Top = 5
            Width = 67
            Height = 16
            Caption = 'Dokument :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 73
            Top = 5
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Tip :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label20: TLabel
            Left = 73
            Top = 32
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #352'tevilka :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 73
            Top = 118
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Telefon :'
            FocusControl = DBEdit4
          end
          object Label22: TLabel
            Left = 127
            Top = 167
            Width = 44
            Height = 16
            Alignment = taRightJustify
            Caption = 'E-mail :'
            FocusControl = DBEdit5
          end
          object Label31: TLabel
            Left = 346
            Top = 64
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Veljavnost :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label32: TLabel
            Left = 73
            Top = 88
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Izdajatelj :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label33: TLabel
            Left = 73
            Top = 64
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum izdaje :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label65: TLabel
            Left = 73
            Top = 142
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Fax :'
            FocusControl = DBEdit30
          end
          object Label72: TLabel
            Left = 377
            Top = 118
            Width = 36
            Height = 16
            AutoSize = False
            Caption = 'GSM :'
            FocusControl = DBEdit4
          end
          object TIP_OS_DOK: TwwDBComboBox
            Left = 190
            Top = 3
            Width = 369
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'TIP_OS_DOK'
            DataSource = dmGosti.dsGosti
            DropDownCount = 4
            ItemHeight = 0
            Items.Strings = (
              'Osebna izkaznica'#9'OI'
              'Potni list'#9'PL'
              'Vozni'#353'ko dovoljenje'#9'VD'
              'Osebna izkaznica za tujce'#9'OT'
              'Propustnica'#9'PR'
              'Diplomatski potni list'#9'DP'
              'Otrok - brez dokumenta'#9'BD')
            Sorted = False
            TabOrder = 0
            UnboundDataType = wwDefault
          end
          object ID_OS_DOK: TDBEdit
            Left = 190
            Top = 30
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            DataField = 'ID_OS_DOK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnExit = ID_OS_DOKExit
          end
          object DBEdit4: TDBEdit
            Left = 190
            Top = 114
            Width = 144
            Height = 24
            DataField = 'TEL'
            DataSource = dmGosti.dsGosti
            TabOrder = 5
          end
          object DBEdit5: TDBEdit
            Left = 190
            Top = 163
            Width = 369
            Height = 24
            DataField = 'EMAIL'
            DataSource = dmGosti.dsGosti
            TabOrder = 8
            OnExit = DBEdit5Exit
          end
          object edIzjajatelj: TDBEdit
            Left = 190
            Top = 84
            Width = 369
            Height = 24
            CharCase = ecUpperCase
            DataField = 'IZD_OS_DOK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnExit = ID_OS_DOKExit
          end
          object edVeljavnost: TwwDBDateTimePicker
            Left = 463
            Top = 60
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_VELJ_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 3
            DisplayFormat = 'DD.MM.YYYY'
            OnExit = edVeljavnostExit
          end
          object edDatIzdaje: TwwDBDateTimePicker
            Left = 190
            Top = 60
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_IZD_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 2
            DisplayFormat = 'DD.MM.YYYY'
            OnExit = edDatIzdajeExit
          end
          object DBEdit30: TDBEdit
            Left = 190
            Top = 138
            Width = 144
            Height = 24
            DataField = 'FAX'
            DataSource = dmGosti.dsGosti
            TabOrder = 7
          end
          object DBEdit34: TDBEdit
            Left = 415
            Top = 114
            Width = 144
            Height = 24
            DataField = 'TEL_GSM'
            DataSource = dmGosti.dsGosti
            TabOrder = 6
          end
        end
        object pnlOpom: TPanel
          Left = 0
          Top = 583
          Width = 710
          Height = 94
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 7
          object Label26: TLabel
            Left = 73
            Top = 9
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Opomba :'
            FocusControl = OPOMBA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 73
            Top = 34
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label14: TLabel
            Left = 376
            Top = 34
            Width = 113
            Height = 16
            Caption = 'Po'#353'ilanje sporo'#269'il :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label28: TLabel
            Left = 74
            Top = 88
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Popust :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 544
            Top = 87
            Width = 15
            Height = 20
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label15: TLabel
            Left = 73
            Top = 118
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #352'tevilo bivanj :'
            FocusControl = DBEdit1
          end
          object Label16: TLabel
            Left = 352
            Top = 118
            Width = 45
            Height = 16
            Caption = 'EM'#352'O :'
            FocusControl = DBEdit2
          end
          object Label25: TLabel
            Left = 40
            Top = 150
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Vstopno mesto :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 40
            Top = 178
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Veljavnost vizuma :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton3: TSpeedButton
            Left = 562
            Top = 5
            Width = 25
            Height = 25
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333333333FF3333333333333C0C333333333333F777F3333333333CC0F0C3
              333333333777377F33333333C30F0F0C333333337F737377F333333C00FFF0F0
              C33333F7773337377F333CC0FFFFFF0F0C3337773F33337377F3C30F0FFFFFF0
              F0C37F7373F33337377F00FFF0FFFFFF0F0C7733373F333373770FFFFF0FFFFF
              F0F073F33373F333373730FFFFF0FFFFFF03373F33373F333F73330FFFFF0FFF
              00333373F33373FF77333330FFFFF000333333373F333777333333330FFF0333
              3333333373FF7333333333333000333333333333377733333333333333333333
              3333333333333333333333333333333333333333333333333333}
            NumGlyphs = 2
            Visible = False
            OnClick = SpeedButton3Click
          end
          object Label38: TLabel
            Left = 73
            Top = 60
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status odobril :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label71: TLabel
            Left = 357
            Top = 34
            Width = 101
            Height = 16
            Caption = 'Datum v'#269'lanitve :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object OPOMBA: TDBEdit
            Left = 190
            Top = 5
            Width = 369
            Height = 24
            AutoSelect = False
            DataField = 'OPOMBA'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
          end
          object wwDBLookupCombo1: TwwDBLookupCombo
            Left = 190
            Top = 30
            Width = 146
            Height = 24
            DropDownAlignment = taLeftJustify
            Selected.Strings = (
              'NAZIV'#9'30'#9'NAZIV'#9'F')
            DataField = 'STALNOST'
            DataSource = dmGosti.dsGosti
            LookupTable = dmGosti.tblStatusGosta
            LookupField = 'STATUS_GOSTA_ID'
            Style = csDropDownList
            TabOrder = 1
            AutoDropDown = False
            ShowButton = True
            PreciseEditRegion = False
            AllowClearKey = False
            OnExit = wwDBLookupCombo1Exit
          end
          object SPOROCILA: TwwDBComboBox
            Left = 494
            Top = 30
            Width = 65
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'SPOROCILA'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            ItemHeight = 0
            Items.Strings = (
              'Ne'#9'N'
              'Da'#9'D'
              '??'#9)
            Sorted = False
            TabOrder = 3
            UnboundDataType = wwDefault
            OnExit = SPOROCILAExit
          end
          object Popust_id: TDBEdit
            Left = 190
            Top = 85
            Width = 68
            Height = 24
            DataField = 'POPUST_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 7
            OnChange = Popust_idChange
            OnExit = Popust_idExit
            OnKeyDown = Popust_idKeyDown
          end
          object POPUST: TEdit
            Left = 263
            Top = 85
            Width = 230
            Height = 24
            Enabled = False
            TabOrder = 8
            Text = 'POPUST'
          end
          object Odstotek: TDBEdit
            Left = 494
            Top = 85
            Width = 43
            Height = 24
            DataField = 'ODSTOTEK'
            DataSource = dmGosti.dsGosti
            TabOrder = 9
          end
          object DBEdit1: TDBEdit
            Left = 190
            Top = 114
            Width = 68
            Height = 24
            DataField = 'STEVILO_BIVANJ'
            DataSource = dmGosti.dsGosti
            TabOrder = 10
          end
          object DBEdit2: TDBEdit
            Left = 408
            Top = 114
            Width = 151
            Height = 24
            DataField = 'EMSO'
            DataSource = dmGosti.dsGosti
            TabOrder = 11
          end
          object DBEdit8: TDBEdit
            Left = 263
            Top = 148
            Width = 296
            Height = 24
            CharCase = ecUpperCase
            DataField = 'IZD_OS_DOK'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 14
            OnExit = ID_OS_DOKExit
          end
          object VrstaVize: TwwDBComboBox
            Left = 190
            Top = 173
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
            TabOrder = 15
            UnboundDataType = wwDefault
          end
          object StVize: TDBEdit
            Left = 362
            Top = 173
            Width = 99
            Height = 24
            CharCase = ecUpperCase
            DataField = 'PODJETJE'
            DataSource = dmGosti.dsGosti
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 16
            OnExit = ID_OS_DOKExit
          end
          object Veljavnost: TwwDBDateTimePicker
            Left = 462
            Top = 173
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_VELJ_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 17
            DisplayFormat = 'DD.MM.YYYY'
            OnExit = VeljavnostExit
          end
          object DBEdit10: TDBEdit
            Left = 190
            Top = 148
            Width = 68
            Height = 24
            DataField = 'DEJAVNOST_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 13
            OnChange = DBEdit10Change
            OnExit = DBEdit10Exit
            OnKeyDown = DBEdit10KeyDown
          end
          object DatumSporocila: TwwDBDateTimePicker
            Left = 562
            Top = 30
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_VELJ_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 4
            DisplayFormat = 'DD.MM.YYYY'
          end
          object Oseba_id: TDBEdit
            Left = 190
            Top = 57
            Width = 68
            Height = 24
            DataField = 'OSEBA_ID_STAT'
            DataSource = dmGosti.dsGosti
            TabOrder = 5
            OnChange = Oseba_idChange
            OnExit = Oseba_idExit
            OnKeyDown = Oseba_idKeyDown
          end
          object OsebaNaziv: TEdit
            Left = 263
            Top = 57
            Width = 230
            Height = 24
            Enabled = False
            TabOrder = 6
            Text = 'OsebaNaziv'
          end
          object edPromet: TEdit
            Left = 484
            Top = 114
            Width = 151
            Height = 24
            TabStop = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ReadOnly = True
            TabOrder = 12
            Text = 'edPromet'
          end
          object wwDBDateTimePicker2: TwwDBDateTimePicker
            Left = 464
            Top = 30
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DATUM_OBRAZEC'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 2
            DisplayFormat = 'DD.MM.YYYY'
          end
        end
        object pnlKK: TPanel
          Left = 0
          Top = 465
          Width = 710
          Height = 57
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 4
          object Label30: TLabel
            Left = 73
            Top = 9
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Kreditna kartica :'
            FocusControl = DBEdit11
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton1: TSpeedButton
            Left = 562
            Top = 6
            Width = 25
            Height = 25
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
              333333333F777773FF333333008888800333333377333F3773F3333077870787
              7033333733337F33373F3308888707888803337F33337F33337F330777880887
              7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
              7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
              0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
              03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
              033333337F73FF737F33B33B778000877333333373F777337333333B30888880
              33333333373FFFF73333333B3300000333333333337777733333}
            NumGlyphs = 2
            Visible = False
            OnClick = SpeedButton1Click
          end
          object Label66: TLabel
            Left = 73
            Top = 36
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Veljavnost :'
            FocusControl = DBEdit11
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object DBEdit11: TDBEdit
            Left = 190
            Top = 5
            Width = 369
            Height = 24
            DataField = 'KREDIT_KARD'
            DataSource = dmGosti.dsGosti
            PasswordChar = '*'
            TabOrder = 0
            OnEnter = DBEdit11Enter
            OnExit = DBEdit11Exit
          end
          object DBEdit32: TDBEdit
            Left = 190
            Top = 32
            Width = 369
            Height = 24
            DataField = 'KREDIT_KARD_2'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
          end
        end
        object PnlSporocila: TPanel
          Left = 0
          Top = 522
          Width = 710
          Height = 61
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 5
          object Label34: TLabel
            Left = 26
            Top = 34
            Width = 146
            Height = 16
            Alignment = taRightJustify
            Caption = 'Po'#353'iljanje sporo'#269'il prek :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label35: TLabel
            Left = 416
            Top = 34
            Width = 115
            Height = 16
            Caption = 'Dodatne ponudbe :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton2: TSpeedButton
            Left = 535
            Top = 30
            Width = 25
            Height = 25
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
              0000377777777777777707FFFFFFFFFFFF70773FF33333333F770F77FFFFFFFF
              77F07F773FF3333F77370FFF77FFFF77FFF07F33773FFF7733370FFFFF0000FF
              FFF07F333F77773FF3F70FFF70EEEE07F9F07F3F7733337737F70F707FFFFFF7
              97F07F7733333FFF7737007EEEE3000EE70977FFFFFF777FFF37077777307080
              77907777777737377773307EE307088809033773FF7F7FF37733337030070088
              07333337777F77377FFF33337008080809993333377F7F737777333330080088
              03333333377F77337FF333333308088809333333337373F3773F333333308080
              33933333333737F7337333333333000333393333333377733337}
            NumGlyphs = 2
            OnClick = SpeedButton2Click
          end
          object Label36: TLabel
            Left = 55
            Top = 9
            Width = 116
            Height = 16
            Alignment = taRightJustify
            Caption = 'Po'#353'iljanje sporo'#269'il :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label37: TLabel
            Left = 376
            Top = 9
            Width = 81
            Height = 16
            Caption = 'Sprememba :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object SPOROCILA1: TwwDBComboBox
            Left = 190
            Top = 5
            Width = 65
            Height = 24
            ShowButton = True
            Style = csDropDownList
            MapList = True
            AllowClearKey = False
            DataField = 'SPOROCILA'
            DataSource = dmGosti.dsGosti
            DropDownCount = 2
            ItemHeight = 0
            Items.Strings = (
              'Ne'#9'N'
              'Da'#9'D'
              '??'#9)
            Sorted = False
            TabOrder = 0
            UnboundDataType = wwDefault
            OnExit = SPOROCILA1Exit
          end
          object DatumSporocila1: TwwDBDateTimePicker
            Left = 463
            Top = 5
            Width = 97
            Height = 24
            CalendarAttributes.Font.Charset = DEFAULT_CHARSET
            CalendarAttributes.Font.Color = clWindowText
            CalendarAttributes.Font.Height = -11
            CalendarAttributes.Font.Name = 'MS Sans Serif'
            CalendarAttributes.Font.Style = []
            DataField = 'DAT_VELJ_OS_DOK'
            DataSource = dmGosti.dsGosti
            Epoch = 1950
            ShowButton = True
            TabOrder = 1
            DisplayFormat = 'DD.MM.YYYY'
          end
          object cbSporocila_prek1: TcxDBCheckListBox
            Left = 190
            Top = 31
            Width = 215
            Height = 24
            Columns = 3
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
              end>
            ParentColor = False
            Style.BorderStyle = cbs3D
            Style.Color = clWindow
            Style.HotTrack = True
            Style.TextColor = clWindowText
            Style.TransparentBorder = True
            TabOrder = 2
            OnExit = cbSporocila_prek1Exit
          end
        end
        object pnlOpomba: TPanel
          Left = 490
          Top = 184
          Width = 211
          Height = 113
          BevelInner = bvRaised
          BevelWidth = 2
          TabOrder = 6
          Visible = False
          object Memo1: TMemo
            Left = 4
            Top = 27
            Width = 203
            Height = 82
            Align = alClient
            MaxLength = 1255
            ScrollBars = ssVertical
            TabOrder = 0
            OnEnter = Memo1Enter
            OnExit = Memo1Exit
          end
          object Panel4: TPanel
            Left = 4
            Top = 4
            Width = 203
            Height = 23
            Align = alTop
            Caption = 'Opomba'
            TabOrder = 1
          end
        end
        object pnlSprememba: TPanel
          Left = 0
          Top = 747
          Width = 710
          Height = 32
          Align = alBottom
          BevelOuter = bvLowered
          TabOrder = 8
          object Label67: TLabel
            Left = 40
            Top = 5
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum spremembe :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object edOsebaSprem: TEdit
            Left = 298
            Top = 3
            Width = 260
            Height = 24
            TabStop = False
            Enabled = False
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdit33: TDBEdit
            Left = 190
            Top = 3
            Width = 104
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
          Top = 711
          Width = 710
          Height = 36
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 10
          object Label69: TLabel
            Left = 73
            Top = 9
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #268'lan DU :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object PartnerID: TDBEdit
            Left = 190
            Top = 5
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
            Left = 263
            Top = 5
            Width = 296
            Height = 24
            Enabled = False
            TabOrder = 1
          end
        end
        object pnlWRM: TPanel
          Left = 0
          Top = 677
          Width = 710
          Height = 34
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 9
          object Label70: TLabel
            Left = 3
            Top = 9
            Width = 168
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'WRM (Wyndham rewards) :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object wwDBComboBox5: TwwDBComboBox
            Left = 190
            Top = 5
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
            OnExit = SPOROCILAExit
          end
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'TabSheet2'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object ScrollBox2: TScrollBox
        Left = 0
        Top = 0
        Width = 714
        Height = 783
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Panel5: TPanel
          Left = 0
          Top = 39
          Width = 710
          Height = 59
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          OnExit = Panel2Exit
          object Label39: TLabel
            Left = 111
            Top = 5
            Width = 61
            Height = 16
            Caption = 'Priimek :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label40: TLabel
            Left = 138
            Top = 29
            Width = 34
            Height = 16
            Caption = 'Ime :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBEdit12: TDBEdit
            Left = 186
            Top = 4
            Width = 379
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'PRIIMEK'
            DataSource = dmGosti.dsGosti
            TabOrder = 0
            OnExit = DBEdit6Exit
            OnKeyPress = DBEdit12KeyPress
          end
          object DBEdit13: TDBEdit
            Left = 186
            Top = 28
            Width = 379
            Height = 24
            CharCase = ecUpperCase
            Color = clInfoBk
            DataField = 'IME'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
            OnExit = DBEdit7Exit
            OnKeyPress = DBEdit13KeyPress
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 710
          Height = 39
          Align = alTop
          TabOrder = 1
          object Label41: TLabel
            Left = 65
            Top = 9
            Width = 106
            Height = 16
            Caption = 'Priimek in ime :'
            FocusControl = NAZIV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edPriimekIme: TDBEdit
            Left = 186
            Top = 7
            Width = 379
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
          Top = 152
          Width = 710
          Height = 627
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 3
          object GroupBox1: TGroupBox
            Left = 0
            Top = 134
            Width = 710
            Height = 155
            Align = alTop
            Caption = ' Kontaktni podatki '
            TabOrder = 2
            object Label46: TLabel
              Left = 10
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Naslov :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label47: TLabel
              Left = 10
              Top = 48
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Po'#353'ta :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label48: TLabel
              Left = 10
              Top = 72
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dr'#382'ava :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label49: TLabel
              Left = 10
              Top = 124
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Titula :'
              FocusControl = DBEdit21
            end
            object Label50: TLabel
              Left = 489
              Top = 23
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'GSM :'
              FocusControl = DBEdit22
            end
            object Label51: TLabel
              Left = 10
              Top = 99
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'E-mail :'
              FocusControl = DBEdit23
            end
            object Label52: TLabel
              Left = 489
              Top = 48
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Telefon :'
              FocusControl = DBEdit24
            end
            object Label73: TLabel
              Left = 489
              Top = 73
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Fax :'
              FocusControl = DBEdit35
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
              TabOrder = 0
              OnExit = DBEdit17Exit
              OnKeyPress = DBEdit17KeyPress
            end
            object DBEdit18: TDBEdit
              Left = 110
              Top = 45
              Width = 70
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_POSTA'
              DataSource = dmGosti.dsGosti
              TabOrder = 1
              OnExit = NAS_POSTAExit
              OnKeyDown = NAS_POSTAKeyDown
              OnKeyPress = DBEdit18KeyPress
            end
            object DBEdit19: TDBEdit
              Left = 183
              Top = 45
              Width = 296
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_KRAJ'
              DataSource = dmGosti.dsGosti
              TabOrder = 2
              OnExit = NAS_KRAJExit
              OnKeyPress = DBEdit19KeyPress
            end
            object DBEdit20: TDBEdit
              Left = 110
              Top = 70
              Width = 70
              Height = 24
              Color = clInfoBk
              DataField = 'DRZAVA_ID'
              DataSource = dmGosti.dsGosti
              TabOrder = 3
              OnChange = DRZAVA_IDChange
              OnEnter = DRZAVA_IDEnter
              OnExit = DBEdit20Exit
              OnKeyDown = DRZAVA_IDKeyDown
            end
            object Edit3: TEdit
              Left = 183
              Top = 70
              Width = 296
              Height = 24
              Color = clInfoBk
              Enabled = False
              TabOrder = 4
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
              TabOrder = 6
            end
            object DBEdit22: TDBEdit
              Left = 547
              Top = 20
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'TEL'
              DataSource = dmGosti.dsGosti
              TabOrder = 7
            end
            object DBEdit23: TDBEdit
              Left = 110
              Top = 95
              Width = 369
              Height = 24
              Color = clInfoBk
              DataField = 'EMAIL'
              DataSource = dmGosti.dsGosti
              TabOrder = 5
            end
            object DBEdit24: TDBEdit
              Left = 547
              Top = 45
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'TEL_GSM'
              DataSource = dmGosti.dsGosti
              TabOrder = 8
            end
            object DBEdit35: TDBEdit
              Left = 547
              Top = 70
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'FAX'
              DataSource = dmGosti.dsGosti
              TabOrder = 9
            end
          end
          object GroupBox2: TGroupBox
            Left = 0
            Top = 54
            Width = 710
            Height = 80
            Align = alTop
            Caption = ' MNZ '
            TabOrder = 1
            object Label42: TLabel
              Left = 10
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Spol gosta :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label43: TLabel
              Left = 184
              Top = 23
              Width = 88
              Height = 16
              AutoSize = False
              Caption = 'Datum rojstva :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label44: TLabel
              Left = 400
              Top = 23
              Width = 72
              Height = 16
              Caption = 'Kraj rojstva :'
              FocusControl = DBEdit15
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label45: TLabel
              Left = 10
              Top = 48
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dr'#382'ava dokum :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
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
              ItemHeight = 0
              Items.Strings = (
                'Mo'#353'ki'#9'M'
                #381'enska'#9'Z')
              Sorted = False
              TabOrder = 0
              UnboundDataType = wwDefault
              OnEnter = SPOLEnter
              OnExit = SPOLExit
              OnKeyPress = wwDBComboBox2KeyPress
            end
            object DBEdit14: TDBEdit
              Left = 276
              Top = 20
              Width = 97
              Height = 24
              AutoSelect = False
              DataField = 'DAT_ROJSTVA'
              DataSource = dmGosti.dsGosti
              TabOrder = 1
              OnExit = wwDBDateTimePicker1Exit
              OnKeyPress = DBEdit14KeyPress
            end
            object DBEdit15: TDBEdit
              Left = 477
              Top = 20
              Width = 220
              Height = 24
              CharCase = ecUpperCase
              DataField = 'KRAJ_ROJSTVA'
              DataSource = dmGosti.dsGosti
              TabOrder = 2
              OnExit = DBEdit15Exit
            end
            object DBEdit16: TDBEdit
              Left = 110
              Top = 45
              Width = 68
              Height = 24
              DataField = 'DRZAVLJAN_ID'
              DataSource = dmGosti.dsGosti
              TabOrder = 3
              OnChange = DBEdit9Change
              OnExit = DBEdit16Exit
              OnKeyDown = DBEdit9KeyDown
            end
            object Edit2: TEdit
              Left = 183
              Top = 45
              Width = 296
              Height = 24
              Enabled = False
              TabOrder = 4
              Text = 'DRZAVA'
            end
          end
          object GroupBox3: TGroupBox
            Left = 0
            Top = 289
            Width = 494
            Height = 305
            Align = alLeft
            Caption = ' Ostalo '
            TabOrder = 3
            object Label53: TLabel
              Left = 10
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dokument :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label54: TLabel
              Left = 10
              Top = 48
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Kreditna kartica :'
              FocusControl = DBEdit26
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object SpeedButton4: TSpeedButton
              Left = 456
              Top = 45
              Width = 23
              Height = 25
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                0400000000000001000000000000000000001000000010000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
                333333333F777773FF333333008888800333333377333F3773F3333077870787
                7033333733337F33373F3308888707888803337F33337F33337F330777880887
                7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
                7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
                0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
                03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
                033333337F73FF737F33B33B778000877333333373F777337333333B30888880
                33333333373FFFF73333333B3300000333333333337777733333}
              NumGlyphs = 2
              Visible = False
              OnClick = SpeedButton4Click
            end
            object Label55: TLabel
              Left = 10
              Top = 99
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Popust :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label56: TLabel
              Left = 464
              Top = 97
              Width = 15
              Height = 20
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label57: TLabel
              Left = 10
              Top = 74
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'VIP status :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label61: TLabel
              Left = 10
              Top = 122
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Opomba :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label74: TLabel
              Left = 258
              Top = 74
              Width = 74
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Zvestoba :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object wwDBComboBox3: TwwDBComboBox
              Left = 110
              Top = 20
              Width = 237
              Height = 24
              ShowButton = True
              Style = csDropDownList
              MapList = True
              AllowClearKey = False
              DataField = 'TIP_OS_DOK'
              DataSource = dmGosti.dsGosti
              DropDownCount = 4
              ItemHeight = 0
              Items.Strings = (
                'Osebna izkaznica'#9'OI'
                'Potni list'#9'PL'
                'Vozni'#353'ko dovoljenje'#9'VD'
                'Osebna izkaznica za tujce'#9'OT'
                'Propustnica'#9'PR'
                'Diplomatski potni list'#9'DP'
                'Otrok - brez dokumenta'#9'BD')
              Sorted = False
              TabOrder = 0
              UnboundDataType = wwDefault
            end
            object DBEdit25: TDBEdit
              Left = 349
              Top = 20
              Width = 130
              Height = 24
              CharCase = ecUpperCase
              DataField = 'ID_OS_DOK'
              DataSource = dmGosti.dsGosti
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnExit = DBEdit25Exit
            end
            object DBEdit26: TDBEdit
              Left = 110
              Top = 45
              Width = 345
              Height = 24
              DataField = 'KREDIT_KARD'
              DataSource = dmGosti.dsGosti
              PasswordChar = '*'
              TabOrder = 2
              OnEnter = DBEdit26Enter
              OnExit = DBEdit26Exit
            end
            object DBEdit27: TDBEdit
              Left = 110
              Top = 95
              Width = 70
              Height = 24
              DataField = 'POPUST_ID'
              DataSource = dmGosti.dsGosti
              TabOrder = 5
              OnChange = Popust_idChange
              OnExit = DBEdit27Exit
              OnKeyDown = Popust_idKeyDown
            end
            object Edit4: TEdit
              Left = 183
              Top = 95
              Width = 230
              Height = 24
              Enabled = False
              TabOrder = 6
              Text = 'POPUST'
            end
            object DBEdit28: TDBEdit
              Left = 416
              Top = 95
              Width = 38
              Height = 24
              DataField = 'ODSTOTEK'
              DataSource = dmGosti.dsGosti
              TabOrder = 7
            end
            object wwDBLookupCombo2: TwwDBLookupCombo
              Left = 110
              Top = 70
              Width = 146
              Height = 24
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'STALNOST'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.tblStatusGosta
              LookupField = 'STATUS_GOSTA_ID'
              Style = csDropDownList
              TabOrder = 3
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
            object Memo2: TMemo
              Left = 110
              Top = 120
              Width = 369
              Height = 78
              TabStop = False
              Lines.Strings = (
                'Memo2')
              MaxLength = 1250
              TabOrder = 8
              OnExit = Memo2Exit
            end
            object Panel9: TPanel
              Left = 3
              Top = 201
              Width = 487
              Height = 94
              TabOrder = 9
              object Label58: TLabel
                Left = 9
                Top = 39
                Width = 116
                Height = 16
                Caption = 'Po'#353'iljanje sporo'#269'il :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
              end
              object Label60: TLabel
                Left = 6
                Top = 63
                Width = 146
                Height = 16
                Alignment = taRightJustify
                Caption = 'Po'#353'iljanje sporo'#269'il prek :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
              end
              object Label68: TLabel
                Left = 260
                Top = 13
                Width = 78
                Height = 16
                Caption = 'Tip obrazca :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
              end
              object DBCheckBox1: TDBCheckBox
                Left = 7
                Top = 14
                Width = 145
                Height = 17
                Alignment = taLeftJustify
                Caption = 'Obrazec podpisan :'
                DataField = 'SPREJET_OBRAZEC'
                DataSource = dmGosti.dsGosti
                TabOrder = 0
                ValueChecked = 'D'
                ValueUnchecked = 'N'
                OnExit = DBCheckBox1Exit
              end
              object wwDBDateTimePicker1: TwwDBDateTimePicker
                Left = 157
                Top = 10
                Width = 97
                Height = 24
                CalendarAttributes.Font.Charset = DEFAULT_CHARSET
                CalendarAttributes.Font.Color = clWindowText
                CalendarAttributes.Font.Height = -11
                CalendarAttributes.Font.Name = 'MS Sans Serif'
                CalendarAttributes.Font.Style = []
                DataField = 'DATUM_OBRAZEC'
                DataSource = dmGosti.dsGosti
                Epoch = 1950
                ShowButton = True
                TabOrder = 1
                DisplayFormat = 'DD.MM.YYYY'
              end
              object wwDBComboBox4: TwwDBComboBox
                Left = 157
                Top = 35
                Width = 97
                Height = 24
                ShowButton = True
                Style = csDropDownList
                MapList = True
                AllowClearKey = False
                DataField = 'SPOROCILA'
                DataSource = dmGosti.dsGosti
                DropDownCount = 2
                ItemHeight = 0
                Items.Strings = (
                  'Ne'#9'N'
                  'Da'#9'D'
                  'Odjava'#9'O'
                  '??'#9)
                Sorted = False
                TabOrder = 3
                UnboundDataType = wwDefault
                OnExit = wwDBComboBox4Exit
              end
              object cbSporocila_prek: TcxDBCheckListBox
                Left = 157
                Top = 60
                Width = 319
                Height = 24
                Columns = 3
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
                  end>
                ParentColor = False
                Style.BorderStyle = cbs3D
                Style.Color = clWindow
                Style.HotTrack = True
                Style.TextColor = clWindowText
                Style.TransparentBorder = True
                TabOrder = 4
                OnExit = cbSporocila_prekExit
              end
              object wwDBComboBox1: TwwDBComboBox
                Left = 344
                Top = 10
                Width = 134
                Height = 24
                ShowButton = True
                Style = csDropDownList
                MapList = True
                AllowClearKey = False
                DataField = 'TIP_OBRAZEC'
                DataSource = dmGosti.dsGosti
                DropDownCount = 6
                ItemHeight = 0
                Items.Strings = (
                  'prijavni obrazec'#9'O'
                  'nagradna igra'#9'N'
                  'ankete'#9'A'
                  'kratki obrazec P'#9'P'
                  'zdravstvo'#9'Z'
                  'pisna izjava'#9'I')
                Sorted = False
                TabOrder = 2
                UnboundDataType = wwDefault
              end
            end
            object wwDBLookupCombo4: TwwDBLookupCombo
              Left = 335
              Top = 70
              Width = 146
              Height = 24
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'TIP_STALNOSTI_ID'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.sqlTipStalnosti
              LookupField = 'TIP_STALNOSTI_ID'
              Style = csDropDownList
              TabOrder = 4
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
          end
          object GroupBox4: TGroupBox
            Left = 494
            Top = 289
            Width = 216
            Height = 305
            Align = alClient
            Caption = ' Zanima me '
            TabOrder = 4
            object clbTipi: TCheckListBox
              Left = 13
              Top = 26
              Width = 178
              Height = 100
              BorderStyle = bsNone
              Color = clBtnFace
              Ctl3D = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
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
              TabOrder = 0
              OnExit = clbTipiExit
            end
            object Panel10: TPanel
              Left = 2
              Top = 241
              Width = 212
              Height = 62
              Align = alBottom
              TabOrder = 1
              object Label75: TLabel
                Left = 9
                Top = 10
                Width = 74
                Height = 16
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Zahtevnost :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
              end
              object wwDBLookupCombo5: TwwDBLookupCombo
                Left = 11
                Top = 28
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
          end
          object Panel8: TPanel
            Left = 0
            Top = 594
            Width = 710
            Height = 33
            Align = alBottom
            TabOrder = 5
            object Label59: TLabel
              Left = 11
              Top = 8
              Width = 143
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Jezikovna skupina :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object Label62: TLabel
              Left = 312
              Top = 8
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = #352'tevilo bivanj :'
              FocusControl = DBEdit1
            end
            object wwDBLookupCombo3: TwwDBLookupCombo
              Left = 159
              Top = 4
              Width = 146
              Height = 24
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'JEZIK_SK'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.tbl_JS
              LookupField = 'JEZIKOVNA_SKUPINA'
              Style = csDropDownList
              TabOrder = 0
              AutoDropDown = False
              ShowButton = True
              PreciseEditRegion = False
              AllowClearKey = False
            end
            object DBEdit29: TDBEdit
              Left = 414
              Top = 4
              Width = 65
              Height = 24
              TabStop = False
              DataField = 'STEVILO_BIVANJ'
              DataSource = dmGosti.dsGosti
              ReadOnly = True
              TabOrder = 1
            end
          end
          object GroupBox5: TGroupBox
            Left = 0
            Top = 0
            Width = 710
            Height = 54
            Align = alTop
            Caption = 'PZ SLH'
            TabOrder = 0
            object Label76: TLabel
              Left = 10
              Top = 23
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Status :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
            end
            object wwDBLookupCombo6: TwwDBLookupCombo
              Left = 110
              Top = 20
              Width = 262
              Height = 24
              DropDownAlignment = taLeftJustify
              Selected.Strings = (
                'NAZIV'#9'30'#9'NAZIV'#9'F')
              DataField = 'TIP_SLH_ID'
              DataSource = dmGosti.dsGosti
              LookupTable = dmGosti.sqlTipSLH
              LookupField = 'TIP_SLH_ID'
              Style = csDropDownList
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
          Top = 98
          Width = 710
          Height = 54
          Align = alTop
          Caption = ' PZ '
          TabOrder = 2
          object Label63: TLabel
            Left = 10
            Top = 23
            Width = 98
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'PZ status :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label64: TLabel
            Left = 388
            Top = 23
            Width = 86
            Height = 16
            Caption = 'Stanje kapljic :'
            FocusControl = DBEdit31
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton5: TSpeedButton
            Left = 600
            Top = 20
            Width = 95
            Height = 25
            Caption = 'PZ - opomba'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              0400000000000001000000000000000000001000000010000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              33033333333333333F7F3333333333333000333333333333F777333333333333
              000333333333333F777333333333333000333333333333F77733333333333300
              033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
              33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
              3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
              33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
              333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
              333333773FF77333333333370007333333333333777333333333}
            NumGlyphs = 2
            ParentFont = False
            OnClick = SpeedButton5Click
          end
          object DBEdit31: TDBEdit
            Left = 477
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
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnExit = DBEdit15Exit
          end
          object Edit5: TEdit
            Left = 110
            Top = 20
            Width = 262
            Height = 24
            TabStop = False
            Color = clInfoBk
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
            Text = 'CRM'
          end
        end
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 722
    Height = 12
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 853
    Width = 722
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 823
    Width = 722
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object btnOk: TBitBtn
      Left = 270
      Top = 3
      Width = 100
      Height = 24
      Caption = 'OK'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ModalResult = 1
      ParentFont = False
      TabOrder = 0
      OnClick = btnOkClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 370
      Top = 3
      Width = 100
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Kind = bkCancel
    end
    object Button1: TBitBtn
      Left = 562
      Top = 3
      Width = 90
      Height = 24
      Caption = 'Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = Button1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 667
    Height = 33
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 84
      Top = 10
      Width = 91
      Height = 16
      Caption = #352'tevilka gosta :'
      FocusControl = GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object btn_IR: TSpeedButton
      Left = 335
      Top = 4
      Width = 139
      Height = 25
      Caption = 'Igralni'#353'ka recepcija'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btn_IRClick
    end
    object btnCRM_P: TSpeedButton
      Left = 481
      Top = 4
      Width = 91
      Height = 25
      Caption = 'CRM - prijava'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnCRM_PClick
    end
    object btnCRM_R: TSpeedButton
      Left = 572
      Top = 4
      Width = 91
      Height = 25
      Caption = 'CRM - rez.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333CCCCC33
        33333FFFF77777FFFFFFCCCCCC808CCCCCC3777777F7F777777F008888070888
        8003777777777777777F0F0770F7F0770F0373F33337F333337370FFFFF7FFFF
        F07337F33337F33337F370FFFB99FBFFF07337F33377F33337F330FFBF99BFBF
        F033373F337733333733370BFBF7FBFB0733337F333FF3337F33370FBF98BFBF
        0733337F3377FF337F333B0BFB990BFB03333373FF777FFF73333FB000B99000
        B33333377737777733333BFBFBFB99FBF33333333FF377F333333FBF99BF99BF
        B333333377F377F3333333FB99FB99FB3333333377FF77333333333FB9999FB3
        333333333777733333333333FBFBFB3333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnCRM_RClick
    end
    object btn_ScanLista: TSpeedButton
      Left = 475
      Top = 4
      Width = 139
      Height = 25
      Caption = 'Seznam dokumentov'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btn_ScanListaClick
    end
    object GOST_ID: TDBEdit
      Left = 192
      Top = 5
      Width = 115
      Height = 24
      TabStop = False
      DataField = 'GOST_ID'
      DataSource = dmGosti.dsGosti
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
  end
  object sqlPonudbe: TFDQuery
    ConnectionName = 'DBRECEPC'
    SQL.Strings = (
      'select * from PONUDBE order by PONUDBA_ID')
    Left = 636
    Top = 44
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
  end
end
