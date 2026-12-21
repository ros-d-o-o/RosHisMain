object dlgGosti: TdlgGosti
  Left = 351
  Top = 0
  Caption = 'Gosti'
  ClientHeight = 881
  ClientWidth = 749
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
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
    Width = 749
    Height = 820
    ActivePage = TabSheet2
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
        Width = 741
        Height = 792
        HorzScrollBar.Tracking = True
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 720
          Height = 61
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          OnExit = Panel2Exit
          object Label23: TLabel
            Left = 108
            Top = 5
            Width = 55
            Height = 16
            Caption = 'Priimek :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label24: TLabel
            Left = 135
            Top = 29
            Width = 33
            Height = 16
            Caption = 'Ime :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBEdit6: TDBEdit
            Left = 187
            Top = 4
            Width = 369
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
            Left = 187
            Top = 28
            Width = 369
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
          Top = 547
          Width = 720
          Height = 34
          Align = alTop
          BevelOuter = bvLowered
          ParentBackground = False
          TabOrder = 6
          object Label30: TLabel
            Left = 5
            Top = 9
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Kreditna kartica :'
            FocusControl = DBEdit11
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton1: TSpeedButton
            Left = 500
            Top = 5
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
          Top = 821
          Width = 720
          Height = 32
          Align = alBottom
          BevelOuter = bvLowered
          TabOrder = 11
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
            Font.Name = 'Tahoma'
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
          Top = 785
          Width = 720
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
            Font.Name = 'Tahoma'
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
          Top = 751
          Width = 720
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
            Font.Name = 'Tahoma'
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
            OnChange = wwDBComboBox5Change
          end
          object DBEdit36: TDBEdit
            Left = 263
            Top = 5
            Width = 144
            Height = 24
            DataField = 'CRM_ID'
            DataSource = dmGosti.dsGosti
            TabOrder = 1
          end
        end
        object Panel11: TPanel
          Left = 0
          Top = 61
          Width = 720
          Height = 41
          Align = alTop
          TabOrder = 1
          object Label4: TLabel
            Left = 61
            Top = 11
            Width = 96
            Height = 16
            Caption = 'Priimek in ime :'
            FocusControl = NAZIV
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object NAZIV: TDBEdit
            Left = 186
            Top = 6
            Width = 369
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
            Left = 558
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
          Top = 102
          Width = 720
          Height = 131
          Align = alTop
          Caption = ' Osebni podatki in dokument   '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic]
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          object Label5: TLabel
            Left = 5
            Top = 25
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Spol :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 261
            Top = 25
            Width = 74
            Height = 16
            Caption = 'Vrsta gosta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label6: TLabel
            Left = 5
            Top = 48
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Datum rojstva :'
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
            Left = 5
            Top = 72
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'avljanstvo :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label19: TLabel
            Left = 5
            Top = 99
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dokument :'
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
          end
          object Edit1: TEdit
            Left = 206
            Top = 70
            Width = 296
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
          end
        end
        object GroupBox7: TGroupBox
          Left = 0
          Top = 233
          Width = 720
          Height = 160
          Align = alTop
          Caption = ' Kontaktni podatki  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic]
          ParentFont = False
          TabOrder = 3
          object Label9: TLabel
            Left = 5
            Top = 25
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Naslov :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label10: TLabel
            Left = 5
            Top = 48
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Po'#353'ta :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label13: TLabel
            Left = 5
            Top = 72
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Dr'#382'ava :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label17: TLabel
            Left = 5
            Top = 130
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Titula :'
            FocusControl = TITULA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label18: TLabel
            Left = 500
            Top = 23
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Telefon :'
            FocusControl = DBEdit4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label72: TLabel
            Left = 500
            Top = 48
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'GSM :'
            FocusControl = DBEdit4
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label65: TLabel
            Left = 500
            Top = 72
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Fax :'
            FocusControl = DBEdit30
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 60
            Top = 103
            Width = 45
            Height = 16
            Alignment = taRightJustify
            Caption = 'E-mail :'
            FocusControl = DBEdit5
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
            Width = 368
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
            TabOrder = 4
            Text = 'DRZAVA'
          end
          object TITULA: TDBEdit
            Left = 120
            Top = 126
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
            Top = 100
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
            TabOrder = 8
            OnExit = DBEdit5Exit
          end
        end
        object GroupBox8: TGroupBox
          Left = 0
          Top = 581
          Width = 720
          Height = 110
          Align = alTop
          Caption = ' Obve'#353#269'anja  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic]
          ParentFont = False
          TabOrder = 7
          object Label34: TLabel
            Left = 20
            Top = 48
            Width = 141
            Height = 16
            Alignment = taRightJustify
            Caption = 'Po'#353'iljanje sporo'#269'il prek :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label7: TLabel
            Left = 268
            Top = 23
            Width = 76
            Height = 16
            Caption = 'Tip obrazca :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton6: TSpeedButton
            Left = 646
            Top = 20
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
            OnClick = SpeedButton6Click
          end
          object Label11: TLabel
            Left = 535
            Top = 23
            Width = 67
            Height = 16
            Caption = 'Zgodovina :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SPOROCILA1: TwwDBComboBox
            Left = 608
            Top = 76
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
            Left = 165
            Top = 45
            Width = 323
            Height = 24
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
            Left = 15
            Top = 24
            Width = 145
            Height = 17
            Alignment = taLeftJustify
            Caption = 'Obrazec podpisan :'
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
            Left = 353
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
            Top = 75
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
            Left = 15
            Top = 79
            Width = 145
            Height = 17
            Alignment = taLeftJustify
            Caption = 'Preklic obve'#353#269'anja'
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
          Top = 393
          Width = 720
          Height = 154
          Align = alTop
          Caption = ' Ostali podatki  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic]
          ParentFont = False
          TabOrder = 4
          object Label3: TLabel
            Left = 5
            Top = 25
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label71: TLabel
            Left = 286
            Top = 23
            Width = 99
            Height = 16
            Caption = 'Datum v'#269'lanitve :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label38: TLabel
            Left = 5
            Top = 48
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Status odobril :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label28: TLabel
            Left = 5
            Top = 72
            Width = 100
            Height = 16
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
            Left = 478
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
            Left = 5
            Top = 100
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Opomba :'
            FocusControl = OPOMBA
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton3: TSpeedButton
            Left = 499
            Top = 96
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
          object Label15: TLabel
            Left = 5
            Top = 124
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = #352'tevilo bivanj :'
            FocusControl = DBEdit1
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label16: TLabel
            Left = 282
            Top = 124
            Width = 43
            Height = 16
            Caption = 'EM'#352'O :'
            FocusControl = DBEdit2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label35: TLabel
            Left = 527
            Top = 26
            Width = 109
            Height = 16
            Caption = 'Dodatne ponudbe :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object SpeedButton2: TSpeedButton
            Left = 646
            Top = 22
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
            TabOrder = 2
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
            TabOrder = 3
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
            TabOrder = 4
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
            TabOrder = 5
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
            TabOrder = 6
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
            TabOrder = 7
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
            TabOrder = 8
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
            TabOrder = 9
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
            TabOrder = 10
            Text = 'edPromet'
          end
        end
        object pnlOpom: TPanel
          Left = 0
          Top = 691
          Width = 720
          Height = 60
          Align = alTop
          BevelOuter = bvLowered
          TabOrder = 8
          object Label25: TLabel
            Left = 17
            Top = 8
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Vstopno mesto :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label27: TLabel
            Left = 17
            Top = 30
            Width = 131
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Veljavnost vizuma :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object DBEdit8: TDBEdit
            Left = 240
            Top = 0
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
            Left = 167
            Top = 25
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
            Top = 25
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
            Top = 25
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
            Left = 167
            Top = 0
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
          Left = 490
          Top = 10
          Width = 211
          Height = 113
          BevelInner = bvRaised
          BevelWidth = 2
          TabOrder = 5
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
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'TabSheet2'
      object ScrollBox2: TScrollBox
        Left = 0
        Top = 0
        Width = 741
        Height = 792
        Align = alClient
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
          Width = 737
          Height = 52
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          OnEnter = NAZIVEnter
          OnExit = edPriimekImeExit
          object Label39: TLabel
            Left = 111
            Top = 5
            Width = 55
            Height = 16
            Caption = 'Priimek :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label40: TLabel
            Left = 138
            Top = 29
            Width = 33
            Height = 16
            Caption = 'Ime :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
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
            OnExit = DBEdit12Exit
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
            OnExit = DBEdit13Exit
            OnKeyPress = DBEdit13KeyPress
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 737
          Height = 39
          Align = alTop
          TabOrder = 1
          object Label41: TLabel
            Left = 65
            Top = 9
            Width = 96
            Height = 16
            Caption = 'Priimek in ime :'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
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
          Top = 145
          Width = 737
          Height = 643
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 3
          object GroupBox1: TGroupBox
            Left = 0
            Top = 134
            Width = 737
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
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label47: TLabel
              Left = 10
              Top = 73
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Po'#353'ta :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label48: TLabel
              Left = 10
              Top = 47
              Width = 98
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Dr'#382'ava :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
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
              Left = 485
              Top = 48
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
              Left = 484
              Top = 23
              Width = 55
              Height = 16
              Alignment = taRightJustify
              AutoSize = False
              Caption = 'Telefon :'
              FocusControl = DBEdit24
            end
            object Label73: TLabel
              Left = 484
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
              Top = 70
              Width = 70
              Height = 24
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'NAS_POSTA'
              DataSource = dmGosti.dsGosti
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
              TabOrder = 6
            end
            object DBEdit22: TDBEdit
              Left = 546
              Top = 20
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'TEL'
              DataSource = dmGosti.dsGosti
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
              TabOrder = 5
              OnExit = DBEdit23Exit
            end
            object DBEdit24: TDBEdit
              Left = 546
              Top = 45
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'TEL_GSM'
              DataSource = dmGosti.dsGosti
              TabOrder = 8
              OnExit = DBEdit24Exit
            end
            object DBEdit35: TDBEdit
              Left = 545
              Top = 70
              Width = 150
              Height = 24
              Color = clInfoBk
              DataField = 'FAX'
              DataSource = dmGosti.dsGosti
              TabOrder = 9
              OnExit = DBEdit35Exit
            end
          end
          object GroupBox2: TGroupBox
            Left = 0
            Top = 54
            Width = 737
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label44: TLabel
              Left = 400
              Top = 23
              Width = 75
              Height = 16
              Caption = 'Kraj rojstva :'
              FocusControl = DBEdit15
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Tahoma'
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
            Height = 321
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label56: TLabel
              Left = 464
              Top = 97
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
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
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnExit = DBEdit25Exit
            end
            object DBEdit26: TcxDBTextEdit
              Left = 110
              Top = 45
              DataBinding.DataField = 'KREDIT_KARD'
              DataBinding.DataSource = dmGosti.dsGosti
              Properties.PasswordChar = '*'
              TabOrder = 2
              OnEnter = DBEdit26Enter
              OnExit = DBEdit26Exit
              Width = 345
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
                Width = 112
                Height = 16
                Caption = 'Po'#353'iljanje sporo'#269'il :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label60: TLabel
                Left = 11
                Top = 63
                Width = 141
                Height = 16
                Alignment = taRightJustify
                Caption = 'Po'#353'iljanje sporo'#269'il prek :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label68: TLabel
                Left = 260
                Top = 13
                Width = 76
                Height = 16
                Caption = 'Tip obrazca :'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Tahoma'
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
                CalendarAttributes.Font.Name = 'Tahoma'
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
            Width = 243
            Height = 321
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
              TabOrder = 0
              OnExit = clbTipiExit
            end
            object Panel10: TPanel
              Left = 2
              Top = 257
              Width = 239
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
                Font.Name = 'Tahoma'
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
            Top = 610
            Width = 737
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
              Font.Name = 'Tahoma'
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
            Width = 737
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
              Font.Name = 'Tahoma'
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
          Top = 91
          Width = 737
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
            Font.Name = 'Tahoma'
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
            Font.Name = 'Tahoma'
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
            Font.Name = 'Tahoma'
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
            Font.Name = 'Tahoma'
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
            Font.Name = 'Tahoma'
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
    Width = 749
    Height = 12
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 4
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 862
    Width = 749
    Height = 19
    Panels = <>
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 832
    Width = 749
    Height = 30
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object btnOpomba: TSpeedButton
      Left = 653
      Top = 1
      Width = 95
      Height = 28
      Align = alRight
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000C40E0000C40E0000000100000001000000000000FFFF
        FF00C3757500CD7E7E00E1919100F6A6A600E79C9C00E9A0A000EAA3A300FFB3
        B300E4A1A000ECA7A700EFACAC00EFADAD00F4B6B600F3B5B500B3686600C477
        7400F2B5B200A95B5500E8979000C8746A00CF877F00CE898200E7A39C00EECB
        C60091453800CF736300B5625000ECB3A6009C786F00FBD3C900F1D3CC009C46
        2F009D543F009A554200C36B5400F5C8BC00933F2600AF766300EBAF9C00F0C3
        B500A7614700DFA79300EFB39B00C89A8700F6CBBA00FBD6C800E3C4B700DBB6
        A600F2E5DF00F9F2EF0086533A00A673590096695300976A5400A77B6500CC99
        7F00D2A58F009A7B6B00D9B29F00DFBFAF00FBD9C800E5CCBF00918B8800F8D5
        C200ECD9CF00C9896000F2C8AE00B96D3A00C06D3000D3936000C9906300945A
        2400F5D3B300F8DDC000DC760000F6DCBC00F8DDBE00967C5900F4940A00FDEB
        D200F9A92D00FFF9EE00FFC75C00F7C35E00F9E4BD00FFF7E400FFE29300C2B4
        8F00FDEDBE00FCF1C5008B750000A4A676006E8800007A97050099B35D00AAC6
        7F00729A4C00749D50003295180026850F0032932000399924003B9D2A003CA3
        2C003FAF300035A02900309E2B000C9708000E9A0A00109F100040B340007FCC
        7F00AFDFAF0043BF48003BBF44001DB630001AB32E0078E689006EE6840073EC
        8D0065EC85003BD3610041D9670048E171004EE777007BFFA40061FA940068FF
        9A00BFBFBF00ADADAD009999990094949400909090008E8E8E007E7E7E007878
        7800737373000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000010101727171
        72010101333834363D01010101707576700101013787868A3B32010101707C7B
        700101434986838885397270706F7E7D6F70645C4C4F8289843A7174787A8180
        7D7B765E505559403533717377797F817E7C755F545852453301726B656D797A
        6E666C605852463301013F1A2B6A7778694B0A1E48473301010127165A677374
        6812411B3201010101012620576162635D0F2F053F01010101012101532C1D08
        0D0E1F093A01010101012319514A18070C0F3E143F01010101012D105B280406
        0B2E25240101010101013322174D56444E29153001010101010101322A130203
        111C31010101010101010101014239393C330101010101010101}
      ParentFont = False
      OnClick = btnOpombaClick
      ExplicitLeft = 695
      ExplicitTop = 0
      ExplicitHeight = 25
    end
    object btnOk: TBitBtn
      Left = 270
      Top = 3
      Width = 100
      Height = 24
      Caption = 'OK'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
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
      ModalResult = 1
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TBitBtn
      Left = 370
      Top = 3
      Width = 100
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
      OnClick = btnCancelClick
    end
    object Button1: TBitBtn
      Left = 533
      Top = 3
      Width = 90
      Height = 24
      Caption = 'Prijavnica'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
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
      ParentFont = False
      TabOrder = 2
      OnClick = Button1Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 748
    Height = 33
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
    object Label1: TLabel
      Left = 23
      Top = 8
      Width = 88
      Height = 16
      Alignment = taRightJustify
      Caption = #352'tevilka gosta :'
      FocusControl = GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object btn_IR: TSpeedButton
      Left = 420
      Top = 5
      Width = 125
      Height = 25
      Caption = 'Igralni'#353'ka recepcija'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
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
      Left = 538
      Top = 5
      Width = 91
      Height = 25
      Caption = 'CRM - prijava'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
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
      Left = 629
      Top = 5
      Width = 91
      Height = 25
      Caption = 'CRM - rez.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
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
      Left = 546
      Top = 5
      Width = 139
      Height = 25
      Caption = 'Seznam dokumentov'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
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
    object Label12: TLabel
      Left = 237
      Top = 8
      Width = 40
      Height = 16
      Caption = 'ID SF :'
      FocusControl = DBEdit32
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object btnSFgost: TSpeedButton
      Left = 381
      Top = 2
      Width = 30
      Height = 30
      Hint = 'Odpiranje stranke v aplikaciji Salesforce'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        00000409183F0C194081070F2764000000360000003600000036000000360000
        0036000000360000003600000036000000360000003600000020030303060F0F
        0F212C4BA5FF355DAFFF2142ABFFDCDCDCFFD8D8D8FFD4D4D4FFD2D2D2FFD1D1
        D1FFD3D3D3FFD1D1D1FFCBCBCBFFCDCDCDFFC7C7C7FF000000362525252EC3C3
        C3F4C4C6CAFFC0C6CCFF2143ACFFFDFDFDFFFBFBFBFFF8F8F8FFF4F4F4FFEDED
        EDFFD5D5D5FFE9E9E9FFFFFFFFFFFFFFFFFFFFFFFFFF00000036030303064343
        43606379B3FF618FBFFF2246AEFFFAFAFAFFF4F7F9FFDAE2E8FF85807DFF696A
        6AFF636363FF595959FF636363FF6F6B66FFD5DCE2FF080C11452525252EC3C3
        C3F4C4C6CAFFC0C6CCFF2249AEFFFAFAFAFF7FB4E9FF4D7CAAFF6B625AFF8888
        88FF818181FF5B5B5BFF8A8A8AFF68615BFF46627DFF4381C0DD030303064343
        4360647CB3FF6392C1FF234BAFFFF9F9F9FF4190DEFF84A4C1FF88827DFF7172
        72FF545455FF515151FF5B5C5CFF68625FFF8597A5FF3F8CDBFD2525252EC3C3
        C3F4C4C6CAFFC0C6CDFF234EB1FFFAFAFAFFBDBDBDFF868484FF636363FF5354
        54FF9D9A97FFBCB8B4FF4D4D4DFF616161FF6B6A69FF23222197030303064343
        4360657FB5FF6494C2FF2451B2FFFAFAFAFFF8F8F8FFA67F64FF524E4BFF8884
        7EFF607283FF60778FFF736E6BFF6A6865FF8D8D8EFF000000372525252EC3C3
        C3F4C4C6CAFFC0C7CDFF2552B2FFFBFBFBFFFAFAFAFFF8F8F8FF96918FFF6897
        C5FFA8D4F5FFB0D7F7FF84B3DDFF6B727AFFE4E4E4F400000033030303064343
        43606682B5FF6596C3FF2555B4FFFAFAFAFFFAFAFAFFE0A276FF646979FFB1D3
        EDFFB3D7F6FF95C1EBFFB3D5EFFF5C85ADFFF4F4F4FD000000362525252EC3C3
        C3F4C4C6CAFFC0C7CDFF2656B5FFF9F9F9FFF9F9F9FFE1A378FF3C5276FF3E64
        89FF4E75A0FF1F4671FF305479FF224264FFF5F6F6FF00000036030303064343
        43606783B7FF6699C4FF2659B7FFF8F8F8FFF8F8F8FFE1A57AFF807575FF194D
        88FF134A81FF194D83FF0E3D6DFF4F5E70FFFAFAFAFF000000362525252EC3C3
        C3F4C4C7CAFFC0C7CDFF265BB7FFF7F7F7FFF7F7F7FFF7F7F7FFEDEDEDFF6D7D
        92FF164B8BFF174983FF435B78FFD8D8D9FFFAFAFAFF00000036030303064343
        43606787B9FF679AC5FF275EB8FFF7F7F7FFF7F7F7FFF7F7F7FFF7F7F7FFF5F5
        F5FFF4F4F4FFF4F4F4FFF4F4F4FFF2F2F2FFFBFBFBFF000000362525252EC3C3
        C3F4C4C7CAFFC1C7CDFF275FB8FFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFC
        FCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFFFCFCFCFF00000036000000003A3A
        3A48648BC2FF4978BEFF2861BAFF000000360000003600000036000000360000
        0036000000360000003600000036000000360000003600000020}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSFgostClick
    end
    object GOST_ID: TDBEdit
      Left = 126
      Top = 5
      Width = 99
      Height = 24
      TabStop = False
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
    end
    object DBEdit32: TDBEdit
      Left = 282
      Top = 5
      Width = 99
      Height = 24
      TabStop = False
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
