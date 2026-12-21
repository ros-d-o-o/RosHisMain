object frmOdjava: TfrmOdjava
  Left = 0
  Top = 96
  Width = 950
  Height = 592
  Caption = 'frmOdjava'
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MenuRacuni
  Position = poScreenCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar1: TStatusBar
    Left = 0
    Top = 527
    Width = 942
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 41
    Width = 942
    Height = 87
    Align = alTop
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 0
    object Label2: TLabel
      Left = 8
      Top = 10
      Width = 59
      Height = 16
      Caption = '`t. prijave'
      FocusControl = DBEditPRIJAVA_ID
    end
    object Label3: TLabel
      Left = 593
      Top = 38
      Width = 97
      Height = 16
      Caption = 'Obdobje rauna'
      FocusControl = DBEditDATUM_OD
    end
    object Label4: TLabel
      Left = 619
      Top = 10
      Width = 71
      Height = 16
      Caption = 'as bivanja'
      FocusControl = DBEditDATUM_DO
    end
    object Label13: TLabel
      Left = 8
      Top = 38
      Width = 59
      Height = 16
      Caption = 'Ime gosta'
      FocusControl = DBEditPRIJAVA_ID
    end
    object Label19: TLabel
      Left = 176
      Top = 10
      Width = 33
      Height = 16
      Caption = 'Soba'
      FocusControl = DBEditPRIJAVA_ID
    end
    object Label21: TLabel
      Left = 767
      Top = 38
      Width = 12
      Height = 16
      Caption = '---'
      FocusControl = DBEditDATUM_DO
    end
    object Label22: TLabel
      Left = 767
      Top = 10
      Width = 12
      Height = 16
      Caption = '---'
      FocusControl = DBEditDATUM_DO
    end
    object DBTextOpisGosta: TDBText
      Left = 20
      Top = 58
      Width = 101
      Height = 13
      AutoSize = True
      DataField = 'OpisGosta'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextSkupina: TDBText
      Left = 280
      Top = 38
      Width = 241
      Height = 16
      DataField = 'ImeSkupine'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBTextOpombaGosta: TDBText
      Left = 383
      Top = 58
      Width = 122
      Height = 13
      AutoSize = True
      DataField = 'OpombaGosta'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object OpisR_D: TDBEdit
      Left = 280
      Top = 9
      Width = 150
      Height = 22
      BorderStyle = bsNone
      Color = clBtnFace
      Ctl3D = False
      DataField = 'OpisRac_Dob'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 10
    end
    object DBEditRACUN_ID: TDBEdit
      Left = 439
      Top = 6
      Width = 60
      Height = 24
      DataField = 'RACUN_ID'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 3
    end
    object DBEditPRIJAVA_ID: TDBEdit
      Left = 72
      Top = 6
      Width = 64
      Height = 24
      DataField = 'PRIJAVA_ID'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 0
      OnExit = DBEditPRIJAVA_IDExit
      OnKeyPress = FormKeyPress
    end
    object DBEditDATUM_OD: TDBEdit
      Left = 694
      Top = 34
      Width = 70
      Height = 24
      DataField = 'DATUM_OD'
      DataSource = dmOdjava.dsRacuni
      MaxLength = 10
      TabOrder = 6
    end
    object DBEditDATUM_DO: TDBEdit
      Left = 782
      Top = 34
      Width = 70
      Height = 24
      AutoSelect = False
      DataField = 'DATUM_DO'
      DataSource = dmOdjava.dsRacuni
      MaxLength = 10
      TabOrder = 7
      OnExit = DBEditDATUM_DOExit
      OnKeyDown = DBEditDATUM_DOKeyDown
      OnKeyPress = FormKeyPress
    end
    object DBEditImeGosta: TDBEdit
      Left = 72
      Top = 34
      Width = 201
      Height = 24
      DataField = 'ImeGosta'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object DBEditSoba: TDBEdit
      Left = 224
      Top = 6
      Width = 49
      Height = 24
      DataField = 'PROSTOR_ID'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 2
    end
    object DBEditBivaOd: TDBEdit
      Left = 694
      Top = 6
      Width = 70
      Height = 24
      DataField = 'BivaOd'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 4
    end
    object DBEditBivaDo: TDBEdit
      Left = 782
      Top = 6
      Width = 70
      Height = 24
      DataField = 'BivaDo'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 5
    end
    object EditZapored: TEdit
      Left = 500
      Top = 6
      Width = 71
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object EditSoba: TEdit
      Left = 224
      Top = 6
      Width = 49
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Visible = False
      OnExit = EditSobaExit
      OnKeyDown = DBEditDATUM_DOKeyDown
      OnKeyPress = FormKeyPress
    end
    object DBEdit2: TDBEdit
      Left = 375
      Top = 6
      Width = 60
      Height = 24
      DataField = 'DOKUMENT_ID'
      DataSource = dmOdjava.dsRacuni
      TabOrder = 11
    end
    object pnlPZ: TPanel
      Left = 856
      Top = 0
      Width = 197
      Height = 59
      TabOrder = 12
      object lbl_R: TLabel
        Left = 4
        Top = 9
        Width = 58
        Height = 16
        Caption = 'PZ status:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_R_vr: TLabel
        Left = 89
        Top = 9
        Width = 16
        Height = 16
        Caption = '---'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl_K: TLabel
        Left = 4
        Top = 37
        Width = 83
        Height = 16
        Caption = 'Stanje kapljic:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object lbl_K_vr: TLabel
        Left = 89
        Top = 37
        Width = 16
        Height = 16
        Caption = '---'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object ScrolVsebina: TScrollBox
    Left = 0
    Top = 128
    Width = 942
    Height = 399
    Align = alClient
    TabOrder = 1
    object Label12: TLabel
      Left = 130
      Top = 344
      Width = 74
      Height = 16
      Caption = 'Prejanji dolg'
      FocusControl = DBEditSTARI_DOLG
    end
    object Label14: TLabel
      Left = 360
      Top = 344
      Width = 108
      Height = 16
      Caption = 'ZNESEK SKUPAJ'
      FocusControl = DBEditZNES_RAC
    end
    object Label1: TLabel
      Left = 624
      Top = 344
      Width = 29
      Height = 16
      Caption = 'Dolg'
      FocusControl = DBEditSTARI_DOLG
    end
    object pnlStoritve: TPanel
      Left = 20
      Top = 2
      Width = 656
      Height = 215
      Caption = 'pnlStoritve'
      TabOrder = 0
      object Label15: TLabel
        Left = 40
        Top = 6
        Width = 80
        Height = 16
        Caption = 'Naziv storitev'
        FocusControl = DBEditPOPUST_ID_1
      end
      object Label16: TLabel
        Left = 328
        Top = 6
        Width = 47
        Height = 16
        Caption = 'Koliina'
        FocusControl = DBEditPOPUST_ID_1
      end
      object Label17: TLabel
        Left = 424
        Top = 6
        Width = 32
        Height = 16
        Caption = 'Cena'
        FocusControl = DBEditPOPUST_ID_1
      end
      object Label18: TLabel
        Left = 504
        Top = 6
        Width = 45
        Height = 16
        Caption = 'Znesek'
        FocusControl = DBEditPOPUST_ID_1
      end
      object lblDatum: TLabel
        Left = 576
        Top = 6
        Width = 39
        Height = 16
        Caption = 'Datum'
        FocusControl = DBEditPOPUST_ID_1
      end
      object grdStoritev: TDBGrid
        Left = 25
        Top = 25
        Width = 614
        Height = 160
        DataSource = dmOdjava.dsRacuni_stor
        Options = [dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -13
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDrawColumnCell = grdStoritevDrawColumnCell
        OnDblClick = grdStoritevDblClick
        OnEnter = grdStoritevEnter
        OnKeyDown = pnlRacunKeyDown
        Columns = <
          item
            FieldName = 'NazivStoritve'
            Width = 266
          end
          item
            FieldName = 'KOLICINA'
            Width = 70
          end
          item
            FieldName = 'CENA_SIT'
            Title.Caption = 'Cena'
            Width = 86
          end
          item
            FieldName = 'ZnesekStoritve'
            Width = 86
          end
          item
            FieldName = 'DATUM'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Title.Caption = 'Datum'
            Width = 100
          end
          item
            FieldName = 'StrMesto'
          end
          item
            FieldName = 'VRED_CRM'
            Title.Caption = 'Vred. kapljic'
            Width = 68
          end>
      end
      object DBEditSkupajStoritve: TDBEdit
        Left = 464
        Top = 186
        Width = 90
        Height = 24
        DataField = 'SkupajStoritve'
        DataSource = dmOdjava.dsRacuni
        Enabled = False
        TabOrder = 1
        OnKeyDown = pnlRacunKeyDown
      end
    end
    object pnlPopusti: TPanel
      Left = 20
      Top = 218
      Width = 656
      Height = 121
      TabOrder = 1
      object Label5: TLabel
        Left = 40
        Top = 4
        Width = 83
        Height = 16
        Caption = 'Vrsta popusta'
        FocusControl = DBEditPOPUST_ID_1
      end
      object Label6: TLabel
        Left = 304
        Top = 4
        Width = 46
        Height = 16
        Caption = 'Procent'
        FocusControl = DBEditPROC_POP_1
      end
      object Label8: TLabel
        Left = 392
        Top = 4
        Width = 67
        Height = 16
        Caption = 'Zneskovno'
        FocusControl = DBEditZNES_POP_1
      end
      object Label9: TLabel
        Left = 24
        Top = 28
        Width = 10
        Height = 16
        Caption = '1.'
        FocusControl = DBEditPROC_POP_2
      end
      object Label7: TLabel
        Left = 24
        Top = 49
        Width = 10
        Height = 16
        Caption = '2.'
        FocusControl = DBEditZNES_POP_2
      end
      object Label10: TLabel
        Left = 24
        Top = 71
        Width = 10
        Height = 16
        Caption = '3.'
        FocusControl = DBEditPOPUST_ID_3
      end
      object Label11: TLabel
        Left = 24
        Top = 92
        Width = 10
        Height = 16
        Caption = '4.'
        FocusControl = DBEditPROC_POP_3
      end
      object Label20: TLabel
        Left = 512
        Top = 4
        Width = 45
        Height = 16
        Caption = 'Znesek'
        FocusControl = DBEditVmesZn_Pop_2
      end
      object DBEditPOPUST_ID_1: TDBEdit
        Left = 40
        Top = 24
        Width = 33
        Height = 24
        DataField = 'POPUST_ID_1'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 0
        OnEnter = DBEditPOPUST_ID_1Enter
        OnExit = KontrolaPopusta_1
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPROC_POP_1: TDBEdit
        Left = 304
        Top = 24
        Width = 42
        Height = 24
        DataField = 'PROC_POPUST_1'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 2
        OnExit = KontrolaProcenta_1
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditZNES_POP_1: TDBEdit
        Left = 360
        Top = 24
        Width = 90
        Height = 24
        DataField = 'ZNESEK_POPUST_1'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 3
        OnExit = KontrolaZnesekPop_1
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPOPUST_ID_2: TDBEdit
        Left = 40
        Top = 45
        Width = 33
        Height = 24
        DataField = 'POPUST_ID_2'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 4
        OnEnter = DBEditPOPUST_ID_2Enter
        OnExit = KontrolaPopusta_2
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPROC_POP_2: TDBEdit
        Left = 304
        Top = 45
        Width = 42
        Height = 24
        DataField = 'PROC_POPUST_2'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 6
        OnExit = KontrolaProcenta_2
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditZNES_POP_2: TDBEdit
        Left = 360
        Top = 45
        Width = 90
        Height = 24
        DataField = 'ZNESEK_POPUST_2'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 7
        OnExit = KontrolaZnesekPop_2
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPOPUST_ID_3: TDBEdit
        Left = 40
        Top = 67
        Width = 33
        Height = 24
        DataField = 'POPUST_ID_3'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 8
        OnEnter = DBEditPOPUST_ID_3Enter
        OnExit = KontrolaPopusta_3
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPROC_POP_3: TDBEdit
        Left = 304
        Top = 67
        Width = 42
        Height = 24
        DataField = 'PROC_POPUST_3'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 10
        OnExit = KontrolaProcenta_3
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditZNES_POP_3: TDBEdit
        Left = 360
        Top = 67
        Width = 90
        Height = 24
        DataField = 'ZNESEK_POPUST_3'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 11
        OnExit = KontrolaZnesekPop_3
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPOPUST_ID_4: TDBEdit
        Left = 40
        Top = 88
        Width = 33
        Height = 24
        DataField = 'POPUST_ID_4'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 12
        OnEnter = DBEditPOPUST_ID_4Enter
        OnExit = KontrolaPopusta_4
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditPROC_POP_4: TDBEdit
        Left = 304
        Top = 88
        Width = 42
        Height = 24
        DataField = 'PROC_POPUST_4'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 14
        OnExit = KontrolaProcenta_4
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditZNES_POP_4: TDBEdit
        Left = 360
        Top = 88
        Width = 90
        Height = 24
        DataField = 'ZNESEK_POPUST_4'
        DataSource = dmOdjava.dsRacuni
        TabOrder = 15
        OnExit = KontrolaZnesekPop_4
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditVmesZn_Pop_1: TDBEdit
        Left = 464
        Top = 24
        Width = 90
        Height = 24
        DataField = 'VmesZn_Pop_1'
        DataSource = dmOdjava.dsRacuni
        Enabled = False
        TabOrder = 16
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditVmesZn_Pop_2: TDBEdit
        Left = 464
        Top = 45
        Width = 90
        Height = 24
        DataField = 'VmesZn_Pop_2'
        DataSource = dmOdjava.dsRacuni
        Enabled = False
        TabOrder = 17
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditVmesZn_Pop_3: TDBEdit
        Left = 464
        Top = 67
        Width = 90
        Height = 24
        DataField = 'VmesZn_Pop_3'
        DataSource = dmOdjava.dsRacuni
        Enabled = False
        TabOrder = 18
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBEditVmesZn_Pop_4: TDBEdit
        Left = 464
        Top = 88
        Width = 90
        Height = 24
        DataField = 'VmesZn_Pop_4'
        DataSource = dmOdjava.dsRacuni
        Enabled = False
        TabOrder = 19
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBLookupComboBox1: TwwDBLookupCombo
        Left = 80
        Top = 24
        Width = 210
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv popusta'#9'F'
          'ODSTOTEK'#9'10'#9'%'#9'F'
          'STATUS'#9'10'#9'Status'#9'F')
        DataField = 'POPUST_ID_1'
        DataSource = dmOdjava.dsRacuni
        LookupTable = dmOdjava.wtblPopusti
        LookupField = 'POPUST_ID'
        Options = [loColLines, loRowLines, loTitles]
        Style = csDropDownList
        TabOrder = 1
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        ShowMatchText = True
        OnEnter = DBEditPOPUST_ID_1Enter
        OnExit = KontrolaPopusta_1
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBLookupComboBox2: TwwDBLookupCombo
        Left = 80
        Top = 45
        Width = 210
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv popusta'#9'F'
          'ODSTOTEK'#9'10'#9'%'#9'F'
          'STATUS'#9'10'#9'Status'#9'F')
        DataField = 'POPUST_ID_2'
        DataSource = dmOdjava.dsRacuni
        LookupTable = dmOdjava.wtblPopusti
        LookupField = 'POPUST_ID'
        Options = [loColLines, loRowLines, loTitles]
        Style = csDropDownList
        TabOrder = 5
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        ShowMatchText = True
        OnEnter = DBEditPOPUST_ID_2Enter
        OnExit = KontrolaPopusta_2
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBLookupComboBox3: TwwDBLookupCombo
        Left = 80
        Top = 67
        Width = 210
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv popusta'#9'F'
          'ODSTOTEK'#9'10'#9'%'#9'F'
          'STATUS'#9'10'#9'Status'#9'F')
        DataField = 'POPUST_ID_3'
        DataSource = dmOdjava.dsRacuni
        LookupTable = dmOdjava.wtblPopusti
        LookupField = 'POPUST_ID'
        Options = [loColLines, loRowLines, loTitles]
        Style = csDropDownList
        TabOrder = 9
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        ShowMatchText = True
        OnEnter = DBEditPOPUST_ID_3Enter
        OnExit = KontrolaPopusta_3
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
      object DBLookupComboBox4: TwwDBLookupCombo
        Left = 80
        Top = 88
        Width = 210
        Height = 24
        DropDownAlignment = taLeftJustify
        Selected.Strings = (
          'NAZIV'#9'30'#9'Naziv popusta'#9'F'
          'ODSTOTEK'#9'10'#9'%'#9'F'
          'STATUS'#9'10'#9'Status'#9'F')
        DataField = 'POPUST_ID_4'
        DataSource = dmOdjava.dsRacuni
        LookupTable = dmOdjava.wtblPopusti
        LookupField = 'POPUST_ID'
        Options = [loColLines, loRowLines, loTitles]
        Style = csDropDownList
        TabOrder = 13
        AutoDropDown = False
        ShowButton = True
        AllowClearKey = False
        ShowMatchText = True
        OnEnter = DBEditPOPUST_ID_4Enter
        OnExit = KontrolaPopusta_4
        OnKeyDown = pnlRacunKeyDown
        OnKeyPress = FormKeyPress
      end
    end
    object DBEditSTARI_DOLG: TDBEdit
      Left = 220
      Top = 340
      Width = 90
      Height = 24
      DataField = 'STARI_DOLG'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      TabOrder = 2
      OnKeyDown = pnlRacunKeyDown
    end
    object DBEditZNES_RAC: TDBEdit
      Left = 484
      Top = 340
      Width = 90
      Height = 24
      DataField = 'ZNESEK_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnKeyDown = pnlRacunKeyDown
    end
    object pnlPreklop: TPanel
      Left = 677
      Top = 2
      Width = 113
      Height = 137
      TabOrder = 4
      object btnRacun_1: TSpeedButton
        Left = 18
        Top = 32
        Width = 77
        Height = 25
        GroupIndex = 2
        Down = True
        Caption = 'Hotelski'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnRacun_1Click
      end
      object btnRacun_2: TSpeedButton
        Left = 18
        Top = 80
        Width = 77
        Height = 25
        GroupIndex = 2
        Caption = 'Dodatni'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnRacun_2Click
      end
    end
    object DeviznaVrednost: TEdit
      Left = 484
      Top = 364
      Width = 125
      Height = 24
      TabStop = False
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
      Visible = False
    end
    object DBEdit1: TDBEdit
      Left = 661
      Top = 340
      Width = 90
      Height = 24
      DataField = 'DOLG_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnChange = DBEdit1Change
      OnKeyDown = pnlRacunKeyDown
    end
    object pnlKor_CRM: TPanel
      Left = 792
      Top = 2
      Width = 113
      Height = 137
      TabOrder = 7
      object SpeedButton1: TSpeedButton
        Left = 14
        Top = 38
        Width = 91
        Height = 25
        Caption = 'Koristi PZ'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000333
          3333333333777F33333333333309033333333333337F7F333333333333090333
          33333333337F7F33333333333309033333333333337F7F333333333333090333
          33333333337F7F33333333333309033333333333FF7F7FFFF333333000090000
          3333333777737777F333333099999990333333373F3333373333333309999903
          333333337F33337F33333333099999033333333373F333733333333330999033
          3333333337F337F3333333333099903333333333373F37333333333333090333
          33333333337F7F33333333333309033333333333337373333333333333303333
          333333333337F333333333333330333333333333333733333333}
        NumGlyphs = 2
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 14
        Top = 64
        Width = 91
        Height = 25
        Caption = 'Zmanjaaj'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          0400000000000001000000000000000000001000000010000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
          333333333337F33333333333333033333333333333373F333333333333090333
          33333333337F7F33333333333309033333333333337373F33333333330999033
          3333333337F337F33333333330999033333333333733373F3333333309999903
          333333337F33337F33333333099999033333333373333373F333333099999990
          33333337FFFF3FF7F33333300009000033333337777F77773333333333090333
          33333333337F7F33333333333309033333333333337F7F333333333333090333
          33333333337F7F33333333333309033333333333337F7F333333333333090333
          33333333337F7F33333333333300033333333333337773333333}
        NumGlyphs = 2
        OnClick = SpeedButton2Click
      end
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 0
    Width = 942
    Height = 41
    Align = alTop
    TabOrder = 3
    object btnRazdeliRac: TSpeedButton
      Left = 601
      Top = 5
      Width = 72
      Height = 30
      Hint = 'Razdelitev rauna'
      Caption = '&Razdeli'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        5555555555FFFFFFFFFF5555500000000005555557777777777F55550BFBFBFB
        FB0555557F555555557F55500FBFBFBFBF0555577F555555557F550B0BFBFBFB
        FB05557F7F555555557F500F0FBFBFBFBF05577F7F555555557F0B0B0BFBFBFB
        FB057F7F7F555555557F0F0F0FBFBFBFBF057F7F7FFFFFFFFF750B0B00000000
        00557F7F7777777777550F0FB0FBFB0F05557F7FF75FFF7575550B0007000070
        55557F777577775755550FB0FBFB0F0555557FF75FFF75755555000700007055
        5555777577775755555550FBFB0555555555575FFF7555555555570000755555
        5555557777555555555555555555555555555555555555555555}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRazdeliRacClick
    end
    object btnPrijave: TSpeedButton
      Left = 130
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Povezane prijave'
      Caption = 'F3'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrijaveClick
    end
    object btnZapored: TSpeedButton
      Left = 169
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Zaporednost rauna'
      Caption = 'F4'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnZaporedClick
    end
    object btnPlacila: TSpeedButton
      Left = 208
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Plailo rauna'
      Caption = 'F5'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPlacilaClick
    end
    object btnIzpis: TSpeedButton
      Left = 247
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Izpis rauna in odjava gosta (konni raun)'
      Caption = 'F6'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnIzpisClick
    end
    object btnEscape: TSpeedButton
      Left = 10
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Prekinitev obdelave rauna'
      Caption = 'Esc'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnEscapeClick
    end
    object btnDelitev: TSpeedButton
      Left = 287
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Delitev rauna'
      Caption = 'F7'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDelitevClick
    end
    object btnNosilec: TSpeedButton
      Left = 326
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Nosilec rauna'
      Caption = 'F8'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnNosilecClick
    end
    object btnPreracun: TSpeedButton
      Left = 365
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Preraun v tujo valuto'
      Caption = 'F9'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPreracunClick
    end
    object btnPTT: TSpeedButton
      Left = 90
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Seznam telefonskih impulzov'
      Caption = 'F2'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPTTClick
    end
    object btnMirovanje: TSpeedButton
      Left = 595
      Top = 5
      Width = 72
      Height = 30
      Hint = 'Postavitev rauna v mirovanje'
      Caption = '&Mirovanje'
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
        33333333333333333333333333C3333333333333337F3333333333333C0C3333
        333333333777F33333333333C0F0C3333333333377377F333333333C0FFF0C33
        3333333777F377F3333333CCC0FFF0C333333373377F377F33333CCCCC0FFF0C
        333337333377F377F3334CCCCCC0FFF0C3337F3333377F377F33C4CCCCCC0FFF
        0C3377F333F377F377F33C4CC0CCC0FFF0C3377F3733F77F377333C4CCC0CC0F
        0C333377F337F3777733333C4C00CCC0333333377F773337F3333333C4CCCCCC
        3333333377F333F7333333333C4CCCC333333333377F37733333333333C4C333
        3333333333777333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnMirovanjeClick
    end
    object btnInfo: TSpeedButton
      Left = 404
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Izpis informativnega rauna'
      Caption = 'F10'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnInfoClick
    end
    object btnInfo1: TSpeedButton
      Left = 451
      Top = 1
      Width = 30
      Height = 30
      Hint = 'Izpis informativnega rauna'
      Caption = 'F11'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      Visible = False
      OnClick = btnInfo1Click
    end
    object btnUpd_SG: TSpeedButton
      Left = 483
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Sprememba statusa gosta'
      Caption = 'F12'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnUpd_SGClick
    end
    object btnUpd_TG: TSpeedButton
      Left = 444
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Sprememba tipa gosta'
      Caption = 'F11'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnUpd_TGClick
    end
    object btnOpomba: TSpeedButton
      Left = 522
      Top = 5
      Width = 72
      Height = 30
      Hint = 'Vpis in spreminjanje opombe rauna'
      Caption = '&Opomba'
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
      ParentShowHint = False
      ShowHint = True
      OnClick = btnOpombaClick
    end
    object btnDevizF: TSpeedButton
      Left = 50
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Oblika fakture   ( domaa, tuja )'
      Caption = 'F1'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnDevizFClick
    end
    object SpeedButton5: TSpeedButton
      Left = 934
      Top = 5
      Width = 95
      Height = 30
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
    object cbObrat: TComboBox
      Left = 675
      Top = 8
      Width = 178
      Height = 24
      Style = csDropDownList
      ItemHeight = 16
      TabOrder = 0
      OnChange = cbObratChange
    end
    object btnRacuniSobe: TBitBtn
      Left = 861
      Top = 5
      Width = 72
      Height = 30
      Caption = 'Gast. ra.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnRacuniSobeClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00303333333333
        333337F3333333333333303333333333333337F33FFFFF3FF3FF303300000300
        300337FF77777F77377330000BBB0333333337777F337F33333330330BB00333
        333337F373F773333333303330033333333337F3377333333333303333333333
        333337F33FFFFF3FF3FF303300000300300337FF77777F77377330000BBB0333
        333337777F337F33333330330BB00333333337F373F773333333303330033333
        333337F3377333333333303333333333333337FFFF3FF3FFF333000003003000
        333377777F77377733330BBB0333333333337F337F33333333330BB003333333
        333373F773333333333330033333333333333773333333333333}
      NumGlyphs = 2
    end
  end
  object pnlOpomba: TPanel
    Left = 326
    Top = 120
    Width = 475
    Height = 91
    TabOrder = 4
    Visible = False
    object Label23: TLabel
      Left = 8
      Top = 8
      Width = 90
      Height = 13
      Caption = 'Opomba rauna'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edOpomba: TDBMemo
      Left = 8
      Top = 28
      Width = 457
      Height = 49
      DataField = 'OPOMBA'
      DataSource = dmOdjava.dsRacuni
      MaxLength = 150
      TabOrder = 0
      OnExit = edOpombaExit
      OnKeyDown = pnlRacunKeyDown
    end
  end
  object MenuRacuni: TMainMenu
    Left = 764
    Top = 2
    object SestavaRacuna: TMenuItem
      Caption = '  Sestava &rauna  '
      object Posobi1: TMenuItem
        Caption = 'Po atevilki sobe'
        OnClick = Posobi1Click
      end
      object Poimenugosta1: TMenuItem
        Caption = 'Po imenu gosta'
        OnClick = Poimenugosta1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Predpl_PoSobi: TMenuItem
        Caption = 'Predplaila - po sobi'
        OnClick = Predpl_PoSobiClick
      end
      object Predpl_PoGostu: TMenuItem
        Caption = 'Predplaila - po gostu'
        OnClick = Predpl_PoGostuClick
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Deljeni_poSobi: TMenuItem
        Caption = 'Deljeni raun - po sobi'
        OnClick = Deljeni_poSobiClick
      end
      object Deljeni_poGostu: TMenuItem
        Caption = 'Deljeni raun - po gostu'
        OnClick = Deljeni_poGostuClick
      end
      object N8: TMenuItem
        Caption = '-'
      end
      object Predplailadeljeniposobi1: TMenuItem
        Caption = 'Predplaila, deljeni - po sobi'
        OnClick = Predplailadeljeniposobi1Click
      end
      object Predplailadeljenipogostu1: TMenuItem
        Caption = 'Predplaila, deljeni - po gostu'
        OnClick = Predplailadeljenipogostu1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Odjavagostainprenos1: TMenuItem
        Caption = 'Odjava gosta in prenos stroakov'
        OnClick = Odjavagostainprenos1Click
      end
      object Odjavagosta1: TMenuItem
        Caption = 'Odjava gosta'
        Visible = False
        OnClick = Odjavagosta1Click
      end
      object Automatskaodjava1: TMenuItem
        Caption = 'Samodejna odjava gostov'
        OnClick = Automatskaodjava1Click
      end
      object Samodejnaodjavaagencij1: TMenuItem
        Caption = 'Samodejna odjava agencij'
        OnClick = Samodejnaodjavaagencij1Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object Plailoposameznestoritve1: TMenuItem
        Caption = 'Posamezne storitve - po sobi'
        OnClick = Plailoposameznestoritve1Click
      end
      object Posameznestoritvepogostu1: TMenuItem
        Caption = 'Posamezne storitve - po gostu'
        OnClick = Posameznestoritvepogostu1Click
      end
      object N7: TMenuItem
        Caption = '-'
      end
      object ProstiHotel_soba: TMenuItem
        Caption = 'Prosti raun - po sobi'
        OnClick = ProstiHotel_sobaClick
      end
      object ProstiHotel_gost: TMenuItem
        Caption = 'Prosti raun - po gostu'
        OnClick = ProstiHotel_gostClick
      end
      object ProstiZunanji: TMenuItem
        Caption = 'Prosti raun - zunanji gost'
        OnClick = ProstiZunanjiClick
      end
      object N11: TMenuItem
        Caption = '-'
      end
      object Saodejnasestavapavalov1: TMenuItem
        Caption = 'Samodejna sestava pavaalov'
        OnClick = Saodejnasestavapavalov1Click
      end
      object Samodejnasestavastacionarjev1: TMenuItem
        Caption = 'Samodejna sestava stojnin'
        OnClick = Samodejnasestavastacionarjev1Click
      end
      object Paval1: TMenuItem
        Caption = 'Pavaal'
        OnClick = Paval1Click
      end
      object N9: TMenuItem
        Caption = '-'
      end
      object Prostiraunpogostu1: TMenuItem
        Caption = 'Hotelski raun - po gostu'
        OnClick = Poimenugosta1Click
      end
    end
    object StornoRacuna: TMenuItem
      Caption = '  &Storniranje  '
      object Stornijanjerauna1: TMenuItem
        Caption = 'Storniranje rauna'
        OnClick = StornoRacunaClick
      end
      object Spremembaplaila1: TMenuItem
        Caption = 'Sprememba plaila'
        OnClick = Spremembaplaila1Click
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object Storniranjezakljuenegarauna1: TMenuItem
        Caption = 'Storniranje zakljuenega rauna'
        OnClick = Storniranjezakljuenegarauna1Click
      end
    end
    object ObdelavaRacuna: TMenuItem
      Caption = '  &Obdelava rauna  '
      object Potevilkirauna1: TMenuItem
        Caption = 'Po atevilki rauna'
        OnClick = ObdelavaRacunaClick
      end
      object Poimenugosta2: TMenuItem
        Caption = 'Po imenu gosta'
        OnClick = Poimenugosta2Click
      end
      object Dananjirauni1: TMenuItem
        Caption = 'Danaanji rauni'
        OnClick = Dananjirauni1Click
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Raunivmirovanju1: TMenuItem
        Caption = 'Rauni v mirovanju - po atevilki'
        OnClick = Raunivmirovanju1Click
      end
      object Raunivmirovanju2: TMenuItem
        Caption = 'Rauni v mirovanju - po imenu'
        OnClick = Raunivmirovanju2Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Osveitevraunov1: TMenuItem
        Caption = 'Osve~itev raunov'
        Visible = False
        OnClick = Osveitevraunov1Click
      end
      object PrenosraunovRETA1: TMenuItem
        Caption = 'Prenos raunov --> RETA'
        OnClick = PrenosraunovRETA1Click
      end
    end
  end
  object tocke: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE'
    Params.Data = {
      01000B0006526573756C7404060800000000000000000000010543524D494401
      06080000000000000000000000065A4E4553454B010608000000000000000000
      00000C5354525F4D4553544F5F4944010608000000000000000000000008504F
      44524F434A45010608000000000000000000000008524143554E5F4944010608
      00000000000000000000000C444154554D5F524143554E41010B080000002C84
      5D40CB4200000B53544F52495445565F49440106080000000000000000000000
      0E56525354415F53544F52495456450106080000000000000000000000095241
      43554E5F5A415001060800000000000000000000000A53494D554C4143494A41
      0106080000000000000000000000}
    Left = 984
    Top = 46
  end
  object tocke_kor: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE_KORISCENO'
    Params.Data = {
      01000B0006526573756C7404060800000000000000000000000543524D494401
      06080000000000000000000000065A4E4553454B010608000000000000000000
      00000C5354525F4D4553544F5F4944010608000000000000000000000008504F
      44524F434A45010608000000000000000000000008524143554E5F4944010608
      00000000000000000000000C444154554D5F524143554E41010B080000002C84
      5D40CB4200000B53544F52495445565F49440106080000000000000000000000
      0E56525354415F53544F52495456450106080000000000000000000000095241
      43554E5F5A415001060800000000000000000000000A53494D554C4143494A41
      0106080000000000000000000000}
    Left = 982
    Top = 102
  end
end
