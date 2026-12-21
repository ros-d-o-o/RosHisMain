object frmSprememba: TfrmSprememba
  Left = 0
  Top = 129
  Caption = 'Sprememba'
  ClientHeight = 313
  ClientWidth = 792
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 35
    Width = 792
    Height = 218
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
      Top = 0
      Width = 788
      Height = 42
      Align = alTop
      TabOrder = 0
      object Label9: TLabel
        Left = 2
        Top = 14
        Width = 100
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Sprememba'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 220
        Top = 14
        Width = 19
        Height = 16
        Caption = 'do'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 108
        Top = 14
        Width = 28
        Height = 16
        Caption = '- od'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edDatumOd: TwwDBDateTimePicker
        Left = 136
        Top = 10
        Width = 84
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        ShowButton = True
        TabOrder = 0
        DisplayFormat = 'DD.MM.YYYY'
        OnExit = edDatumOdExit
      end
      object edDatumDo: TwwDBDateTimePicker
        Left = 239
        Top = 10
        Width = 84
        Height = 24
        CalendarAttributes.Font.Charset = DEFAULT_CHARSET
        CalendarAttributes.Font.Color = clWindowText
        CalendarAttributes.Font.Height = -11
        CalendarAttributes.Font.Name = 'MS Sans Serif'
        CalendarAttributes.Font.Style = []
        Epoch = 1950
        ShowButton = True
        TabOrder = 1
        DisplayFormat = 'DD.MM.YYYY'
        OnExit = edDatumDoExit
      end
    end
    object Panel2: TPanel
      Left = 0
      Top = 42
      Width = 788
      Height = 42
      Align = alTop
      TabOrder = 1
      object Label24: TLabel
        Left = 2
        Top = 11
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Prostor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 400
        Top = 13
        Width = 54
        Height = 16
        Caption = 'Zaseda'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LegaSobe: TLabel
        Left = 220
        Top = 11
        Width = 153
        Height = 20
        AutoSize = False
        Caption = 'LegaSobe'
      end
      object PROSTOR_ID: TEdit
        Left = 136
        Top = 9
        Width = 84
        Height = 24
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
        ItemHeight = 16
        TabOrder = 1
        Text = 'ComboBox1'
        Items.Strings = (
          'Sobo'
          'Le'#382'i'#353#269'e')
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 84
      Width = 788
      Height = 63
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object Label22: TLabel
        Left = 2
        Top = 11
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Valuta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label34: TLabel
        Left = 414
        Top = 13
        Width = 40
        Height = 16
        Caption = 'Cenik'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label25: TLabel
        Left = 2
        Top = 36
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Storitev'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object ov1: TLabel
        Left = 686
        Top = 38
        Width = 21
        Height = 16
        Caption = 'SIT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 794
        Top = 38
        Width = 15
        Height = 20
        AutoSize = False
        Caption = '%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object VALUTA_ID: TEdit
        Left = 136
        Top = 9
        Width = 84
        Height = 24
        TabOrder = 0
        Text = 'VALUTA_ID'
        OnChange = VALUTA_IDChange
        OnExit = VALUTA_IDExit
        OnKeyDown = VALUTA_IDKeyDown
      end
      object VALUTA: TEdit
        Left = 239
        Top = 9
        Width = 165
        Height = 24
        Enabled = False
        TabOrder = 1
        Text = 'VALUTA'
      end
      object cbPogodbaID: TwwDBLookupCombo
        Left = 458
        Top = 9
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
        SeqSearchOptions = [ssoEnabled, ssoCaseSensitive]
        PreciseEditRegion = False
        AllowClearKey = False
        OnChange = cbPogodbaIDChange
        OnExit = cbPogodbaIDExit
      end
      object STORITEV_ID: TEdit
        Left = 136
        Top = 34
        Width = 84
        Height = 24
        TabOrder = 4
        Text = 'STORITEV_ID'
        OnChange = STORITEV_IDChange
        OnExit = STORITEV_IDExit
        OnKeyDown = STORITEV_IDKeyDown
      end
      object STORITEV: TEdit
        Left = 239
        Top = 34
        Width = 357
        Height = 24
        Enabled = False
        TabOrder = 5
        Text = 'STORITEV'
      end
      object CenaStoritve_B: TEdit
        Left = 610
        Top = 34
        Width = 74
        Height = 24
        TabStop = False
        Enabled = False
        TabOrder = 6
        Text = 'CenaStoritve_B'
        OnChange = CenaStoritve_BChange
      end
      object POGODBA_ID: TEdit
        Left = 610
        Top = 9
        Width = 74
        Height = 24
        TabStop = False
        TabOrder = 3
        Text = 'POGODBA_ID'
        OnExit = POGODBA_IDExit
        OnKeyDown = POGODBA_IDKeyDown
      end
      object edAgPopust: TEdit
        Left = 716
        Top = 34
        Width = 74
        Height = 24
        TabStop = False
        TabOrder = 7
        Text = 'AgPopust'
        OnChange = edAgPopustChange
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 147
      Width = 788
      Height = 59
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object Label28: TLabel
        Left = 2
        Top = 6
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Popust'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 596
        Top = 6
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
      object ov4: TLabel
        Left = 686
        Top = 8
        Width = 21
        Height = 16
        Caption = 'SIT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label33: TLabel
        Left = 2
        Top = 32
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Postre'#382'ba'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 318
        Top = 33
        Width = 135
        Height = 16
        Caption = 'Sprememba cenika'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object POPUST_ID: TEdit
        Left = 136
        Top = 4
        Width = 84
        Height = 24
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
        Font.Name = 'MS Sans Serif'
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
        TabOrder = 2
        Text = 'POPUST_ODS'
        OnChange = POPUST_ODSChange
        OnExit = POPUST_ODSExit
      end
      object ZnizanaCena_B: TEdit
        Left = 610
        Top = 4
        Width = 74
        Height = 24
        TabOrder = 3
        Text = 'ZnizanaCena_B'
        OnExit = ZnizanaCena_BExit
      end
      object cbObroki: TComboBox
        Left = 136
        Top = 29
        Width = 84
        Height = 24
        ItemHeight = 16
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
        ItemHeight = 16
        TabOrder = 5
        Text = 'ComboBox2'
        Items.Strings = (
          'Sprememba cene'
          'Fiksna cena')
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 294
    Width = 792
    Height = 19
    Panels = <>
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 253
    Width = 792
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BtnOK: TBitBtn
      Left = 458
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = BtnOKClick
      Glyph.Data = {
        BE060000424DBE06000000000000360400002800000024000000120000000100
        0800000000008802000000000000000000000001000000010000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A600000000000000000000000000000000000000000000000000000000000000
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
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00030303030303
        0303030303030303030303030303030303030303030303030303030303030303
        03030303030303030303030303030303030303030303FF030303030303030303
        03030303030303040403030303030303030303030303030303F8F8FF03030303
        03030303030303030303040202040303030303030303030303030303F80303F8
        FF030303030303030303030303040202020204030303030303030303030303F8
        03030303F8FF0303030303030303030304020202020202040303030303030303
        0303F8030303030303F8FF030303030303030304020202FA0202020204030303
        0303030303F8FF0303F8FF030303F8FF03030303030303020202FA03FA020202
        040303030303030303F8FF03F803F8FF0303F8FF03030303030303FA02FA0303
        03FA0202020403030303030303F8FFF8030303F8FF0303F8FF03030303030303
        FA0303030303FA0202020403030303030303F80303030303F8FF0303F8FF0303
        0303030303030303030303FA0202020403030303030303030303030303F8FF03
        03F8FF03030303030303030303030303FA020202040303030303030303030303
        0303F8FF0303F8FF03030303030303030303030303FA02020204030303030303
        03030303030303F8FF0303F8FF03030303030303030303030303FA0202020403
        030303030303030303030303F8FF0303F8FF03030303030303030303030303FA
        0202040303030303030303030303030303F8FF03F8FF03030303030303030303
        03030303FA0202030303030303030303030303030303F8FFF803030303030303
        030303030303030303FA0303030303030303030303030303030303F803030303
        0303030303030303030303030303030303030303030303030303030303030303
        0303}
      NumGlyphs = 2
    end
    object BtnCancel: TBitBtn
      Left = 552
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkCancel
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
        Font.Name = 'MS Sans Serif'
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
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 792
    Height = 35
    Align = alTop
    TabOrder = 3
    object btnOdhod: TSpeedButton
      Left = 280
      Top = 4
      Width = 141
      Height = 25
      GroupIndex = 1
      Caption = 'DATUM ODHODA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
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
      Left = 138
      Top = 4
      Width = 141
      Height = 25
      GroupIndex = 1
      Down = True
      Caption = 'SOBE / STORITVE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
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
      Left = 2
      Top = 8
      Width = 100
      Height = 16
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Sprememba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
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
    ValidateWithMask = True
    Left = 486
    Top = 5
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'MaxPogCen'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatDo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatOd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'MaxPogCen'
        ParamType = ptUnknown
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
        DataType = ftUnknown
        Name = 'VrstaStor'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Skup'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Rez'
        ParamType = ptUnknown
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
        DataType = ftInteger
        Name = 'Obrat'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Soba'
        ParamType = ptUnknown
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
end
