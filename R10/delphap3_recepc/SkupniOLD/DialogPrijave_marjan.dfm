object dlgPrijave_marjan: TdlgPrijave_marjan
  Left = 20
  Top = 95
  Width = 654
  Height = 502
  Caption = '     PRIJAVE GOSTOV'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 646
    Height = 20
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 59
      Top = 3
      Width = 78
      Height = 13
      Caption = '`tevilka prijave :'
      FocusControl = PRIJAVA_ID
    end
    object SpeedButton1: TSpeedButton
      Left = 226
      Top = 1
      Width = 100
      Height = 19
      Hint = 'Izbira gost iz seznama pripravljenih kljuev'
      Caption = 'F3 - Kljui sob'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5000555555555555577755555555555550B0555555555555F7F7555555555550
        00B05555555555577757555555555550B3B05555555555F7F557555555555000
        3B0555555555577755755555555500B3B0555555555577555755555555550B3B
        055555FFFF5F7F5575555700050003B05555577775777557555570BBB00B3B05
        555577555775557555550BBBBBB3B05555557F555555575555550BBBBBBB0555
        55557F55FF557F5555550BB003BB075555557F577F5575F5555577B003BBB055
        555575F7755557F5555550BB33BBB0555555575F555557F555555507BBBB0755
        55555575FFFF7755555555570000755555555557777775555555}
      NumGlyphs = 2
      OnClick = SpeedButton1Click
    end
    object lblF4: TLabel
      Left = 332
      Top = 5
      Width = 106
      Height = 13
      Caption = '( F4 - podatki o gostu )'
      FocusControl = PRIJAVA_ID
      Visible = False
    end
    object lblF5: TLabel
      Left = 447
      Top = 5
      Width = 99
      Height = 13
      Caption = '( F5 - vsebina gosta )'
      FocusControl = PRIJAVA_ID
      Visible = False
    end
    object PRIJAVA_ID: TDBEdit
      Left = 145
      Top = 2
      Width = 61
      Height = 21
      DataField = 'PRIJAVA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 20
    Width = 646
    Height = 455
    Align = alClient
    TabOrder = 1
    object Label8: TLabel
      Left = 10
      Top = 97
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = '`tevilka rezervacije :'
      FocusControl = REZERVACIJA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 267
      Top = 97
      Width = 56
      Height = 16
      Caption = 'Doloilo :'
      FocusControl = POSTAVKA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 10
      Top = 115
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Skupina :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 10
      Top = 134
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip gosta :'
      FocusControl = TIP_GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 86
      Top = 175
      Width = 45
      Height = 16
      Caption = 'Datum :'
      FocusControl = DAT_PRI
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 86
      Top = 193
      Width = 45
      Height = 16
      Caption = 'Datum :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 220
      Top = 175
      Width = 28
      Height = 16
      Caption = 'Ura :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label15: TLabel
      Left = 220
      Top = 193
      Width = 28
      Height = 16
      Caption = 'Ura :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label16: TLabel
      Left = 318
      Top = 175
      Width = 80
      Height = 16
      Caption = 'Prva storitev :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 306
      Top = 194
      Width = 94
      Height = 16
      Caption = 'Zadnja storitev :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object prihodOd: TLabel
      Left = 13
      Top = 175
      Width = 54
      Height = 16
      Caption = 'Prihod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 13
      Top = 193
      Width = 55
      Height = 16
      Caption = 'Odhod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 349
      Top = 235
      Width = 53
      Height = 16
      Caption = 'Zaseda :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 592
      Top = 342
      Width = 12
      Height = 16
      Caption = '%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 10
      Top = 258
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valuta :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 10
      Top = 217
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip prostora :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 10
      Top = 235
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prostor :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 10
      Top = 277
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label26: TLabel
      Left = 10
      Top = 300
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Dajatev 1 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label27: TLabel
      Left = 10
      Top = 318
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Dajatev 2 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label28: TLabel
      Left = 10
      Top = 340
      Width = 124
      Height = 17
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
    object Label29: TLabel
      Left = 10
      Top = 379
      Width = 124
      Height = 17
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
    object Label30: TLabel
      Left = 523
      Top = 236
      Width = 79
      Height = 13
      Caption = 'Koliina paketa :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ov1: TLabel
      Left = 592
      Top = 280
      Width = 17
      Height = 13
      Caption = 'SIT'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ov2: TLabel
      Left = 592
      Top = 303
      Width = 17
      Height = 13
      Caption = 'SIT'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ov3: TLabel
      Left = 592
      Top = 321
      Width = 17
      Height = 13
      Caption = 'SIT'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 278
      Top = 360
      Width = 124
      Height = 16
      Caption = 'Sprememba cenika :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 10
      Top = 152
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip programa :'
      FocusControl = TIP_PROGRAM_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 10
      Top = 399
      Width = 124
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
    object Label33: TLabel
      Left = 10
      Top = 360
      Width = 124
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Postre~ba :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 359
      Top = 258
      Width = 40
      Height = 16
      Caption = 'Cenik :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object LegaSobe: TLabel
      Left = 221
      Top = 238
      Width = 124
      Height = 13
      AutoSize = False
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 642
      Height = 93
      Align = alTop
      BevelOuter = bvNone
      Caption = 'Panel2'
      TabOrder = 0
      object Panel3: TPanel
        Left = 222
        Top = 0
        Width = 420
        Height = 93
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 0
        object Label3: TLabel
          Left = 2
          Top = 2
          Width = 92
          Height = 17
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Priimek in ime :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 2
          Top = 24
          Width = 92
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naslov :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 2
          Top = 40
          Width = 92
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Kraj :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 2
          Top = 56
          Width = 92
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Rojen :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 2
          Top = 73
          Width = 92
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Opomba :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object podatki2: TEdit
          Left = 99
          Top = 24
          Width = 308
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object podatki3: TEdit
          Left = 99
          Top = 40
          Width = 308
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object podatki4: TEdit
          Left = 99
          Top = 56
          Width = 308
          Height = 21
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object podatki5: TEdit
          Left = 99
          Top = 73
          Width = 308
          Height = 21
          TabStop = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -9
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ReadOnly = True
          TabOrder = 4
        end
        object pnlIme: TPanel
          Left = 99
          Top = 2
          Width = 308
          Height = 20
          TabOrder = 0
          OnEnter = pnlImeEnter
          OnExit = pnlImeExit
          object podatki1: TEdit
            Left = 0
            Top = 0
            Width = 308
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
            Width = 187
            Height = 21
            CharCase = ecUpperCase
            TabOrder = 0
            Text = 'EDIT1'
            OnExit = Edit1Exit
            OnKeyDown = podatki1KeyDown
          end
          object Edit2: TEdit
            Left = 190
            Top = 0
            Width = 116
            Height = 21
            CharCase = ecUpperCase
            TabOrder = 1
            Text = 'EDIT2'
            OnExit = Edit2Exit
            OnKeyDown = podatki1KeyDown
          end
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 222
        Height = 93
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 46
          Top = 2
          Width = 91
          Height = 16
          Caption = '`tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 143
          Top = 2
          Width = 60
          Height = 21
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          TabOrder = 0
          OnChange = GOST_IDChange
        end
      end
    end
    object REZERVACIJA_ID: TDBEdit
      Left = 143
      Top = 97
      Width = 60
      Height = 21
      DataField = 'REZERVACIJA_ID'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 1
      OnChange = REZERVACIJA_IDChange
      OnExit = REZERVACIJA_IDExit
      OnKeyDown = REZERVACIJA_IDKeyDown
    end
    object POSTAVKA_ID: TDBEdit
      Left = 332
      Top = 97
      Width = 60
      Height = 21
      DataField = 'POSTAVKA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 2
    end
    object skupina: TEdit
      Left = 219
      Top = 115
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 22
    end
    object tip_gosta: TEdit
      Left = 219
      Top = 134
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 23
    end
    object DAT_PRI: TDBEdit
      Left = 143
      Top = 175
      Width = 60
      Height = 21
      AutoSelect = False
      DataField = 'DAT_PRI'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 6
      OnChange = DAT_PRIChange
      OnEnter = DAT_PRIEnter
      OnExit = DAT_PRIExit
    end
    object CAS_PRI: TEdit
      Left = 260
      Top = 175
      Width = 33
      Height = 21
      Enabled = False
      TabOrder = 7
      Visible = False
    end
    object TIP_OBROK_P: TwwDBComboBox
      Left = 402
      Top = 176
      Width = 112
      Height = 21
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_P'
      DataSource = dmPrijave.dsPrijave
      DropDownCount = 4
      ItemHeight = 0
      Items.Strings = (
        'Noitev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Veerja'#9'V')
      Sorted = False
      TabOrder = 8
      UnboundDataType = wwDefault
    end
    object TIP_OBROK_O: TwwDBComboBox
      Left = 402
      Top = 193
      Width = 112
      Height = 21
      ShowButton = True
      Style = csDropDownList
      MapList = True
      AllowClearKey = False
      DataField = 'TIP_OBROK_O'
      DataSource = dmPrijave.dsPrijave
      DropDownCount = 4
      ItemHeight = 0
      Items.Strings = (
        'Noitev'#9'N'
        'Zajtrk'#9'Z'
        'Kosilo'#9'K'
        'Veerja'#9'V')
      Sorted = False
      TabOrder = 11
      UnboundDataType = wwDefault
    end
    object JEZIKOVNASKUPINA: TEdit
      Left = 219
      Top = 379
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 24
    end
    object VALUTA: TEdit
      Left = 219
      Top = 258
      Width = 134
      Height = 21
      Enabled = False
      TabOrder = 25
    end
    object DAJATEV1: TEdit
      Left = 219
      Top = 300
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 27
    end
    object DAJATEV2: TEdit
      Left = 219
      Top = 318
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 28
    end
    object POPUST: TEdit
      Left = 219
      Top = 340
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 29
    end
    object STORITEV: TEdit
      Left = 219
      Top = 277
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 30
    end
    object JEZIKOVNA_SKUPINA: TEdit
      Left = 143
      Top = 379
      Width = 60
      Height = 21
      TabOrder = 39
      OnChange = JEZIKOVNA_SKUPINAChange
      OnExit = JEZIKOVNA_SKUPINAExit
      OnKeyDown = JEZIKOVNA_SKUPINAKeyDown
    end
    object VALUTA_ID: TEdit
      Left = 143
      Top = 258
      Width = 60
      Height = 21
      TabOrder = 15
      OnChange = VALUTA_IDChange
      OnExit = VALUTA_IDExit
      OnKeyDown = VALUTA_IDKeyDown
    end
    object TIP_PROSTOR_ID: TEdit
      Left = 143
      Top = 217
      Width = 60
      Height = 21
      TabOrder = 12
      OnChange = TIP_PROSTOR_IDChange
      OnExit = TIP_PROSTOR_IDExit
      OnKeyDown = TIP_PROSTOR_IDKeyDown
    end
    object PROSTOR_ID: TEdit
      Left = 143
      Top = 235
      Width = 60
      Height = 21
      TabOrder = 13
      OnExit = PROSTOR_IDExit
      OnKeyDown = PROSTOR_IDKeyDown
    end
    object STORITEV_ID: TEdit
      Left = 143
      Top = 277
      Width = 60
      Height = 21
      TabOrder = 17
      OnChange = STORITEV_IDChange
      OnExit = STORITEV_IDExit
      OnKeyDown = STORITEV_IDKeyDown
    end
    object DAJATEV1_ID: TEdit
      Left = 143
      Top = 300
      Width = 60
      Height = 21
      TabOrder = 18
      OnChange = DAJATEV1_IDChange
      OnExit = DAJATEV1_IDExit
      OnKeyDown = DAJATEV1_IDKeyDown
    end
    object DAJATEV2_ID: TEdit
      Left = 143
      Top = 318
      Width = 60
      Height = 21
      TabOrder = 19
      OnChange = DAJATEV2_IDChange
      OnExit = DAJATEV2_IDExit
      OnKeyDown = DAJATEV2_IDKeyDown
    end
    object POPUST_ID: TEdit
      Left = 143
      Top = 340
      Width = 60
      Height = 21
      TabOrder = 21
      OnChange = POPUST_IDChange
      OnExit = POPUST_IDExit
      OnKeyDown = POPUST_IDKeyDown
    end
    object POPUST_ODS: TEdit
      Left = 525
      Top = 340
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 31
      OnExit = POPUST_ODSExit
    end
    object KOLICINA: TEdit
      Left = 605
      Top = 235
      Width = 21
      Height = 21
      Enabled = False
      TabOrder = 32
    end
    object SKUPINA_ID: TDBEdit
      Left = 143
      Top = 115
      Width = 60
      Height = 21
      DataField = 'SKUPINA_ID'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 3
      OnChange = SKUPINA_IDChange
      OnExit = SKUPINA_IDExit
      OnKeyDown = SKUPINA_IDKeyDown
    end
    object CAS_ODH: TwwDBEdit
      Left = 260
      Top = 193
      Width = 33
      Height = 21
      AutoSelect = False
      Enabled = False
      MaxLength = 10
      Picture.PictureMask = '{0#,1#,2{0,1,2,3}}:{0,1,2,3,4,5}#:00'
      TabOrder = 10
      UnboundDataType = wwDefault
      Visible = False
      WantReturns = False
      WordWrap = False
    end
    object CenaStoritve_B: TEdit
      Left = 525
      Top = 277
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 33
    end
    object CenaDajatve1: TEdit
      Left = 525
      Top = 300
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 34
    end
    object CenaDajatve2: TEdit
      Left = 525
      Top = 318
      Width = 60
      Height = 21
      Enabled = False
      TabOrder = 35
    end
    object DAT_ODH: TDBEdit
      Left = 143
      Top = 193
      Width = 60
      Height = 21
      AutoSelect = False
      DataField = 'DAT_ODH'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 9
      OnExit = DAT_ODHExit
    end
    object TIP_GOST_ID: TDBEdit
      Left = 143
      Top = 134
      Width = 60
      Height = 21
      DataField = 'TIP_GOST_ID'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 4
      OnChange = TIP_GOST_IDChange
      OnExit = TIP_GOST_IDExit
      OnKeyDown = TIP_GOST_IDKeyDown
    end
    object cmbFiksnaCena: TwwDBComboBox
      Left = 402
      Top = 360
      Width = 112
      Height = 21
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
      TabOrder = 37
      UnboundDataType = wwDefault
    end
    object TIPPROSTORA: TEdit
      Left = 219
      Top = 217
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 26
    end
    object TIP_PROGRAM_ID: TDBEdit
      Left = 143
      Top = 152
      Width = 60
      Height = 21
      DataField = 'TIP_PROGRAM_ID'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 5
      OnChange = TIP_PROGRAM_IDChange
      OnExit = TIP_PROGRAM_IDExit
      OnKeyDown = TIP_PROGRAM_IDKeyDown
    end
    object tip_program: TEdit
      Left = 219
      Top = 152
      Width = 295
      Height = 21
      Enabled = False
      TabOrder = 38
    end
    object DBEdit1: TDBEdit
      Left = 143
      Top = 399
      Width = 371
      Height = 21
      DataField = 'OPOMBA'
      DataSource = dmPrijave.dsPrijave
      TabOrder = 40
    end
    object cbObroki: TComboBox
      Left = 143
      Top = 360
      Width = 60
      Height = 21
      ItemHeight = 13
      Items.Strings = (
        '-- --'
        'BB'
        'HB - K'
        'HB - V'
        'FB')
      TabOrder = 36
      Text = 'cbObroki'
    end
    object ALI_ZASEDA_LEZ: TwwDBComboBox
      Left = 402
      Top = 236
      Width = 112
      Height = 21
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
        'Le~iae'#9'D')
      Sorted = False
      TabOrder = 14
      UnboundDataType = wwDefault
    end
    object cbPogodbaID: TwwDBLookupCombo
      Left = 402
      Top = 258
      Width = 112
      Height = 21
      DropDownAlignment = taLeftJustify
      Selected.Strings = (
        'NAZIV'#9'20'#9'NAZIV'#9'F')
      LookupTable = sqlCeniki
      LookupField = 'NAZIV'
      Style = csDropDownList
      TabOrder = 16
      AutoDropDown = True
      ShowButton = True
      SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
      AllowClearKey = False
      OnChange = cbPogodbaIDChange
      OnExit = cbPogodbaIDExit
    end
    object cbPrijavnina: TComboBox
      Left = 143
      Top = 318
      Width = 60
      Height = 21
      ItemHeight = 13
      Items.Strings = (
        'NE'
        'DA')
      TabOrder = 20
      Text = 'NE'
      Visible = False
    end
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
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 664
    Top = 212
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
      'where VRSTA=0'
      '  and REC_ZDR=1'
      'order by CENIK_ID DESC')
    ValidateWithMask = True
    Left = 666
    Top = 267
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
end
