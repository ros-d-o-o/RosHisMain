object dlgPrijavaDogodka: TdlgPrijavaDogodka
  Left = 97
  Top = 79
  Caption = 'Prijava dogodka'
  ClientHeight = 492
  ClientWidth = 750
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
    Width = 750
    Height = 34
    Align = alTop
    BevelOuter = bvNone
    Color = 12477460
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 746
    object Label1: TLabel
      Left = 72
      Top = 12
      Width = 92
      Height = 16
      Caption = #352'tevilka prijave:'
      FocusControl = PRIJAVA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object PRIJAVA_ID: TDBEdit
      Left = 170
      Top = 6
      Width = 86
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
    Width = 750
    Height = 404
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 746
    ExplicitHeight = 403
    object Label23: TLabel
      Left = 55
      Top = 222
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip prostora:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 56
      Top = 253
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prostor:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 56
      Top = 281
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valuta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 56
      Top = 312
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object ov1: TLabel
      Left = 711
      Top = 312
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
      Left = 588
      Top = 177
      Width = 90
      Height = 16
      Caption = 'Koli'#269'ina paketa:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label8: TLabel
      Left = 10
      Top = 42
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = #352'tevilka rezervacije:'
      FocusControl = REZERVACIJA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 283
      Top = 42
      Width = 49
      Height = 16
      Alignment = taRightJustify
      Caption = 'Dolo'#269'ilo:'
      FocusControl = POSTAVKA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 10
      Top = 73
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Skupina:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 10
      Top = 101
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip gosta:'
      FocusControl = TIP_GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 11
      Top = 133
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip programa:'
      FocusControl = TIP_PROGRAM_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object prihodOd: TLabel
      Left = 9
      Top = 163
      Width = 46
      Height = 16
      Caption = 'Prihod:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 121
      Top = 163
      Width = 42
      Height = 16
      Caption = 'Datum:'
      FocusControl = DAT_PRI
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 11
      Top = 193
      Width = 46
      Height = 16
      Caption = 'Odhod:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 121
      Top = 193
      Width = 42
      Height = 16
      Caption = 'Datum:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 59
      Top = 343
      Width = 105
      Height = 20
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
    object Label38: TLabel
      Left = 60
      Top = 373
      Width = 105
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prodajnik:'
      FocusControl = edProdajnik
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label39: TLabel
      Left = 464
      Top = 42
      Width = 54
      Height = 16
      Alignment = taRightJustify
      Caption = 'Pogodba:'
      FocusControl = DBEdit3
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
      Width = 746
      Height = 33
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 742
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 256
        Height = 31
        Align = alLeft
        BevelOuter = bvNone
        Enabled = False
        TabOrder = 0
        object Label2: TLabel
          Left = 78
          Top = 7
          Width = 84
          Height = 16
          Caption = #352'tevilka gosta:'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 168
          Top = 3
          Width = 86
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
        end
      end
      object Panel3: TPanel
        Left = 257
        Top = 1
        Width = 488
        Height = 31
        Align = alClient
        BevelOuter = bvLowered
        Enabled = False
        TabOrder = 1
        ExplicitWidth = 484
        object Label3: TLabel
          Left = 22
          Top = 6
          Width = 54
          Height = 20
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Naziv:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object podatki1: TEdit
          Left = 82
          Top = 3
          Width = 393
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          MaxLength = 50
          ParentFont = False
          TabOrder = 0
          Text = 'PODATKI1'
          OnEnter = podatki1Enter
          OnExit = podatki1Exit
          OnKeyDown = podatki1KeyDown
        end
      end
    end
    object TIP_PROSTOR_ID: TEdit
      Left = 169
      Top = 220
      Width = 86
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Text = 'TIP_PROSTOR_ID'
      OnChange = TIP_PROSTOR_IDChange
      OnExit = TIP_PROSTOR_IDExit
      OnKeyDown = TIP_PROSTOR_IDKeyDown
    end
    object TIPPROSTORA: TEdit
      Left = 261
      Top = 220
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Text = 'TIPPROSTORA'
    end
    object PROSTOR_ID: TEdit
      Left = 170
      Top = 250
      Width = 86
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      Text = 'PROSTOR_ID'
      OnExit = PROSTOR_IDExit
      OnKeyDown = PROSTOR_IDKeyDown
    end
    object VALUTA_ID: TEdit
      Left = 170
      Top = 279
      Width = 86
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 15
      Text = 'VALUTA_ID'
      OnChange = VALUTA_IDChange
      OnExit = VALUTA_IDExit
      OnKeyDown = VALUTA_IDKeyDown
    end
    object VALUTA: TEdit
      Left = 262
      Top = 280
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      Text = 'VALUTA'
    end
    object STORITEV_ID: TEdit
      Left = 170
      Top = 309
      Width = 86
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 17
      Text = 'STORITEV_ID'
      OnChange = STORITEV_IDChange
      OnExit = STORITEV_IDExit
      OnKeyDown = STORITEV_IDKeyDown
    end
    object STORITEV: TEdit
      Left = 262
      Top = 310
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 18
      Text = 'STORITEV'
    end
    object CenaStoritve_B: TEdit
      Left = 631
      Top = 310
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 19
      Text = 'CenaStoritve_B'
    end
    object KOLICINA: TEdit
      Left = 684
      Top = 174
      Width = 52
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 20
      Text = 'KOLICINA'
      Visible = False
    end
    object REZERVACIJA_ID: TDBEdit
      Left = 169
      Top = 40
      Width = 86
      Height = 24
      DataField = 'REZERVACIJA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = REZERVACIJA_IDChange
      OnKeyDown = REZERVACIJA_IDKeyDown
    end
    object POSTAVKA_ID: TDBEdit
      Left = 338
      Top = 40
      Width = 100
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
      TabOrder = 2
    end
    object SKUPINA_ID: TDBEdit
      Left = 169
      Top = 70
      Width = 86
      Height = 24
      DataField = 'SKUPINA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnChange = SKUPINA_IDChange
      OnExit = SKUPINA_IDExit
      OnKeyDown = SKUPINA_IDKeyDown
    end
    object skupina: TEdit
      Left = 261
      Top = 70
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Text = 'skupina'
    end
    object TIP_GOST_ID: TDBEdit
      Left = 169
      Top = 100
      Width = 86
      Height = 24
      DataField = 'TIP_GOST_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnChange = TIP_GOST_IDChange
      OnExit = TIP_GOST_IDExit
      OnKeyDown = TIP_GOST_IDKeyDown
    end
    object tip_gosta: TEdit
      Left = 261
      Top = 100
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
      Text = 'tip_gosta'
    end
    object TIP_PROGRAM_ID: TDBEdit
      Left = 169
      Top = 130
      Width = 86
      Height = 24
      DataField = 'TIP_PROGRAM_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnChange = TIP_PROGRAM_IDChange
      OnExit = TIP_PROGRAM_IDExit
      OnKeyDown = TIP_PROGRAM_IDKeyDown
    end
    object tip_program: TEdit
      Left = 261
      Top = 130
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
      Text = 'tip_program'
    end
    object DAT_PRI: TDBEdit
      Left = 169
      Top = 160
      Width = 86
      Height = 24
      AutoSelect = False
      DataField = 'DAT_PRI'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnEnter = DAT_PRIEnter
      OnExit = DAT_PRIExit
    end
    object DAT_ODH: TDBEdit
      Left = 169
      Top = 190
      Width = 86
      Height = 24
      AutoSelect = False
      DataField = 'DAT_ODH'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnExit = DAT_ODHExit
    end
    object DBEdit1: TDBEdit
      Left = 170
      Top = 340
      Width = 455
      Height = 24
      DataField = 'OPOMBA'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 21
    end
    object CAS_PRI: TEdit
      Left = 261
      Top = 160
      Width = 61
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 22
      Text = 'CAS_PRI'
      Visible = False
    end
    object CAS_ODH: TwwDBEdit
      Left = 261
      Top = 190
      Width = 61
      Height = 24
      AutoSelect = False
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 10
      ParentFont = False
      Picture.PictureMask = '{0#,1#,2{0,1,2,3}}:{0,1,2,3,4,5}#:00'
      TabOrder = 23
      UnboundDataType = wwDefault
      Visible = False
      WantReturns = False
      WordWrap = False
    end
    object edProdajnik: TDBEdit
      Left = 170
      Top = 370
      Width = 86
      Height = 24
      DataField = 'NOSILEC_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 24
      OnChange = edProdajnikChange
      OnExit = edProdajnikExit
      OnKeyDown = edProdajnikKeyDown
    end
    object edNazivProdajnik: TEdit
      Left = 262
      Top = 370
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 25
      Text = 'edNazivProdajnik'
    end
    object DBEdit3: TDBEdit
      Left = 524
      Top = 40
      Width = 100
      Height = 24
      DataField = 'POGODBA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = DBEdit3Exit
      OnKeyDown = DBEdit3KeyDown
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 473
    Width = 750
    Height = 19
    Panels = <>
    ExplicitTop = 472
    ExplicitWidth = 746
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 438
    Width = 750
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitTop = 437
    ExplicitWidth = 746
    DesignSize = (
      750
      35)
    object btnOpomba: TSpeedButton
      Left = 3
      Top = 4
      Width = 75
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
      OnClick = btnOpombaClick
    end
    object btnOk: TBitBtn
      Left = 585
      Top = 4
      Width = 75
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
      NumGlyphs = 2
      ParentFont = False
      TabOrder = 0
      OnClick = btnOkClick
      ExplicitLeft = 581
    end
    object btnCancel: TBitBtn
      Left = 666
      Top = 4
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
      TabOrder = 1
      ExplicitLeft = 662
    end
  end
  object sqlRacun: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID,DATUM_RACUNA,HOTEL_PROST,'
      '       ZNESEK_RACUNA,DOLG_RACUNA,'
      
        '       VR_PROC_POPUST_1,VR_PROC_POPUST_2,VR_PROC_POPUST_3,VR_PRO' +
        'C_POPUST_4,'
      
        '       ZNESEK_POPUST_1,ZNESEK_POPUST_2,ZNESEK_POPUST_3,ZNESEK_PO' +
        'PUST_4'
      'from RACUNI'
      'where (STATUS = 1 or STATUS = 2) and'
      '      PRIJAVA_ID = :Prijava')
    Left = 634
    Top = 40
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
  end
  object sqlRacunPrij: TFDQuery
    ConnectionName = 'dbRecepc'
    SQL.Strings = (
      'select RACUN_ID'
      'from RACUN_PRIJAVE'
      'where STATUS <> 3 and'
      '      PRIJAVA_ID = :Prijava'
      '')
    Left = 690
    Top = 40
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
    Left = 654
    Top = 92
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
