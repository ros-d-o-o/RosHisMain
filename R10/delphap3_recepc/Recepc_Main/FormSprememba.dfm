object frmSprememba: TfrmSprememba
  Left = 0
  Top = 129
  Caption = 'Sprememba'
  ClientHeight = 411
  ClientWidth = 825
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 35
    Width = 825
    Height = 316
    VertScrollBar.Position = 47
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Panel1: TPanel
      Left = 0
      Top = -47
      Width = 804
      Height = 42
      Align = alTop
      TabOrder = 0
      object Label9: TLabel
        Left = -7
        Top = 14
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Sprememba'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 222
        Top = 14
        Width = 16
        Height = 16
        Caption = 'do'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 96
        Top = 14
        Width = 31
        Height = 16
        Caption = '- od:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edDatumOd: TwwDBDateTimePicker
        Left = 133
        Top = 10
        Width = 87
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowButton = True
        TabOrder = 0
        DisplayFormat = 'DD.MM.YYYY'
        OnExit = edDatumOdExit
      end
      object edDatumDo: TwwDBDateTimePicker
        Left = 239
        Top = 10
        Width = 87
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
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
        OnExit = edDatumDoExit
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = -5
      Width = 804
      Height = 42
      Align = alTop
      TabOrder = 1
      object Label24: TLabel
        Left = 27
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prostor:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 400
        Top = 13
        Width = 51
        Height = 16
        Caption = 'Zaseda:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LegaSobe: TLabel
        Left = 239
        Top = 16
        Width = 153
        Height = 20
        AutoSize = False
        Caption = 'LegaSobe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object PROSTOR_ID: TEdit
        Left = 133
        Top = 12
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = 'PROSTOR_ID'
        OnExit = PROSTOR_IDExit
        OnKeyDown = PROSTOR_IDKeyDown
      end
      object ComboBox1: TComboBox
        Left = 458
        Top = 9
        Width = 138
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'ComboBox1'
        Items.Strings = (
          'Sobo'
          'Le'#382'i'#353#269'e')
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 37
      Width = 804
      Height = 85
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object Label22: TLabel
        Left = 27
        Top = 37
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Valuta:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label34: TLabel
        Left = 413
        Top = 37
        Width = 39
        Height = 16
        Caption = 'Cenik:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label25: TLabel
        Left = 27
        Top = 63
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Storitev:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ov1: TLabel
        Left = 691
        Top = 63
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
      object Label2: TLabel
        Left = 789
        Top = 63
        Width = 15
        Height = 20
        AutoSize = False
        Caption = '%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 27
        Top = 11
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prva storitev:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 395
        Top = 8
        Width = 108
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Zadnja storitev:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object VALUTA_ID: TEdit
        Left = 133
        Top = 34
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Text = 'VALUTA_ID'
        OnChange = VALUTA_IDChange
        OnExit = VALUTA_IDExit
        OnKeyDown = VALUTA_IDKeyDown
      end
      object VALUTA: TEdit
        Left = 239
        Top = 34
        Width = 138
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        Text = 'VALUTA'
      end
      object cbPogodbaID: TwwDBLookupCombo
        Left = 458
        Top = 34
        Width = 138
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'20'#9'NAZIV'#9'F')
        LookupTable = sqlCeniki
        LookupField = 'NAZIV'
        Style = csDropDownList
        ParentFont = False
        TabOrder = 4
        AutoDropDown = True
        ShowButton = True
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cbPogodbaIDChange
        OnExit = cbPogodbaIDExit
      end
      object STORITEV_ID: TEdit
        Left = 133
        Top = 59
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Text = 'STORITEV_ID'
        OnChange = STORITEV_IDChange
        OnExit = STORITEV_IDExit
        OnKeyDown = STORITEV_IDKeyDown
      end
      object STORITEV: TEdit
        Left = 239
        Top = 59
        Width = 357
        Height = 24
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        Text = 'STORITEV'
      end
      object CenaStoritve_B: TEdit
        Left = 615
        Top = 59
        Width = 74
        Height = 24
        TabStop = False
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        Text = 'CenaStoritve_B'
        OnChange = CenaStoritve_BChange
        OnExit = CenaStoritve_BExit
      end
      object POGODBA_ID: TEdit
        Left = 615
        Top = 34
        Width = 74
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Text = 'POGODBA_ID'
        OnExit = POGODBA_IDExit
        OnKeyDown = POGODBA_IDKeyDown
      end
      object edAgPopust: TEdit
        Left = 713
        Top = 59
        Width = 74
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
        Text = 'AgPopust'
        OnChange = edAgPopustChange
      end
      object cbPrvaStoritev: TComboBox
        Left = 133
        Top = 9
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TabStop = False
        Text = 'cbObroki'
        OnEnter = cbObrokiEnter
        OnExit = cbObrokiExit
        Items.Strings = (
          'Zajtrk'
          'Kosilo'
          'Ve'#269'erja'
          'No'#269'itev')
      end
      object cbZadnjaStoritev: TComboBox
        Left = 509
        Top = 6
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'cbObroki'
        OnEnter = cbObrokiEnter
        OnExit = cbObrokiExit
        Items.Strings = (
          'Zajtrk'
          'Kosilo'
          'Ve'#269'erja'
          'No'#269'itev')
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 122
      Width = 804
      Height = 58
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object Label28: TLabel
        Left = 27
        Top = 6
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Popust:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 598
        Top = 6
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
      object ov4: TLabel
        Left = 691
        Top = 6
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
      object Label33: TLabel
        Left = 27
        Top = 32
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Postre'#382'ba:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 325
        Top = 32
        Width = 126
        Height = 16
        Caption = 'Sprememba cenika:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object POPUST_ID: TEdit
        Left = 133
        Top = 4
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = 'POPUST_ID'
        OnChange = POPUST_IDChange
        OnExit = POPUST_IDExit
        OnKeyDown = POPUST_IDKeyDown
      end
      object POPUST: TEdit
        Left = 239
        Top = 4
        Width = 305
        Height = 24
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        Text = 'POPUST'
      end
      object POPUST_ODS: TEdit
        Left = 546
        Top = 4
        Width = 50
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Text = 'POPUST_ODS'
        OnChange = POPUST_ODSChange
        OnExit = POPUST_ODSExit
      end
      object ZnizanaCena_B: TEdit
        Left = 615
        Top = 5
        Width = 74
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        Text = 'ZnizanaCena_B'
        OnExit = ZnizanaCena_BExit
      end
      object cbObroki: TComboBox
        Left = 133
        Top = 29
        Width = 87
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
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
      object ComboBox2: TComboBox
        Left = 458
        Top = 29
        Width = 138
        Height = 24
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Text = 'ComboBox2'
        Visible = False
        Items.Strings = (
          'Sprememba cene'
          'Fiksna cena')
      end
    end
    object Panel7: TPanel
      Left = 0
      Top = 180
      Width = 804
      Height = 88
      Align = alTop
      BevelOuter = bvLowered
      TabOrder = 4
      object Label7: TLabel
        Left = 27
        Top = 11
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Zajtrk:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 27
        Top = 37
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Kosilo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 27
        Top = 62
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Ve'#269'erja:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object ed_Z: TEdit
        Left = 133
        Top = 7
        Width = 87
        Height = 24
        TabOrder = 0
        Text = 'edPlacnikID'
        OnExit = ed_ZExit
        OnKeyDown = ed_ZKeyDown
      end
      object edNazivZ: TEdit
        Left = 239
        Top = 7
        Width = 357
        Height = 24
        Enabled = False
        TabOrder = 1
        Text = 'edPlacnik'
      end
      object ed_K: TEdit
        Left = 133
        Top = 33
        Width = 87
        Height = 24
        TabOrder = 2
        Text = 'edPlacnikID'
        OnExit = ed_KExit
        OnKeyDown = ed_KKeyDown
      end
      object edNazivK: TEdit
        Left = 239
        Top = 33
        Width = 357
        Height = 24
        Enabled = False
        TabOrder = 3
        Text = 'edPlacnik'
      end
      object ed_V: TEdit
        Left = 133
        Top = 59
        Width = 87
        Height = 24
        TabOrder = 4
        Text = 'edPlacnikID'
        OnExit = ed_VExit
        OnKeyDown = ed_VKeyDown
      end
      object edNazivV: TEdit
        Left = 239
        Top = 59
        Width = 357
        Height = 24
        Enabled = False
        TabOrder = 5
        Text = 'edPlacnik'
      end
    end
    object Panel8: TPanel
      Left = 0
      Top = 268
      Width = 804
      Height = 44
      Align = alBottom
      TabOrder = 5
      object Label13: TLabel
        Left = 27
        Top = 12
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Opomba:'
      end
      object edtOpomba: TEdit
        Left = 133
        Top = 9
        Width = 463
        Height = 24
        TabOrder = 0
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 392
    Width = 825
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 351
    Width = 825
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      825
      41)
    object BtnOK: TBitBtn
      Left = 619
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Potrdi'
      ImageIndex = 3
      Images = frmStylesRcp.IkoneRcp
      ModalResult = 1
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BtnOKClick
    end
    object BtnCancel: TBitBtn
      Left = 700
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Prekli'#269'i'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
    object Panel6: TPanel
      Left = 1
      Top = 1
      Width = 394
      Height = 39
      TabOrder = 2
      object cbSoba: TCheckBox
        Left = 30
        Top = 12
        Width = 149
        Height = 17
        Caption = 'Obdelava cele sobe'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object cbSkupina: TCheckBox
        Left = 200
        Top = 12
        Width = 165
        Height = 17
        Caption = 'Obdelava cele skupine'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 825
    Height = 35
    Align = alTop
    Color = 12477460
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 3
    object btnOdhod: TSpeedButton
      Left = 277
      Top = 4
      Width = 141
      Height = 28
      GroupIndex = 1
      Caption = 'DATUM ODHODA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033BBBBBBBBBB
        BB33337777777777777F33BB00BBBBBBBB33337F77333333F37F33BB0BBBBBB0
        BB33337F73F33337FF7F33BBB0BBBB000B33337F37FF3377737F33BBB00BB00B
        BB33337F377F3773337F33BBBB0B00BBBB33337F337F7733337F33BBBB000BBB
        BB33337F33777F33337F33EEEE000EEEEE33337F3F777FFF337F33EE0E80000E
        EE33337F73F77773337F33EEE0800EEEEE33337F37377F33337F33EEEE000EEE
        EE33337F33777F33337F33EEEEE00EEEEE33337F33377FF3337F33EEEEEE00EE
        EE33337F333377F3337F33EEEEEE00EEEE33337F33337733337F33EEEEEEEEEE
        EE33337FFFFFFFFFFF7F33EEEEEEEEEEEE333377777777777773}
      NumGlyphs = 2
      ParentFont = False
      OnClick = btnStoritevClick
    end
    object btnStoritev: TSpeedButton
      Left = 135
      Top = 4
      Width = 141
      Height = 28
      GroupIndex = 1
      Down = True
      Caption = 'SOBE / STORITVE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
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
      ParentFont = False
      OnClick = btnStoritevClick
    end
    object Label1: TLabel
      Left = 29
      Top = 9
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Sprememba:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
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
      'order by NAZIV'
      '')
    Left = 486
    Top = 5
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
  object sqlPrijave_v_skupini: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PRIJAVA.PRIJAVA_ID,PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'
      '       PREMESTITEV.STORITEV_ID'
      'from PRIJAVA,PREMESTITEV'
      'where PREMESTITEV.VRSTA_STORITVE = :VrstaStor AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PRIJAVA.OBRAT_ID=:Obrat and'
      '      PRIJAVA.SKUPINA_ID=:Skup and'
      '      PRIJAVA.REZERVACIJA_ID=:Rez and'
      '      PRIJAVA.PRIJAVLJEN = '#39'D'#39
      '')
    Left = 566
    Top = 4
    ParamData = <
      item
        Name = 'VrstaStor'
      end
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Skup'
        DataType = ftInteger
      end
      item
        Name = 'Rez'
        DataType = ftInteger
      end>
    object sqlPrijave_v_skupiniPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_skupiniDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrijave_v_skupiniDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
    object sqlPrijave_v_skupiniSTORITEV_ID: TFloatField
      FieldName = 'STORITEV_ID'
    end
  end
  object sqlPrijave_v_sobi: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select PREMESTITEV.PRIJAVA_ID, PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH'
      'from PREMESTITEV,PRIJAVA'
      'where PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID AND'
      '      PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID AND'
      '      PREMESTITEV.OBRAT_ID = :Obrat AND'
      '      PREMESTITEV.VRSTA_STORITVE = 3 AND'
      '      PREMESTITEV.PRIJAVLJEN = '#39'D'#39' AND'
      '      PREMESTITEV.STATUS = '#39'A'#39' AND'
      '      PREMESTITEV.PROSTOR_ID = :Soba'
      '')
    Left = 676
    Top = 6
    ParamData = <
      item
        Name = 'Obrat'
        DataType = ftInteger
      end
      item
        Name = 'Soba'
        DataType = ftInteger
      end>
    object sqlPrijave_v_sobiPRIJAVA_ID: TFloatField
      FieldName = 'PRIJAVA_ID'
    end
    object sqlPrijave_v_sobiDAT_PRI: TDateTimeField
      FieldName = 'DAT_PRI'
    end
    object sqlPrijave_v_sobiDAT_ODH: TDateTimeField
      FieldName = 'DAT_ODH'
    end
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
    Left = 716
    Top = 64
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
