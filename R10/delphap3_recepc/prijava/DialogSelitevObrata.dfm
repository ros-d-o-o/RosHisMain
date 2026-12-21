object dlgSelitevObrata: TdlgSelitevObrata
  Left = 5
  Top = 4
  Caption = 'Selitev Obrata'
  ClientHeight = 596
  ClientWidth = 784
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 784
    Height = 34
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 780
    object Label1: TLabel
      Left = 48
      Top = 6
      Width = 96
      Height = 16
      Caption = #352'tevilka prijave :'
      FocusControl = PRIJAVA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object PRIJAVA_ID: TDBEdit
      Left = 155
      Top = 3
      Width = 97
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
    Top = 34
    Width = 784
    Height = 516
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 780
    ExplicitHeight = 515
    object Label23: TLabel
      Left = 57
      Top = 333
      Width = 108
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
      Left = 57
      Top = 357
      Width = 108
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
    object Label22: TLabel
      Left = 57
      Top = 383
      Width = 108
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
    object Label25: TLabel
      Left = 57
      Top = 407
      Width = 108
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
      Left = 736
      Top = 407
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
      Left = 57
      Top = 435
      Width = 108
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
      Left = 736
      Top = 435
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
    object Label27: TLabel
      Left = 57
      Top = 457
      Width = 108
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
    object ov3: TLabel
      Left = 736
      Top = 457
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
    object Label30: TLabel
      Left = 622
      Top = 288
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
    object Label33: TLabel
      Left = 57
      Top = 482
      Width = 108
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
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 780
      Height = 137
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 776
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 256
        Height = 135
        Align = alLeft
        BevelOuter = bvNone
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label2: TLabel
          Left = 32
          Top = 3
          Width = 88
          Height = 16
          Caption = #352'tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 152
          Top = 3
          Width = 98
          Height = 24
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          TabOrder = 0
        end
      end
      object Panel3: TPanel
        Left = 257
        Top = 1
        Width = 522
        Height = 135
        Align = alClient
        BevelOuter = bvLowered
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        ExplicitWidth = 518
        object Label3: TLabel
          Left = 11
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
          Left = 11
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
          Left = 11
          Top = 57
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
          Left = 11
          Top = 85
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
          Left = 11
          Top = 106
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
        object podatki1: TEdit
          Left = 134
          Top = 3
          Width = 360
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Text = 'PODATKI1'
        end
        object podatki2: TEdit
          Left = 134
          Top = 29
          Width = 360
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          Text = 'podatki2'
        end
        object podatki3: TEdit
          Left = 134
          Top = 55
          Width = 360
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          Text = 'podatki3'
        end
        object podatki4: TEdit
          Left = 134
          Top = 80
          Width = 360
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          Text = 'podatki4'
        end
        object podatki5: TEdit
          Left = 134
          Top = 106
          Width = 360
          Height = 24
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          Text = 'podatki5'
        end
      end
    end
    object Panel5: TPanel
      Left = 0
      Top = 137
      Width = 780
      Height = 187
      Align = alTop
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitWidth = 776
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
        Left = 336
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
        Top = 81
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
      object prihodOd: TLabel
        Left = 16
        Top = 106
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
      object Label12: TLabel
        Left = 119
        Top = 105
        Width = 46
        Height = 16
        Caption = 'Datum :'
        FocusControl = DAT_PRI
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label19: TLabel
        Left = 16
        Top = 131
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
      object Label13: TLabel
        Left = 119
        Top = 131
        Width = 46
        Height = 16
        Caption = 'Datum :'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 57
        Top = 157
        Width = 108
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Obrat :'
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
        Width = 74
        Height = 24
        DataField = 'REZERVACIJA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 0
      end
      object POSTAVKA_ID: TDBEdit
        Left = 416
        Top = 3
        Width = 74
        Height = 24
        DataField = 'POSTAVKA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 1
      end
      object SKUPINA_ID: TDBEdit
        Left = 176
        Top = 28
        Width = 74
        Height = 24
        DataField = 'SKUPINA_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 2
        OnChange = SKUPINA_IDChange
      end
      object skupina: TEdit
        Left = 278
        Top = 28
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 3
        Text = 'skupina'
      end
      object TIP_GOST_ID: TDBEdit
        Left = 176
        Top = 53
        Width = 74
        Height = 24
        DataField = 'TIP_GOST_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 4
        OnChange = TIP_GOST_IDChange
      end
      object tip_gosta: TEdit
        Left = 278
        Top = 53
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 5
        Text = 'tip_gosta'
      end
      object TIP_PROGRAM_ID: TDBEdit
        Left = 176
        Top = 78
        Width = 74
        Height = 24
        DataField = 'TIP_PROGRAM_ID'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 6
        OnChange = TIP_PROGRAM_IDChange
      end
      object tip_program: TEdit
        Left = 278
        Top = 78
        Width = 363
        Height = 24
        Enabled = False
        TabOrder = 7
        Text = 'tip_program'
      end
      object DAT_PRI: TDBEdit
        Left = 176
        Top = 103
        Width = 74
        Height = 24
        AutoSelect = False
        DataField = 'DAT_PRI'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 8
      end
      object DAT_ODH: TDBEdit
        Left = 176
        Top = 128
        Width = 74
        Height = 24
        AutoSelect = False
        DataField = 'DAT_ODH'
        DataSource = dmPrijave.dsPrijave
        TabOrder = 9
      end
    end
    object TIP_PROSTOR_ID: TEdit
      Left = 176
      Top = 330
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Text = 'TIP_PROSTOR_ID'
      OnChange = TIP_PROSTOR_IDChange
    end
    object TIPPROSTORA: TEdit
      Left = 278
      Top = 330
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
      Text = 'TIPPROSTORA'
    end
    object PROSTOR_ID: TEdit
      Left = 176
      Top = 354
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = 'PROSTOR_ID'
      OnExit = PROSTOR_IDExit
      OnKeyDown = PROSTOR_IDKeyDown
    end
    object VALUTA_ID: TEdit
      Left = 176
      Top = 380
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Text = 'VALUTA_ID'
      OnChange = VALUTA_IDChange
      OnExit = VALUTA_IDExit
      OnKeyDown = VALUTA_IDKeyDown
    end
    object VALUTA: TEdit
      Left = 278
      Top = 380
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Text = 'VALUTA'
    end
    object STORITEV_ID: TEdit
      Left = 176
      Top = 404
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Text = 'STORITEV_ID'
      OnChange = STORITEV_IDChange
      OnExit = STORITEV_IDExit
      OnKeyDown = STORITEV_IDKeyDown
    end
    object STORITEV: TEdit
      Left = 278
      Top = 404
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Text = 'STORITEV'
    end
    object CenaStoritve_B: TEdit
      Left = 654
      Top = 404
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      Text = 'CenaStoritve_B'
    end
    object DAJATEV1_ID: TEdit
      Left = 176
      Top = 432
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      Text = 'DAJATEV1_ID'
      OnChange = DAJATEV1_IDChange
      OnExit = DAJATEV1_IDExit
      OnKeyDown = DAJATEV1_IDKeyDown
    end
    object DAJATEV1: TEdit
      Left = 278
      Top = 432
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Text = 'DAJATEV1'
    end
    object CenaDajatve1: TEdit
      Left = 654
      Top = 432
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Text = 'CenaDajatve1'
    end
    object DAJATEV2_ID: TEdit
      Left = 176
      Top = 454
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      Text = 'DAJATEV2_ID'
      OnChange = DAJATEV2_IDChange
      OnExit = DAJATEV2_IDExit
      OnKeyDown = DAJATEV2_IDKeyDown
    end
    object DAJATEV2: TEdit
      Left = 278
      Top = 454
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 15
      Text = 'DAJATEV2'
    end
    object CenaDajatve2: TEdit
      Left = 654
      Top = 454
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      Text = 'CenaDajatve2'
    end
    object KOLICINA: TEdit
      Left = 724
      Top = 288
      Width = 26
      Height = 24
      Enabled = False
      TabOrder = 17
      Text = 'KOLICINA'
      Visible = False
    end
    object cbObrat: TComboBox
      Left = 176
      Top = 291
      Width = 255
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = 'cbObrat'
      OnChange = cbObratChange
    end
    object cbObroki: TComboBox
      Left = 176
      Top = 479
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 18
      Text = 'cbObroki'
      Items.Strings = (
        '-- --'
        'BB'
        'HB - K'
        'HB - V'
        'FB')
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 577
    Width = 784
    Height = 19
    Panels = <>
    ExplicitTop = 576
    ExplicitWidth = 780
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 550
    Width = 784
    Height = 27
    Align = alBottom
    Caption = 'pnlButtons'
    TabOrder = 3
    ExplicitTop = 549
    ExplicitWidth = 780
    object btnOk: TBitBtn
      Left = 320
      Top = 2
      Width = 100
      Height = 22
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
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnOkClick
    end
    object btnCancel: TBitBtn
      Left = 440
      Top = 2
      Width = 100
      Height = 22
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      Kind = bkCancel
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 1
    end
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,OBRAT_ID,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Left = 664
    Top = 156
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlRacunRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
    end
    object sqlRacunDATUM_RACUNA: TDateTimeField
      FieldName = 'DATUM_RACUNA'
    end
    object sqlRacunZNESEK_RACUNA: TFloatField
      FieldName = 'ZNESEK_RACUNA'
    end
    object sqlRacunDOLG_RACUNA: TFloatField
      FieldName = 'DOLG_RACUNA'
    end
    object sqlRacunVR_PROC_POPUST_1: TFloatField
      FieldName = 'VR_PROC_POPUST_1'
    end
    object sqlRacunVR_PROC_POPUST_2: TFloatField
      FieldName = 'VR_PROC_POPUST_2'
    end
    object sqlRacunVR_PROC_POPUST_3: TFloatField
      FieldName = 'VR_PROC_POPUST_3'
    end
    object sqlRacunVR_PROC_POPUST_4: TFloatField
      FieldName = 'VR_PROC_POPUST_4'
    end
    object sqlRacunZNESEK_POPUST_1: TFloatField
      FieldName = 'ZNESEK_POPUST_1'
    end
    object sqlRacunZNESEK_POPUST_2: TFloatField
      FieldName = 'ZNESEK_POPUST_2'
    end
    object sqlRacunZNESEK_POPUST_3: TFloatField
      FieldName = 'ZNESEK_POPUST_3'
    end
    object sqlRacunZNESEK_POPUST_4: TFloatField
      FieldName = 'ZNESEK_POPUST_4'
    end
    object sqlRacunHOTEL_PROST: TFloatField
      FieldName = 'HOTEL_PROST'
    end
    object sqlRacunOBRAT_ID: TFloatField
      FieldName = 'OBRAT_ID'
    end
  end
  object sqlRacunPrij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUN_PRIJAVE'
      'where STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 720
    Top = 156
    ParamData = <
      item
        Name = 'Prijava'
        DataType = ftInteger
      end>
    object sqlRacunPrijRACUN_ID: TFloatField
      FieldName = 'RACUN_ID'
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
    Left = 664
    Top = 212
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
end
