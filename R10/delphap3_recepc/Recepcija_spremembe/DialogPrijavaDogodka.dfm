object dlgPrijavaDogodka: TdlgPrijavaDogodka
  Left = 97
  Top = 79
  Width = 771
  Height = 468
  Caption = 'dlgPrijavaDogodka'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 763
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 84
      Top = 6
      Width = 78
      Height = 13
      Caption = '`tevilka prijave :'
      FocusControl = PRIJAVA_ID
    end
    object PRIJAVA_ID: TDBEdit
      Left = 171
      Top = 2
      Width = 74
      Height = 21
      DataField = 'PRIJAVA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 0
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 25
    Width = 763
    Height = 370
    Align = alClient
    TabOrder = 1
    object Label23: TLabel
      Left = 51
      Top = 226
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip prostora :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 51
      Top = 248
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Prostor :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 51
      Top = 276
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Valuta :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 51
      Top = 300
      Width = 108
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Storitev :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ov1: TLabel
      Left = 704
      Top = 304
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
    object Label30: TLabel
      Left = 608
      Top = 186
      Width = 98
      Height = 16
      Caption = 'Koliina paketa :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label8: TLabel
      Left = 6
      Top = 68
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = '`tevilka rezervacije :'
      FocusControl = REZERVACIJA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 292
      Top = 68
      Width = 70
      Height = 20
      Caption = 'Doloilo :'
      FocusControl = POSTAVKA_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 6
      Top = 90
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Skupina :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 6
      Top = 120
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip gosta :'
      FocusControl = TIP_GOST_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 6
      Top = 142
      Width = 153
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tip programa :'
      FocusControl = TIP_PROGRAM_ID
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object prihodOd: TLabel
      Left = 10
      Top = 172
      Width = 66
      Height = 20
      Caption = 'Prihod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 100
      Top = 172
      Width = 59
      Height = 20
      Caption = 'Datum :'
      FocusControl = DAT_PRI
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 10
      Top = 194
      Width = 66
      Height = 20
      Caption = 'Odhod :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 100
      Top = 194
      Width = 59
      Height = 20
      Caption = 'Datum :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 56
      Top = 338
      Width = 105
      Height = 20
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Opomba :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 759
      Height = 53
      Align = alTop
      TabOrder = 0
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 256
        Height = 51
        Align = alLeft
        BevelOuter = bvNone
        Enabled = False
        TabOrder = 0
        object Label2: TLabel
          Left = 48
          Top = 10
          Width = 112
          Height = 20
          Caption = '`tevilka gosta :'
          FocusControl = GOST_ID
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object GOST_ID: TDBEdit
          Left = 168
          Top = 10
          Width = 74
          Height = 21
          DataField = 'GOST_ID'
          DataSource = dmPrijave.dsPrijave
          Enabled = False
          TabOrder = 0
        end
      end
      object Panel3: TPanel
        Left = 257
        Top = 1
        Width = 501
        Height = 51
        Align = alClient
        BevelOuter = bvLowered
        Enabled = False
        TabOrder = 1
        object Label3: TLabel
          Left = 11
          Top = 10
          Width = 100
          Height = 20
          Alignment = taCenter
          AutoSize = False
          Caption = 'Naziv :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object podatki1: TEdit
          Left = 114
          Top = 10
          Width = 360
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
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
      Left = 170
      Top = 226
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      Text = 'TIP_PROSTOR_ID'
      OnChange = TIP_PROSTOR_IDChange
      OnExit = TIP_PROSTOR_IDExit
      OnKeyDown = TIP_PROSTOR_IDKeyDown
    end
    object TIPPROSTORA: TEdit
      Left = 260
      Top = 226
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      Text = 'TIPPROSTORA'
    end
    object PROSTOR_ID: TEdit
      Left = 170
      Top = 248
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      Text = 'PROSTOR_ID'
      OnExit = PROSTOR_IDExit
      OnKeyDown = PROSTOR_IDKeyDown
    end
    object VALUTA_ID: TEdit
      Left = 170
      Top = 276
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      Text = 'VALUTA_ID'
      OnChange = VALUTA_IDChange
      OnExit = VALUTA_IDExit
      OnKeyDown = VALUTA_IDKeyDown
    end
    object VALUTA: TEdit
      Left = 260
      Top = 276
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 15
      Text = 'VALUTA'
    end
    object STORITEV_ID: TEdit
      Left = 170
      Top = 300
      Width = 74
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      Text = 'STORITEV_ID'
      OnChange = STORITEV_IDChange
      OnExit = STORITEV_IDExit
      OnKeyDown = STORITEV_IDKeyDown
    end
    object STORITEV: TEdit
      Left = 260
      Top = 300
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 17
      Text = 'STORITEV'
    end
    object CenaStoritve_B: TEdit
      Left = 626
      Top = 300
      Width = 74
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 18
      Text = 'CenaStoritve_B'
    end
    object KOLICINA: TEdit
      Left = 710
      Top = 186
      Width = 26
      Height = 21
      Enabled = False
      TabOrder = 19
      Text = 'KOLICINA'
      Visible = False
    end
    object REZERVACIJA_ID: TDBEdit
      Left = 170
      Top = 68
      Width = 74
      Height = 24
      DataField = 'REZERVACIJA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = REZERVACIJA_IDChange
      OnKeyDown = REZERVACIJA_IDKeyDown
    end
    object POSTAVKA_ID: TDBEdit
      Left = 372
      Top = 68
      Width = 74
      Height = 21
      DataField = 'POSTAVKA_ID'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      TabOrder = 2
    end
    object SKUPINA_ID: TDBEdit
      Left = 170
      Top = 90
      Width = 74
      Height = 24
      DataField = 'SKUPINA_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnChange = SKUPINA_IDChange
      OnExit = SKUPINA_IDExit
      OnKeyDown = SKUPINA_IDKeyDown
    end
    object skupina: TEdit
      Left = 260
      Top = 90
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Text = 'skupina'
    end
    object TIP_GOST_ID: TDBEdit
      Left = 170
      Top = 120
      Width = 74
      Height = 24
      DataField = 'TIP_GOST_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnChange = TIP_GOST_IDChange
      OnExit = TIP_GOST_IDExit
      OnKeyDown = TIP_GOST_IDKeyDown
    end
    object tip_gosta: TEdit
      Left = 260
      Top = 120
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Text = 'tip_gosta'
    end
    object TIP_PROGRAM_ID: TDBEdit
      Left = 170
      Top = 142
      Width = 74
      Height = 24
      DataField = 'TIP_PROGRAM_ID'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnChange = TIP_PROGRAM_IDChange
      OnExit = TIP_PROGRAM_IDExit
      OnKeyDown = TIP_PROGRAM_IDKeyDown
    end
    object tip_program: TEdit
      Left = 260
      Top = 142
      Width = 363
      Height = 24
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Text = 'tip_program'
    end
    object DAT_PRI: TDBEdit
      Left = 170
      Top = 172
      Width = 74
      Height = 24
      AutoSelect = False
      DataField = 'DAT_PRI'
      DataSource = dmPrijave.dsPrijave
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      OnEnter = DAT_PRIEnter
      OnExit = DAT_PRIExit
    end
    object DAT_ODH: TDBEdit
      Left = 170
      Top = 194
      Width = 74
      Height = 24
      AutoSelect = False
      DataField = 'DAT_ODH'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnExit = DAT_ODHExit
    end
    object DBEdit1: TDBEdit
      Left = 170
      Top = 334
      Width = 457
      Height = 24
      DataField = 'OPOMBA'
      DataSource = dmPrijave.dsPrijave
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 20
    end
    object CAS_PRI: TEdit
      Left = 280
      Top = 175
      Width = 41
      Height = 21
      Enabled = False
      TabOrder = 21
      Text = 'CAS_PRI'
      Visible = False
    end
    object CAS_ODH: TwwDBEdit
      Left = 280
      Top = 197
      Width = 41
      Height = 21
      AutoSelect = False
      Enabled = False
      MaxLength = 10
      Picture.PictureMask = '{0#,1#,2{0,1,2,3}}:{0,1,2,3,4,5}#:00'
      TabOrder = 22
      UnboundDataType = wwDefault
      Visible = False
      WantReturns = False
      WordWrap = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 422
    Width = 763
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 395
    Width = 763
    Height = 27
    Align = alBottom
    Caption = 'pnlButtons'
    TabOrder = 3
    object btnOk: TBitBtn
      Left = 320
      Top = 2
      Width = 100
      Height = 22
      Caption = 'OK'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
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
      Left = 440
      Top = 2
      Width = 100
      Height = 22
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Kind = bkCancel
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
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 634
    Top = 40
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
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 690
    Top = 40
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
    Params.Data = {01000100075072696A61766100030400000000000000}
    Left = 634
    Top = 96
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
