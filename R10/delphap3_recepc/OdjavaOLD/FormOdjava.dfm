object frmOdjava: TfrmOdjava
  Left = 480
  Top = 300
  ActiveControl = pnl_VKR
  Caption = 'frmOdjava'
  ClientHeight = 589
  ClientWidth = 1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MenuRacuni
  OldCreateOrder = True
  Position = poScreenCenter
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
    Top = 570
    Width = 1093
    Height = 19
    Panels = <>
  end
  object pnlGlava: TPanel
    Left = 0
    Top = 41
    Width = 1093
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
      Caption = #352't. prijave'
      FocusControl = DBEditPRIJAVA_ID
    end
    object Label3: TLabel
      Left = 593
      Top = 38
      Width = 97
      Height = 16
      Caption = 'Obdobje ra'#269'una'
      FocusControl = DBEditDATUM_OD
    end
    object Label4: TLabel
      Left = 619
      Top = 10
      Width = 71
      Height = 16
      Caption = #268'as bivanja'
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
      Left = 348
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
    object lblBallyStat: TLabel
      Left = 280
      Top = 37
      Width = 54
      Height = 16
      Caption = 'SILVER'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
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
    Width = 1093
    Height = 442
    Align = alClient
    TabOrder = 1
    object Label12: TLabel
      Left = 130
      Top = 344
      Width = 74
      Height = 16
      Caption = 'Prej'#353'nji dolg'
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
        Caption = 'Koli'#269'ina'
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
        BorderStyle = bsNone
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
            Expanded = False
            FieldName = 'NazivStoritve'
            Width = 266
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'KOLICINA'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CENA_SIT'
            Title.Caption = 'Cena'
            Width = 86
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ZnesekStoritve'
            Width = 86
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATUM'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Title.Caption = 'Datum'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StrMesto'
            Width = 200
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VRED_CRM'
            Title.Caption = 'Vred. kapljic'
            Width = 68
            Visible = True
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
        PreciseEditRegion = False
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
        PreciseEditRegion = False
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
        PreciseEditRegion = False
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
        PreciseEditRegion = False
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
      TabStop = False
      DataField = 'ZNESEK_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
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
      TabStop = False
      DataField = 'DOLG_RACUNA'
      DataSource = dmOdjava.dsRacuni
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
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
        Caption = 'Zmanj'#353'aj'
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
    object pnl_VKR: TROS_L_okno
      Left = 372
      Top = 2
      Width = 351
      Height = 200
      OnShow = pnl_VKRShow
      Caption = 'Vezana knjiga ra'#269'unov'
      TabOrder = 8
      object Panel1: TPanel
        Left = 1
        Top = 149
        Width = 345
        Height = 30
        Align = alBottom
        TabOrder = 0
        object btn_zapripaketinfo: TcxButton
          Left = 231
          Top = 1
          Width = 113
          Height = 28
          Align = alRight
          Caption = 'Zapri Informacije'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = btn_zapripaketinfoClick
          Glyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            08000000000000010000120B0000120B0000000100000000000000000000FFFF
            FF00FF00FF00D2D6D6008AA6FE009AB2FE005276FA007A96FE0092AAFA004266
            F2006A86F600869EFA004662E6005E76E600768AEA003652E200263ACE002E42
            CE004A5AD2005262D20002029A003636CA00EAEAEA00AAAAAA00000000000000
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
            0000000000000000000000000000000000000000000000000000020202020214
            141414141402020202020202021414100F09090F101414020202020214100909
            0909090909091014020202141009151509090909151509101402021409151616
            1509091516161509140214110615171616151516161715061114140C06061517
            16161616171506060C1414060A0A0A1503030303150A0A0A0614140A0A0A0A15
            03030303150A0A0A0A14140D0707150303171703031507070D1414120B150303
            171515170303150B121402140B151717150404151717150B1402021412081515
            0808080815150812140202021413080505050505050813140202020202141413
            0E04040E13141402020202020202021414141414140202020202}
        end
      end
      object Panel8: TPanel
        Left = 1
        Top = 1
        Width = 345
        Height = 148
        Align = alClient
        TabOrder = 1
        object Label27: TLabel
          Left = 16
          Top = 12
          Width = 78
          Height = 16
          Caption = 'Datum izdaje'
          FocusControl = cxDBDateEdit1
        end
        object Label28: TLabel
          Left = 16
          Top = 42
          Width = 48
          Height = 16
          Caption = #352'tevilka'
          FocusControl = cxDBTextEdit1
        end
        object Label29: TLabel
          Left = 16
          Top = 72
          Width = 20
          Height = 16
          Caption = 'Set'
          FocusControl = cxDBTextEdit2
        end
        object Label30: TLabel
          Left = 16
          Top = 102
          Width = 32
          Height = 16
          Caption = 'Seria'
          FocusControl = cxDBTextEdit3
        end
        object cxDBDateEdit1: TcxDBDateEdit
          Left = 104
          Top = 8
          DataBinding.DataField = 'F_DATUMIZDAJE_VKR'
          DataBinding.DataSource = dmOdjava.dsRacuni
          TabOrder = 0
          Width = 121
        end
        object cxDBTextEdit1: TcxDBTextEdit
          Left = 104
          Top = 38
          DataBinding.DataField = 'F_STEVILKA_VKR'
          DataBinding.DataSource = dmOdjava.dsRacuni
          Properties.MaxLength = 20
          TabOrder = 1
          Width = 180
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 104
          Top = 68
          DataBinding.DataField = 'F_SET_VKR'
          DataBinding.DataSource = dmOdjava.dsRacuni
          Properties.MaxLength = 2
          TabOrder = 2
          Width = 180
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 104
          Top = 98
          DataBinding.DataField = 'F_SERIAL_VKR'
          DataBinding.DataSource = dmOdjava.dsRacuni
          Properties.MaxLength = 12
          TabOrder = 3
          Width = 180
        end
      end
    end
  end
  object pnlGumbi: TPanel
    Left = 0
    Top = 0
    Width = 1093
    Height = 41
    Align = alTop
    TabOrder = 2
    object btnRazdeliRac: TSpeedButton
      Left = 601
      Top = 5
      Width = 72
      Height = 30
      Hint = 'Razdelitev ra'#269'una'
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
      Hint = 'Zaporednost ra'#269'una'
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
      Hint = 'Pla'#269'ilo ra'#269'una'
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
      Hint = 'Izpis ra'#269'una in odjava gosta (kon'#269'ni ra'#269'un)'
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
      Hint = 'Prekinitev obdelave ra'#269'una'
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
      Hint = 'Delitev ra'#269'una'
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
      Hint = 'Nosilec ra'#269'una'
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
      Hint = 'Prera'#269'un v tujo valuto'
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
      Hint = 'Postavitev ra'#269'una v mirovanje'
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
      Left = 405
      Top = 5
      Width = 30
      Height = 30
      Hint = 'Izpis informativnega ra'#269'una'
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
      Hint = 'Izpis informativnega ra'#269'una'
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
      Hint = 'Vpis in spreminjanje opombe ra'#269'una'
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
      Hint = 'Oblika fakture   ( doma'#269'a, tuja )'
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
    object btnLyoness: TSpeedButton
      Left = 444
      Top = 5
      Width = 72
      Height = 30
      Hint = 'Vpis Lyoness '#353'tevilke'
      Caption = 'Lyoness'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        E6040000424DE604000000000000360000002800000014000000140000000100
        180000000000B00400000000000000000000000000000000000092B9D281AECB
        84B0CC97BCD4BAD3E3E7F0F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF659CBF4789B34789B347
        89B34789B35391B88FB7D1E5EEF4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF96BCD44789B34789B34789B34789
        B34789B34789B35491B8B5D0E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFCBDEEA4789B34789B34789B34789B34789B3
        4789B3488AB49BBFD6DDE9F1A5C5DA82AFCB77A8C781AECBA0C2D8D2E2ECFEFE
        FEFFFFFFFFFFFFFFFFFFF8FAFC639BBF4789B34789B35491B87EACCA5894BABD
        D4E4A2C3D94F8EB64789B34789B34789B34789B34789B34789B372A5C5C8DCE8
        FFFFFFFFFFFFFFFFFFB0CCDE4789B34789B34B8BB4B8D1E1EFF5F88EB7D14789
        B34789B34789B34789B34789B34789B34789B34789B34789B34789B3FFFFFFFF
        FFFFFFFFFFF7FAFC679EC04789B34789B35390B8D9E7F093BAD34789B34789B3
        5390B88BB4CFA1C3D89ABED55D97BC4789B34789B34789B3FFFFFFFFFFFFFFFF
        FFFFFFFFD7E5EE4E8EB64789B34789B35793BACADDE9ABC9DC7FADCAE0EBF2D7
        E6EFF7FAFCE1ECF26099BD4789B34789B3518FB7FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFBED5E44B8BB44789B34789B34B8BB499BDD5EAF2F683AFCC4789B3A3C4
        D97FADCA4789B34789B34789B381AECBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFCADDE95C96BC4789B34789B34789B3B5CFE04F8EB64789B376A7C69EC1D7
        4789B34789B34F8EB6DCE8F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFE8F0F596BBD35793BA4789B3A6C6DA7FADCA4789B35B96BBA8C7DB4789B35A
        95BBC9DCE9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6EFF5
        8EB6D0C5DAE7B2CDDFCDDFEA96BCD44789B34C8CB5B5CFE0ADCADDECF3F7FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4EDF44789B351
        8FB780AECBC8DCE8A1C3D84789B34789B3BCD4E3FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEEF4F85592B94789B34789
        B36EA2C386B1CD4789B34789B3B3CEE0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFEFE6CA1C24789B34789B34A8BB4
        4B8CB54789B34789B3C2D8E6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0C2D84789B34789B34789B34789B347
        89B3488AB4DBE8F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFE6EFF5508FB74789B34789B34789B34789B3669D
        C0F9FBFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFA6C6DA4789B34789B34789B34789B3AFCCDEFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFDFEFE88B3CE4789B34789B371A4C4F9FBFCFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFF9FBFD89B4CE679DC0E9F1F6FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnLyonessClick
    end
    object SpeedButton3: TSpeedButton
      Left = 938
      Top = 5
      Width = 95
      Height = 30
      Caption = 'CRM GOST'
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
      OnClick = SpeedButton3Click
    end
    object btnVKR: TSpeedButton
      Left = 1035
      Top = 5
      Width = 36
      Height = 30
      Hint = 'Vezan knjiga ra'#269'unov'
      Caption = 'VKR'
      ParentShowHint = False
      ShowHint = True
      OnClick = btnVKRClick
    end
    object btn_Opomba: TSpeedButton
      Left = 1073
      Top = 5
      Width = 95
      Height = 30
      Caption = 'Opomba'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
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
      OnClick = btn_OpombaClick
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
      Caption = 'Gast. ra'#269'.'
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
    Left = 155
    Top = 128
    Width = 475
    Height = 91
    TabOrder = 3
    Visible = False
    object Label23: TLabel
      Left = 8
      Top = 8
      Width = 90
      Height = 13
      Caption = 'Opomba ra'#269'una'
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
    Left = 988
    Top = 182
    object SestavaRacuna: TMenuItem
      Caption = '  Sestava &ra'#269'una  '
      object Posobi1: TMenuItem
        Caption = 'Po '#353'tevilki sobe'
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
        Caption = 'Predpla'#269'ila - po sobi'
        OnClick = Predpl_PoSobiClick
      end
      object Predpl_PoGostu: TMenuItem
        Caption = 'Predpla'#269'ila - po gostu'
        OnClick = Predpl_PoGostuClick
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Deljeni_poSobi: TMenuItem
        Caption = 'Deljeni ra'#269'un - po sobi'
        OnClick = Deljeni_poSobiClick
      end
      object Deljeni_poGostu: TMenuItem
        Caption = 'Deljeni ra'#269'un - po gostu'
        OnClick = Deljeni_poGostuClick
      end
      object N8: TMenuItem
        Caption = '-'
      end
      object Predplailadeljeniposobi1: TMenuItem
        Caption = 'Predpla'#269'ila, deljeni - po sobi'
        OnClick = Predplailadeljeniposobi1Click
      end
      object Predplailadeljenipogostu1: TMenuItem
        Caption = 'Predpla'#269'ila, deljeni - po gostu'
        OnClick = Predplailadeljenipogostu1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Odjavagostainprenos1: TMenuItem
        Caption = 'Odjava gosta in prenos stro'#353'kov'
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
        Caption = 'Prosti ra'#269'un - po sobi'
        OnClick = ProstiHotel_sobaClick
      end
      object ProstiHotel_gost: TMenuItem
        Caption = 'Prosti ra'#269'un - po gostu'
        OnClick = ProstiHotel_gostClick
      end
      object ProstiZunanji: TMenuItem
        Caption = 'Prosti ra'#269'un - zunanji gost'
        OnClick = ProstiZunanjiClick
      end
      object N11: TMenuItem
        Caption = '-'
      end
      object Saodejnasestavapavalov1: TMenuItem
        Caption = 'Samodejna sestava pav'#353'alov'
        OnClick = Saodejnasestavapavalov1Click
      end
      object Samodejnasestavastacionarjev1: TMenuItem
        Caption = 'Samodejna sestava stojnin'
        OnClick = Samodejnasestavastacionarjev1Click
      end
      object Paval1: TMenuItem
        Caption = 'Pav'#353'al'
        OnClick = Paval1Click
      end
      object N9: TMenuItem
        Caption = '-'
      end
      object Prostiraunpogostu1: TMenuItem
        Caption = 'Hotelski ra'#269'un - po gostu'
        OnClick = Poimenugosta1Click
      end
    end
    object StornoRacuna: TMenuItem
      Caption = '  &Storniranje  '
      object Stornijanjerauna1: TMenuItem
        Caption = 'Storniranje ra'#269'una'
        OnClick = StornoRacunaClick
      end
      object Spremembaplaila1: TMenuItem
        Caption = 'Sprememba pla'#269'ila'
        OnClick = Spremembaplaila1Click
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object Storniranjezakljuenegarauna1: TMenuItem
        Caption = 'Storniranje zaklju'#269'enega ra'#269'una'
        OnClick = Storniranjezakljuenegarauna1Click
      end
    end
    object ObdelavaRacuna: TMenuItem
      Caption = '  &Obdelava ra'#269'una  '
      object Potevilkirauna1: TMenuItem
        Caption = 'Po '#353'tevilki ra'#269'una'
        OnClick = ObdelavaRacunaClick
      end
      object Poimenugosta2: TMenuItem
        Caption = 'Po imenu gosta'
        OnClick = Poimenugosta2Click
      end
      object Dananjirauni1: TMenuItem
        Caption = 'Dana'#353'nji ra'#269'uni'
        OnClick = Dananjirauni1Click
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Raunivmirovanju1: TMenuItem
        Caption = 'Ra'#269'uni v mirovanju - po '#353'tevilki'
        OnClick = Raunivmirovanju1Click
      end
      object Raunivmirovanju2: TMenuItem
        Caption = 'Ra'#269'uni v mirovanju - po imenu'
        OnClick = Raunivmirovanju2Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object Osveitevraunov1: TMenuItem
        Caption = 'Osve'#382'itev ra'#269'unov'
        Visible = False
        OnClick = Osveitevraunov1Click
      end
      object PrenosraunovRETA1: TMenuItem
        Caption = 'Prenos ra'#269'unov --> RETA'
        OnClick = PrenosraunovRETA1Click
      end
      object N12: TMenuItem
        Caption = '-'
      end
      object GostispodanoKK1: TMenuItem
        Caption = 'Gosti s podano KK'
        OnClick = GostispodanoKK1Click
      end
    end
  end
  object tocke: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE'
    Left = 984
    Top = 46
    ParamData = <
      item
        DataType = ftFloat
        Name = 'Result'
        ParamType = ptResult
        Value = 0.000000000000000000
      end
      item
        DataType = ftFloat
        Name = 'CRMID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'ZNESEK'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'STR_MESTO_ID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PODROCJE'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'RACUN_ID'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATUM_RACUNA'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'STORITEV_ID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'VRSTA_STORITVE'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'RACUN_ZAP'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'SIMULACIJA'
        ParamType = ptInput
      end>
  end
  object tocke_kor: TFDStoredProc
    ConnectionName = 'DBRECEPC'
    StoredProcName = 'CRM_TOCKE_KORISCENO'
    Left = 982
    Top = 102
    ParamData = <
      item
        DataType = ftFloat
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftFloat
        Name = 'CRMID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'ZNESEK'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'STR_MESTO_ID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PODROCJE'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'RACUN_ID'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATUM_RACUNA'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'STORITEV_ID'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'VRSTA_STORITVE'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'RACUN_ZAP'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'SIMULACIJA'
        ParamType = ptInput
      end>
  end
end
